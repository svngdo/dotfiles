#!/usr/bin/env bash
# firefox.sh - create the Firefox profile and link user.js / chrome into it
set -e
source "$(dirname "$0")/lib.sh"

echo "==> Setting up Firefox profile..."
FF_BIN="/Applications/Firefox.app/Contents/MacOS/firefox"
FF_PROFILES="$HOME/Library/Application Support/Firefox/Profiles"
FF_NAME="user-profile"

if [ ! -x "$FF_BIN" ]; then
  echo "  Firefox not installed, skipping."
  exit 0
fi

# Create the profile once (Firefox must not be running)
if ! compgen -G "$FF_PROFILES/*.$FF_NAME" >/dev/null; then
  "$FF_BIN" -CreateProfile "$FF_NAME"
fi

# Folder is named <random>.user-profile, so find it by suffix
ff_profile=$(compgen -G "$FF_PROFILES/*.$FF_NAME" | head -n1)

# link() expects paths relative to $HOME
link firefox/user.js "${ff_profile#"$HOME"/}/user.js"
link firefox/chrome  "${ff_profile#"$HOME"/}/chrome"