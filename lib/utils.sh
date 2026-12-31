#!/usr/bin/env bash
# Shared output and dependency helpers.
if [[ -t 1 ]]; then
  RED=$'\033[0;31m'; GREEN=$'\033[0;32m'; YELLOW=$'\033[0;33m'; BLUE=$'\033[0;34m'; RESET=$'\033[0m'
else
  RED=''; GREEN=''; YELLOW=''; BLUE=''; RESET=''
fi
info(){ printf '%s[INFO]%s %s\n' "$BLUE" "$RESET" "$*"; }
success(){ printf '%s[ OK ]%s %s\n' "$GREEN" "$RESET" "$*"; }
warn(){ printf '%s[WARN]%s %s\n' "$YELLOW" "$RESET" "$*"; }
die(){ printf '%s[FAIL]%s %s\n' "$RED" "$RESET" "$*" >&2; exit 1; }
have(){ command -v "$1" >/dev/null 2>&1; }
section(){ printf '\n\033[1m%s\033[0m\n' "$*"; printf '%s\n' '----------------------------------------'; }
