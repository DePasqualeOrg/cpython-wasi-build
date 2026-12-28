#!/usr/bin/env bash
set -euo pipefail

: "${SITE_PACKAGES:?Set SITE_PACKAGES to the destination site-packages directory}"

WORK_DIR="$(mktemp -d)"
cleanup() {
    rm -rf "$WORK_DIR"
}
trap cleanup EXIT

install_wheel() {
    local filename="$1"
    local url="$2"
    local expected_sha256="$3"
    local path="$WORK_DIR/$filename"

    case "$filename" in
        *-none-any.whl) ;;
        *)
            printf 'Refusing non-universal wheel: %s\n' "$filename" >&2
            return 1
            ;;
    esac

    curl --proto '=https' --tlsv1.2 -fsSLo "$path" "$url"
    printf '%s  %s\n' "$expected_sha256" "$path" | sha256sum -c -
    unzip -q "$path" -d "$SITE_PACKAGES"
}

mkdir -p "$SITE_PACKAGES"

install_wheel \
    tzdata-2026.6-py2.py3-none-any.whl \
    https://files.pythonhosted.org/packages/0a/66/9a06c2227fedfd4919f0eaaa8b94377d9730882a7e4f95823c9a331ab5e1/tzdata-2026.6-py2.py3-none-any.whl \
    0a10eec6e13ef16b627fabed9a5f2ba61a62b1c67f327305f4e7e412a70b4aec

install_wheel \
    packaging-26.4-py3-none-any.whl \
    https://files.pythonhosted.org/packages/ba/7b/5504f91c9c2733f693d7759e50ede5d27119d4da7e5836c46d3b5ff81d56/packaging-26.4-py3-none-any.whl \
    81383611a09c1bc0b08b76e0fd5829d7c6824c65b27a6aee339da133f4233ea2

install_wheel \
    python_dateutil-4.0.0-py3-none-any.whl \
    https://files.pythonhosted.org/packages/2f/a9/52b89563d154433d79b51ed1eb4842bf7334cb2696891a7fe135618853d7/python_dateutil-4.0.0-py3-none-any.whl \
    a5e246f79eb80475e691bf93862cead98decd8a498cf53ba0516fcdc0f50dc1c

install_wheel \
    six-1.17.0-py2.py3-none-any.whl \
    https://files.pythonhosted.org/packages/b7/ce/149a00dd41f10bc29e5921b496af8b574d8413afcd5e30dfa0ed46c2cc5e/six-1.17.0-py2.py3-none-any.whl \
    4721f391ed90541fddacab5acf947aa0d3dc7d27b2e1e8eda2be8970586c3274

printf 'Installed verified universal wheels in %s\n' "$SITE_PACKAGES"
