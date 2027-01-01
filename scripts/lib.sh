#!/usr/bin/env bash
# lib.sh - shared helpers, sourced by the other scripts (don't run directly)

# Repo root, derived from this file's location (scripts/ is one level down)
DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Put Homebrew on PATH for the current process (path differs by chip)
load_brew() {
  if [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)" # Apple Silicon
  elif [ -x /usr/local/bin/brew ]; then
    eval "$(/usr/local/bin/brew shellenv)" # Intel
  fi
}

# link <path in repo> <path relative to $HOME>
# e.g. link .zshrc .zshrc  ->  ~/.zshrc -> ~/dotfiles/.zshrc
link() {
  local src="$DOTFILES/$1"
  local dest="$HOME/$2"

  mkdir -p "$(dirname "$dest")"

  # Back up a real file/folder (not a symlink) before replacing it
  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    local backup
    backup="$dest.backup.$(date +%Y%m%d-%H%M%S)"
    mv "$dest" "$backup"
    echo "backed up $dest to $backup"
  fi

  # -s symbolic
  # -f replace existing
  # -n don't follow an existing dir link
  ln -sfn "$src" "$dest"
  echo "linked $dest"
}

# copy <path in repo> <path relative to $HOME>
copy() {
  local src="$DOTFILES/$1"
  local dest="$HOME/$2"

  if [ ! -f "$src" ]; then
    echo "missing $src" >&2
    return 1
  fi

  mkdir -p "$(dirname "$dest")"

  if [ -L "$dest" ]; then
    # Remove an old symlink so cp doesn't write through it
    rm "$dest"
  elif [ -e "$dest" ] && ! cmp -s "$src" "$dest"; then
    # Back up only when the contents differ
    local backup
    backup="$dest.backup.$(date +%Y%m%d-%H%M%S)"
    mv "$dest" "$backup"
    echo "backed up $dest to $backup"
  fi

  cp "$src" "$dest"
  echo "copied $dest"
}
