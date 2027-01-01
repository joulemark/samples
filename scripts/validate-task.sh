#!/usr/bin/env bash
# Validate task definitions: schema, referenced files, and recorded checksums.
# Task names, YAML content, and paths are untrusted input.
# Usage: validate-task.sh [<task>]
# The patterns and jq programs are single-quoted on purpose.
# shellcheck disable=SC2016
set -euo pipefail

ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)
NAME_PATTERN='^[a-z0-9][a-z0-9-]{0,63}$'
ROW_PATTERN='^\|[[:space:]]*(S|M|L)[[:space:]]*\|(.*\|)?[[:space:]]*`([0-9a-f]{64})`[[:space:]]*\|[[:space:]]*$'

fail() { echo "error: $*" >&2; exit 1; }

jq_() { "$ROOT/.toolchains/jq/jq" "$@"; }

# Fail unless $2 is a regular file that stays inside the folder $1.
check_file() { # folder relative-path
    local path
    path=$(realpath -m -- "$1/$2")
    [[ $path == "$1"/* ]] || fail "path leaves the task folder: $(printf '%q' "$2")"
    [[ -f $path ]] || fail "missing file: $(printf '%q' "$2")"
}

# Every 64-digit hex value in the README is a checksum of the input of one size,
# and every input has one.
check_checksums() { # folder task-json
    local line size stdin sum recorded=" " rows
    rows=$(grep -E '[0-9a-f]{64}' "$1/README.md") || [[ $? == 1 ]] || fail "cannot read README.md"
    while IFS= read -r line; do
        [[ -n $line ]] || continue
        [[ $line =~ $ROW_PATTERN ]] || fail "checksum outside of a size table row in README.md"
        size=${BASH_REMATCH[1]}
        sum=${BASH_REMATCH[3]}
        stdin=$(jq_ -r --arg s "$size" '.sizes[$s].stdin // empty' <<<"$2")
        [[ -n $stdin ]] || fail "README.md records a checksum for size $size, which has no input file"
        echo "$sum  $1/$stdin" | sha256sum -c --status || fail "checksum mismatch: $stdin"
        recorded+="$size "
    done <<<"$rows"
    for size in $(jq_ -r '.sizes | to_entries[] | select(.value.stdin) | .key' <<<"$2"); do
        [[ $recorded == *" $size "* ]] || fail "no checksum recorded in README.md for the input of size $size"
    done
}

validate_task() { # task
    local task=$1 folder json paths path links report
    [[ $task =~ $NAME_PATTERN ]] || fail "invalid task name: $(printf '%q' "$task")"
    folder=$ROOT/tasks/$task
    [[ ! -L $ROOT/tasks && ! -L $folder && -d $folder ]] || fail "not a task folder: tasks/$task"
    links=$(find "$folder" -type l) || fail "cannot read tasks/$task"
    [[ -z $links ]] || fail "symbolic links are not allowed in tasks/$task"
    check_file "$folder" task.yaml
    check_file "$folder" README.md

    "$ROOT/.toolchains/yq/yq" -o=json . "$folder/task.yaml" >"$TMP/task.json" || fail "invalid YAML"
    jq_ -se 'length == 1' "$TMP/task.json" >/dev/null || fail "task.yaml must contain exactly one document"
    report=$("$ROOT/.toolchains/jv/jv" "$ROOT/schemas/task.schema.json" "$TMP/task.json" 2>&1) \
        || { printf '%s\n' "$report" >&2; fail "task.yaml does not match the schema"; }
    json=$(<"$TMP/task.json")
    [[ $(jq_ -r '.id' <<<"$json") == "$task" ]] || fail "id differs from the folder name"

    paths=$(jq_ -r '[.sizes[] | .stdin // empty, (.checks[] | .expected // empty)] | unique | .[]' <<<"$json") \
        || fail "cannot list the referenced files"
    while IFS= read -r path; do
        [[ -z $path ]] || check_file "$folder" "$path"
    done <<<"$paths"
    check_checksums "$folder" "$json"
}

main() {
    local tool task tasks=() status=0
    (($# <= 1)) || fail "usage: validate-task.sh [<task>]"
    for tool in jq yq jv; do
        [[ -x $ROOT/.toolchains/$tool/$tool ]] || fail "run 'just install' first"
    done
    if [[ -n ${1:-} ]]; then
        tasks=("$1")
    else
        shopt -s nullglob dotglob
        for task in "$ROOT"/tasks/*; do tasks+=("${task##*/}"); done
        shopt -u nullglob dotglob
        ((${#tasks[@]})) || fail "no tasks found"
    fi
    TMP=$(mktemp -d)
    trap 'rm -rf -- "$TMP"' EXIT
    for task in "${tasks[@]}"; do
        # Each task runs in a subshell so that all broken tasks are reported.
        if (validate_task "$task"); then
            echo "valid: $task" >&2
        else
            printf 'invalid: %q\n' "$task" >&2
            status=1
        fi
    done
    exit "$status"
}

if [[ ${BASH_SOURCE[0]} == "$0" ]]; then
    main "$@"
fi
