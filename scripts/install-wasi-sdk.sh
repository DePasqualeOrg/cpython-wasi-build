#!/usr/bin/env bash
# Installs a pinned WASI SDK for x86-64 Linux into an empty or missing directory.
#
# setup-wasi-sdk-action verifies downloads only against GitHub's asset digests, which
# releases as old as the SDK 24 that CPython 3.14 needs do not have.
set -euo pipefail

VERSION="${1:?usage: install-wasi-sdk.sh <version> <directory>}"
DESTINATION="${2:?usage: install-wasi-sdk.sh <version> <directory>}"

case "$VERSION" in
    24) SHA256=c6c38aab56e5de88adf6c1ebc9c3ae8da72f88ec2b656fb024eda8d4167a0bc5 ;;
    33) SHA256=0ba8b5bfaeb2adf3f29bab5841d76cf5318ab8e1642ea195f88baba1abd47bce ;;
    *)
        printf 'No checksum is recorded for WASI SDK %s; add it to %s\n' "$VERSION" "$0" >&2
        exit 2
        ;;
esac

ARCHIVE="$(mktemp)"
trap 'rm -f "$ARCHIVE"' EXIT

curl --proto '=https' --tlsv1.2 -fsSLo "$ARCHIVE" \
    "https://github.com/WebAssembly/wasi-sdk/releases/download/wasi-sdk-$VERSION/wasi-sdk-$VERSION.0-x86_64-linux.tar.gz"
printf '%s  %s\n' "$SHA256" "$ARCHIVE" | sha256sum -c -

mkdir -p "$DESTINATION"
tar -xzf "$ARCHIVE" -C "$DESTINATION" --strip-components=1
"$DESTINATION/bin/clang" --version
