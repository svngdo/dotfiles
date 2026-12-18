#!/usr/bin/env bash
# backup-firefox-bookmarks.sh - copy newest bookmark backup into dotfiles
set -e

PROFILE_DIR=$(ls -d "$HOME/Library/Application Support/Firefox/Profiles/"*.svngdo | head -n1)
DEST="$HOME/dotfiles/firefox/bookmarks"

mkdir -p "$DEST"
latest=$(ls -t "$PROFILE_DIR"/bookmarkbackups/*.jsonlz4 | head -n1)
cp "$latest" "$DEST/"
echo "Saved $(basename "$latest")"
