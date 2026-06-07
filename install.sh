#!/usr/bin/env sh
# Installer for zsh-kali-rounded.
# Installs the theme (oh-my-zsh if present, else sources it) and the fastfetch config.
set -e

SRC_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

# --- theme ---
if [ -d "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes" ]; then
  DEST="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/kali-rounded.zsh-theme"
  cp "$SRC_DIR/kali-rounded.zsh-theme" "$DEST"
  echo "Installed theme -> $DEST"
  echo "Now set  ZSH_THEME=\"kali-rounded\"  in ~/.zshrc"
else
  echo "oh-my-zsh not found. Add this line to ~/.zshrc instead:"
  echo "  source $SRC_DIR/kali-rounded.zsh-theme"
fi

# --- fastfetch config (optional) ---
if command -v fastfetch >/dev/null 2>&1; then
  mkdir -p "$HOME/.config/fastfetch"
  cp "$SRC_DIR/fastfetch/config.jsonc" "$HOME/.config/fastfetch/config.jsonc"
  echo "Installed fastfetch config -> ~/.config/fastfetch/config.jsonc"
fi

echo "Done. Restart your shell:  exec zsh"
