#!/usr/bin/env bash
# vscodium.sh - install VSCodium extensions listed in vscodium/extensions.txt

set -e # stop if any command fails
source "$(dirname "$0")/lib.sh"
load_brew # make sure brew and codium are in PATH

# Skip if VSCodium isn't installed
if ! command -v codium &>/dev/null; then
  echo "codium not found, skipping (is the vscodium cask installed?)"
  exit 0
fi

echo "==> Installing VSCodium extensions..."
# Get already installed extensions (lowercased for matching)
installed=$(codium --list-extensions | tr '[:upper:]' '[:lower:]')

# Remove comments, trailing spaces, and blank lines, then read each extension ID
sed -e 's/#.*//' -e 's/[[:space:]]*$//' -e '/^$/d' "$DOTFILES/vscodium/extensions.txt" \
  | while read -r ext; do
    # Check if it's already installed (exact match, ignoring case)
    if grep -qix "$ext" <<<"$installed"; then
      echo "already installed: $ext"
    else
      # Install it, and keep going if one fails
      codium --install-extension "$ext" || echo "FAILED: $ext"
    fi
  done
