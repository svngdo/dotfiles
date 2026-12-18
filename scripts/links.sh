#!/usr/bin/env bash
# links.sh - symlink config files from the repo into $HOME
set -e
source "$(dirname "$0")/lib.sh"

echo "==> Linking config files..."

link .gitconfig               .gitconfig
link zsh/.zshrc               .zshrc
link ghostty/config           .config/ghostty/config
link starship/starship.toml   .config/starship.toml
link fish/config.fish         .config/fish/config.fish
link tmux/tmux.conf           .config/tmux/tmux.conf
link nvim                     .config/nvim
