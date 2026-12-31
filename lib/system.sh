#!/usr/bin/env bash
system_summary() {
  section "SYSTEM SUMMARY"
  if [[ -r /etc/os-release ]]; then . /etc/os-release; printf 'OS:           %s\n' "${PRETTY_NAME:-Linux}"
  else printf 'OS:           Linux (distribution details unavailable)\n'; fi
  printf 'Hostname:     %s\n' "$(hostname 2>/dev/null || echo unknown)"
  printf 'Kernel:       %s\n' "$(uname -r)"
  printf 'Architecture: %s\n' "$(uname -m)"
  printf 'Uptime:       %s\n' "$(uptime -p 2>/dev/null || uptime 2>/dev/null | sed 's/.*up /up /;s/, *[0-9]* user.*//')"
  if have lscpu; then printf 'CPU:          %s\n' "$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/,"",$2); print $2; exit}')"; fi
  if have nproc; then printf 'CPU cores:    %s\n' "$(nproc)"; fi
  if have free; then printf '\nMemory:\n'; free -h; fi
  if have df; then printf '\nDisk usage:\n'; df -hT -x tmpfs -x devtmpfs 2>/dev/null | head -n 12; fi
}
resource_report() {
  section "RESOURCE USAGE"
  if have uptime; then uptime; fi
  if have free; then printf '\nMemory:\n'; free -h; fi
  if have df; then printf '\nFilesystem usage:\n'; df -h -x tmpfs -x devtmpfs 2>/dev/null; fi
  if [[ -r /proc/loadavg ]]; then printf '\nLoad averages: '; cat /proc/loadavg; fi
}
process_report() {
  section "TOP PROCESSES BY MEMORY"
  if have ps; then ps -eo pid,comm,%cpu,%mem,rss --sort=-%mem | head -n 16
  else warn "The ps command is not available."; fi
}
