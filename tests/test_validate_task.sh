#!/usr/bin/env bash
# Tests for scripts/validate-task.sh. Needs the tools from `just install`.
# The markdown rows are single-quoted on purpose.
# shellcheck disable=SC1091,SC2016
set -uo pipefail

here=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
failures=0
repo=$tmp/repo

# A fresh repository with one valid task, reusing the installed tools.
setup() {
    rm -rf -- "$repo"
    mkdir -p "$repo/scripts" "$repo/schemas" "$repo/tasks/demo/S" "$repo/tasks/demo/L"
    cp "$here/scripts/validate-task.sh" "$repo/scripts/"
    cp "$here/schemas/task.schema.json" "$repo/schemas/"
    ln -s "$here/.toolchains" "$repo/.toolchains"
    local size
    for size in S L; do
        echo "in $size" >"$repo/tasks/demo/$size/input.txt"
        echo "out $size" >"$repo/tasks/demo/$size/expected.txt"
    done
    write_readme
    cat >"$repo/tasks/demo/task.yaml" <<'YAML'
schema: "0.1.0"
id: demo
version: 1.0.0
category: core
description: Demo.
algorithm: Demo.
libraries: []
sizes:
  S:
    args: []
    stdin: S/input.txt
    checks:
      - { type: text, source: stdout, expected: S/expected.txt }
  L:
    args: []
    stdin: L/input.txt
    checks:
      - { type: text, source: stdout, expected: L/expected.txt }
YAML
}

write_readme() {
    local size sum
    printf '| Size | SHA-256 |\n|---|---|\n' >"$repo/tasks/demo/README.md"
    for size in S L; do
        sum=$(sha256sum <"$repo/tasks/demo/$size/input.txt")
        printf '| %s | `%s` |\n' "$size" "${sum%% *}" >>"$repo/tasks/demo/README.md"
    done
}

edit() { sed -i "$1" "$repo/tasks/demo/${2:-task.yaml}"; }

expect() { # pass|fail description message [task]
    local want=$1 what=$2 message=$3 output status=0
    shift 3
    output=$(bash "$repo/scripts/validate-task.sh" "$@" 2>&1) || status=$?
    if { [[ $want == pass ]] && ((status != 0)); } || { [[ $want == fail ]] && ((status == 0)); } \
        || [[ $output != *"$message"* ]]; then
        printf 'not ok: %s\n%s\n' "$what" "$output" >&2
        failures=$((failures + 1))
    fi
}

setup
expect pass "valid task" "valid: demo"
expect pass "valid task by name" "valid: demo" demo

setup; rm "$repo/tasks/demo/S/expected.txt"
expect fail "missing expected file" "missing file: S/expected.txt"
setup; rm "$repo/tasks/demo/L/input.txt"
expect fail "missing input file" "missing file: L/input.txt"
setup; rm "$repo/tasks/demo/README.md"
expect fail "missing README" "missing file: README.md"

setup; edit 's|expected: S/expected.txt|expected: ../../etc/passwd|'
expect fail "path traversal in a check" "does not match the schema"
setup; edit 's|stdin: S/input.txt|stdin: /etc/passwd|'
expect fail "absolute input path" "does not match the schema"
setup; ln -sf /etc/hostname "$repo/tasks/demo/S/expected.txt"
expect fail "symbolic link out of the task" "symbolic links are not allowed"
setup; expect fail "path traversal in the task name" "invalid task name" ../demo
setup; expect fail "shell characters in the task name" "invalid task name" 'demo;id'
setup; expect fail "unknown task" "not a task folder" other

setup; edit 's|type: text, source: stdout, expected: S|type: script, source: stdout, expected: S|'
expect fail "unknown check type" "does not match the schema"
setup; edit 's|^id: demo|id: other|'
expect fail "id differs from the folder" "id differs from the folder name"
setup; printf -- '---\nid: second\n' >>"$repo/tasks/demo/task.yaml"
expect fail "second YAML document" "exactly one document"

setup; echo changed >>"$repo/tasks/demo/S/input.txt"
expect fail "checksum mismatch" "checksum mismatch: S/input.txt"
setup; edit '/^| L /d' README.md
expect fail "input without a checksum" "no checksum recorded"
setup; edit 's/^| S /| M /' README.md
expect fail "checksum for a size without input" "which has no input file"

setup; mkdir "$repo/tasks/empty"
expect fail "folder without a definition" "invalid: empty"
setup; rm -rf "$repo/tasks/demo"
expect fail "no tasks" "no tasks found"

# The script confines referenced paths itself, independently of the schema.
setup; echo x >"$repo/outside"
if ( source "$repo/scripts/validate-task.sh"; check_file "$repo/tasks/demo" ../../outside ) >/dev/null 2>&1; then
    echo "not ok: check_file accepts a path outside the task folder" >&2
    failures=$((failures + 1))
fi

# The recipe passes its argument on without evaluating it.
if (cd "$here" && just validate-task "\$(touch $tmp/injected)") >/dev/null 2>&1 || [[ -e $tmp/injected ]]; then
    echo "not ok: the recipe evaluates its argument" >&2
    failures=$((failures + 1))
fi

if ((failures)); then
    echo "$failures test(s) failed" >&2
    exit 1
fi
echo "all tests passed"
