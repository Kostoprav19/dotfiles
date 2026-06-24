#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

info()  { echo "  [*] $*"; }
warn()  { echo "  [!] $*"; }
ok()    { echo "  [+] $*"; }
abort() { echo "  [x] $*"; exit 1; }

link() {
  local src="$1" dst="$2"
  if [ -L "$dst" ]; then
    [ "$(readlink "$dst")" = "$src" ] && return 0
    warn "$dst is a symlink pointing elsewhere; skipping"
    return 1
  fi
  if [ -e "$dst" ]; then
    warn "$dst exists (not a symlink); skipping"
    return 1
  fi
  mkdir -p "$(dirname "$dst")"
  ln -s "$src" "$dst"
  ok "$dst -> $src"
}

# --- $HOME dotfiles ---
if [ -d "$DOTFILES/home" ]; then
  for src in "$DOTFILES"/home/.*; do
    [ -e "$src" ] || continue
    name="$(basename "$src")"
    link "$src" "$HOME/$name"
  done
fi

# --- $XDG_CONFIG_HOME (~/.config) ---
XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
if [ -d "$DOTFILES/config" ]; then
  for src in "$DOTFILES"/config/*; do
    [ -e "$src" ] || continue
    name="$(basename "$src")"
    link "$src" "$XDG_CONFIG_HOME/$name"
  done
fi

# --- zsh: .zshrc -> ~/.config/zsh/<zshrc-file> ---
if [ -d "$DOTFILES/config/zsh" ]; then
  ZSHRC_SRC=$(find "$DOTFILES/config/zsh" -maxdepth 1 -name 'zshrc*' -o -name '.zshrc*' 2>/dev/null | head -1)
  if [ -n "$ZSHRC_SRC" ]; then
    ZSHRC_NAME="$(basename "$ZSHRC_SRC")"
    link "$XDG_CONFIG_HOME/zsh/$ZSHRC_NAME" "$HOME/.zshrc"
  fi
fi

echo ""
ok "Done. Symlinks installed."
ok "To update: edit files normally (symlinks edit the repo), then:"
ok "  cd $DOTFILES && git add -A && git commit && git push"
ok "To pull on another machine:"
ok "  git clone <repo> && cd dotfiles && ./install.sh"
