#!/usr/bin/env bash
package_status() {
  section "PACKAGE MANAGER"
  if have apt-get; then
    printf 'Detected: APT (Debian, Ubuntu or Zorin OS)\n'
    if have dpkg; then printf 'Installed packages: '; dpkg-query -W -f='\${binary:Package}\n' 2>/dev/null | wc -l; fi
    printf 'Run "sudo apt update" when you are ready to refresh package lists.\n'
  elif have dnf; then printf 'Detected: DNF (Fedora family)\n'
  elif have pacman; then printf 'Detected: Pacman (Arch family)\n'
  elif have zypper; then printf 'Detected: Zypper (openSUSE)\n'
  else warn "No supported package manager detected."; fi
  warn "This check does not install, remove or upgrade packages."
}
clean_apt_cache() {
  section "APT CACHE CLEANUP"
  if ! have apt-get; then warn "This action is currently supported only on APT-based systems."; return 1; fi
  printf 'This removes downloaded package archives from the APT cache.\n'
  printf 'It does not remove installed applications or personal files.\n\n'
  if [[ -d /var/cache/apt/archives ]]; then du -sh /var/cache/apt/archives 2>/dev/null || true; fi
  read -r -p "Continue with 'sudo apt-get clean'? [y/N] " answer
  case "$answer" in
    y|Y|yes|YES) sudo apt-get clean && success "APT package cache cleaned." ;;
    *) info "No changes made." ;;
  esac
}
