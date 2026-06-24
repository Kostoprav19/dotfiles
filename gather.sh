#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"
XDG_CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}"

info()  { echo "  [*] $*"; }
ok()    { echo "  [+] $*"; }
skip()  { echo "  [-] $* (not found)"; }

gather_file() {
  local src="$1" dst="$DOTFILES/$2"
  if [ -e "$src" ]; then
    mkdir -p "$(dirname "$dst")"
    cp -rL "$src" "$dst"
    ok "$2"
  else
    skip "$2"
  fi
}

gather_dir() {
  local src="$1" dst="$DOTFILES/$2"
  if [ -d "$src" ]; then
    mkdir -p "$dst"
    rsync -a --delete --exclude='._*' --exclude='*.mdb' "$src"/ "$dst"/
    ok "$2/"
  else
    skip "$2/"
  fi
}

echo "Gathering configs into $DOTFILES"
echo ""

# --- zsh ---
gather_dir  "$XDG_CONFIG/zsh"     "config/zsh"
gather_file "$HOME/.aliases"      "home/.aliases"

# --- nvim ---
gather_dir  "$XDG_CONFIG/nvim"    "config/nvim"

# --- zed ---
gather_dir  "$XDG_CONFIG/zed"     "config/zed"

# --- ghostty ---
gather_dir  "$XDG_CONFIG/ghostty" "config/ghostty"

# --- tmux ---
gather_file "$HOME/.tmux.conf"    "home/.tmux.conf"

# --- vim ---
gather_file "$HOME/.vimrc"        "home/.vimrc"

echo ""
ok "Done. Review changes with: cd $DOTFILES && git diff"
