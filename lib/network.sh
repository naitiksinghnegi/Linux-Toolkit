#!/usr/bin/env bash
network_report() {
  section "NETWORK DIAGNOSTICS"
  if have ip; then
    printf 'Interfaces and addresses:\n'; ip -brief address 2>/dev/null || ip address
    printf '\nRoutes:\n'; ip route 2>/dev/null | head -n 12
  else warn "ip command not found (install iproute2 for interface details)."; fi
  printf '\nConnectivity check:\n'
  if have curl && curl -IsS --max-time 5 https://www.example.com >/dev/null 2>&1; then success "HTTPS connectivity is available."
  elif have ping && ping -c 1 -W 3 1.1.1.1 >/dev/null 2>&1; then success "Internet responds to ping; HTTPS check unavailable."
  else warn "Could not confirm internet connectivity."; fi
  if [[ -r /etc/resolv.conf ]]; then printf '\nConfigured DNS servers:\n'; awk '/^nameserver/ {print $2}' /etc/resolv.conf; fi
}
dns_lookup() {
  local domain="${1:-}"
  [[ -n "$domain" ]] || { warn "Provide a domain name."; return 2; }
  section "DNS LOOKUP: $domain"
  if have getent; then getent ahosts "$domain" | awk '!seen[$1]++ {print $1}' | head -n 10
  elif have nslookup; then nslookup "$domain"
  elif have host; then host "$domain"
  else warn "Install dnsutils or bind-utils for DNS lookup."; return 1; fi
}
ping_test() {
  local host="${1:-}"
  [[ -n "$host" ]] || { warn "Provide a hostname or IP address."; return 2; }
  have ping || { warn "The ping command is not installed."; return 1; }
  section "PING TEST: $host"
  ping -c 4 -W 3 "$host"
}
