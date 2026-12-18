#!/usr/bin/env bash
# vscodium.sh - install VSCodium extensions listed in vscodium/extensions.txt
set -e
source "$(dirname "$0")/lib.sh"
load_brew

if ! command -v codium &>/dev/null; then
  echo "  codium not found, skipping (is the vscodium cask installed?)"
  exit 0
fi

echo "==> Installing VSCodium extensions..."
installed=$(codium --list-extensions | tr '[:upper:]' '[:lower:]')

# Strip comments and blank lines, then install each ID
sed -e 's/#.*//' -e 's/[[:space:]]*$//' -e '/^$/d' "$DOTFILES/vscodium/extensions.txt" |
while read -r ext; do
  if grep -qix "$ext" <<<"$installed"; then
    echo "  already installed: $ext"
  else
    codium --install-extension "$ext" || echo "  FAILED: $ext"
  fi
done