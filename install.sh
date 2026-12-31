#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
DEST="${HOME}/.local/bin"
mkdir -p "$DEST"
install -m 755 "$ROOT/linux-toolkit" "$DEST/linux-toolkit"
mkdir -p "$HOME/.local/lib/linux-toolkit"
cp -R "$ROOT/lib/." "$HOME/.local/lib/linux-toolkit/"
printf 'Installed Linux Toolkit to %s/linux-toolkit\n' "$DEST"
case ":$PATH:" in
  *":$DEST:"*) ;;
  *) printf 'Add this to your shell profile if needed:\n  export PATH="$DEST:$PATH"\n' ;;
esac
printf 'Run: linux-toolkit help\n'
