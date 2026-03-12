#!/usr/bin/env bash
set -e

DOTFILES="$(cd "$(dirname "$0")" && pwd)"

# Install Homebrew
if ! command -v brew &>/dev/null; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

# Install packages
brew bundle --file="$DOTFILES/Brewfile"

# Symlink dotfiles
ln -sf "$DOTFILES/.zshrc"       "$HOME/.zshrc"
ln -sf "$DOTFILES/.tmux.conf"   "$HOME/.tmux.conf"
ln -sf "$DOTFILES/.wezterm.lua" "$HOME/.wezterm.lua"

echo "Done!"
