#!/usr/bin/env bash
set -euo pipefail
termux_set_repo() {
  local dest
  dest="$PREFIX/etc/termux/chosen_mirrors"
  if [[ -e "$dest" ]]; then
    return
  fi
  ln -s "$PREFIX/etc/termux/mirrors/default" "$dest"
}
main() {
  local pkgs
  termux_set_repo
  pkgs=(git)
  pkg install -y "${pkgs[@]}"
}
main "$@"
