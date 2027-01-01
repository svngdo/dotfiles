#!/usr/bin/env bash
# links.sh - symlink config files from the repo into $HOME
set -e
source "$(dirname "$0")/lib.sh"

echo "==> Linking config files..."

# Shared (macOS and Linux)
link .gitconfig                     .gitconfig
link ghostty/config                 .config/ghostty/config
link starship/starship.toml         .config/starship.toml
link fish/config.fish               .config/fish/config.fish
link tmux/tmux.conf                 .config/tmux/tmux.conf
link herdr/config.toml              .config/herdr/config.toml
link nvim                           .config/nvim
link biome/biome.json               .config/biome/biome.json
link editorconfig/.editorconfig     .editorconfig
link shellcheck/.shellcheckrc       .shellcheckrc
copy antigravity-cli/settings.json  .gemini/antigravity-cli/settings.json
copy antigravity-cli/statusline.sh  .gemini/antigravity-cli/statusline.sh
chmod +x "$HOME/.gemini/antigravity-cli/statusline.sh"

# OS-specific paths
case "$(uname -s)" in
  Darwin)
    link biome/biome.json           "Library/Application Support/biome/biome.json"
    link vscodium/settings.json     "Library/Application Support/VSCodium/User/settings.json"
    ;;
  Linux)
    link vscodium/settings.json     .config/VSCodium/User/settings.json
    ;;
  *)
    echo "unsupported OS: $(uname -s)" >&2
    exit 1
    ;;
esac