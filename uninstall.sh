#!/usr/bin/env bash
set -Eeuo pipefail
TARGET="${HOME}/.local/bin/linux-toolkit"
if [[ -f "$TARGET" ]]; then rm -- "$TARGET"; printf 'Removed %s\n' "$TARGET"
else printf 'Linux Toolkit is not installed at %s\n' "$TARGET"; fi
