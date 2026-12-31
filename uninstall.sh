#!/usr/bin/env bash
set -Eeuo pipefail
TARGET="${HOME}/.local/bin/linux-toolkit"
if [[ -f "$TARGET" ]]; then rm -- "$TARGET"; printf 'Removed %s\n' "$TARGET"
rm -rf -- "${HOME}/.local/lib/linux-toolkit"
else printf 'Linux Toolkit is not installed at %s\n' "$TARGET"; fi
