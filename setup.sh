#!/usr/bin/env bash
# setup.sh - sets up a new Mac. Safe to re-run.
set -e

SCRIPTS="$HOME/dotfiles/scripts"

# Ask for the admin password once and keep it alive until the script ends
sudo -v
while true; do
  sudo -n true
  sleep 60
  kill -0 "$$" || exit
done 2>/dev/null &

bash "$SCRIPTS/xcode.sh"
bash "$SCRIPTS/brew.sh"
bash "$SCRIPTS/vscodium.sh"
bash "$SCRIPTS/links.sh"
# bash "$SCRIPTS/firefox.sh"
# bash "$SCRIPTS/macos.sh"

echo "==> Done! Restart your terminal."
