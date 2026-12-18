#!/bin/bash
# Exported 2026-11-06 11:29
# REVIEW before using. Delete lines you don't want.


# --- Finder ---
defaults write com.apple.finder AppleShowAllFiles -bool true  # show hidden files
defaults write com.apple.finder ShowPathbar -bool true  # path bar
defaults write com.apple.finder ShowStatusBar -bool true  # status bar
defaults write com.apple.finder FXPreferredViewStyle -string Nlsv  # default view (icnv/Nlsv/clmv/glyv)
defaults write com.apple.finder FXDefaultSearchScope -string SCcf  # search scope (SCcf = current folder)
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false  # warn when changing extension
defaults write com.apple.finder _FXSortFoldersFirst -bool true  # folders first when sorting
defaults write com.apple.finder NewWindowTarget -string PfHm  # new window opens at
defaults write NSGlobalDomain AppleShowAllExtensions -bool true  # show all file extensions

# --- Dock ---
defaults write com.apple.dock autohide -bool false  # auto-hide
defaults write com.apple.dock autohide-delay -float 0  # delay before showing (s)
defaults write com.apple.dock autohide-time-modifier -float 0.2  # show/hide animation (s)
defaults write com.apple.dock tilesize -int 40  # icon size (px)
defaults write com.apple.dock magnification -bool false  # magnification
defaults write com.apple.dock largesize -int 80  # magnified icon size
defaults write com.apple.dock orientation -string bottom  # position (left/bottom/right)
defaults write com.apple.dock show-recents -bool false  # show recent apps
defaults write com.apple.dock mru-spaces -bool false  # auto-rearrange Spaces
defaults write com.apple.dock minimize-to-application -bool false  # minimize into app icon
defaults write com.apple.dock wvous-tl-corner -int 1  # hot corner top-left
defaults write com.apple.dock wvous-tr-corner -int 1  # hot corner top-right
defaults write com.apple.dock wvous-br-corner -int 1  # hot corner bottom-right

# --- Keyboard ---
defaults write NSGlobalDomain ApplePressAndHoldEnabled -bool false  # press-and-hold accents (false = key repeat)
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false  # auto-correct
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool true  # auto-capitalize
defaults write NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled -bool true  # double-space period

# --- Trackpad & mouse ---
defaults write NSGlobalDomain com.apple.swipescrolldirection -bool true  # natural scrolling
defaults write com.apple.AppleMultitouchTrackpad Clicking -bool true  # tap to click
defaults write com.apple.AppleMultitouchTrackpad TrackpadThreeFingerDrag -bool true  # three-finger drag
defaults write com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking -bool true  # tap to click (Bluetooth)
defaults write NSGlobalDomain com.apple.trackpad.scaling -float 2.5  # tracking speed
defaults write NSGlobalDomain com.apple.mouse.scaling -float 1.5  # mouse tracking speed

# --- Appearance & general ---
defaults write NSGlobalDomain AppleInterfaceStyleSwitchesAutomatically -bool true  # auto light/dark
defaults write com.apple.universalaccess reduceTransparency -bool false  # reduce transparency
defaults write com.apple.WindowManager GloballyEnabled -bool false  # Stage Manager

# --- Screenshots ---
