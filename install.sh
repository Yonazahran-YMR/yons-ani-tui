#!/usr/bin/env bash
set -euo pipefail

BIN_DIR="${HOME}/.local/bin"
mkdir -p "${BIN_DIR}"
install -m 755 "$(dirname "$0")/ani-tui" "${BIN_DIR}/ani-tui"

echo "Installed ani-tui to ${BIN_DIR}/ani-tui"
if ! echo ":${PATH}:" | grep -q ":${BIN_DIR}:"; then
    echo "Note: add ${BIN_DIR} to your PATH to run 'ani-tui' directly."
fi

missing=()
for cmd in python3 mpv fzf; do
    command -v "$cmd" >/dev/null 2>&1 || missing+=("$cmd")
done
if ! command -v ani-cli >/dev/null 2>&1 && ! command -v toru >/dev/null 2>&1; then
    missing+=("ani-cli (or toru)")
fi

if [ ${#missing[@]} -gt 0 ]; then
    echo "Missing recommended/required commands: ${missing[*]}"
fi
