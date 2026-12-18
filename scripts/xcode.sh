#!/usr/bin/env bash
# xcode.sh - Xcode command line tools (needed for git and Homebrew)
set -e

echo "==> Checking Xcode command line tools..."
if ! xcode-select -p &>/dev/null; then
  xcode-select --install
  echo "Finish the Xcode tools installation, then press Enter..."
  read -r
fi