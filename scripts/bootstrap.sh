#!/usr/bin/env bash
# Download the pinned tools the recipes need into .toolchains/.
set -euo pipefail

fetch() { # name url sha256
    local dir=.toolchains/$1 file=.toolchains/$1/$4
    mkdir -p "$dir"
    echo "$3  $file" | sha256sum -c --status 2>/dev/null && return 0
    curl -fsSL --proto '=https' -o "$file.download" "$2"
    echo "$3  $file.download" | sha256sum -c --status || { echo "bootstrap: checksum mismatch for $1" >&2; exit 1; }
    chmod +x "$file.download"
    mv "$file.download" "$file"
}

fetch yq https://github.com/mikefarah/yq/releases/download/v4.55.1/yq_linux_amd64 \
    6e92be74575f4a03255b0aff9f7fcba37071a26c955387d4f62ca21ed4e190e9 yq
fetch jq https://github.com/jqlang/jq/releases/download/jq-1.8.2/jq-linux-amd64 \
    b1c22172dd303f3be49e935aa56aa48a8b7a46e0bc838b4997d3bb451495870f jq
fetch jv https://github.com/santhosh-tekuri/jsonschema/releases/download/v6.0.3/jv-v6.0.3-linux-amd64.tar.gz \
    36e9ab8481cc8e2cb27c8336decc9abdcbd606b05792ca88d6188e01ec28766b jv.tar.gz
tar -xzf .toolchains/jv/jv.tar.gz -C .toolchains/jv jv
fetch shellcheck https://github.com/koalaman/shellcheck/releases/download/v0.12.0/shellcheck-v0.12.0.linux.x86_64.tar.gz \
    11b3672390576d2dc9d7172d52d51a90f917100b07e0f840a1a96bcc6bc9294e shellcheck.tar.gz
tar -xzf .toolchains/shellcheck/shellcheck.tar.gz -C .toolchains/shellcheck --strip-components=1
