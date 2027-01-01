#!/usr/bin/env bash
# brew.sh - install Homebrew and everything in the Brewfile
set -e
source "$(dirname "$0")/lib.sh"

echo "==> Checking Homebrew..."
if ! command -v brew &>/dev/null && [ ! -x /opt/homebrew/bin/brew ] && [ ! -x /usr/local/bin/brew ]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
load_brew

echo "==> Installing apps and tools from Brewfile..."
brew bundle --file="$DOTFILES/brew/Brewfile"
