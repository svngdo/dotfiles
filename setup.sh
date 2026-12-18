#!/usr/bin/env bash
# setup.sh - sets up a new Mac. Safe to re-run.
set -e

DOTFILES="$HOME/dotfiles"

# Ask for the admin password once and keep it alive until the script ends
sudo -v
while true; do sudo -n true; sleep 60; kill -0 "$$" || exit; done 2>/dev/null &

bash "$DOTFILES/scripts/xcode.sh"
bash "$DOTFILES/scripts/homebrew.sh"
bash "$DOTFILES/scripts/vscodium.sh"
bash "$DOTFILES/scripts/links.sh"
bash "$DOTFILES/scripts/firefox.sh"
bash "$DOTFILES/scripts/macos.sh"

echo "==> Done! Restart your terminal."
