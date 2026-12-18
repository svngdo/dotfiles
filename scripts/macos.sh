#!/bin/bash
# macos.sh - applies macOS preferences via "defaults".
# Syntax: defaults write <domain> <key> -<type> <value>
# NSGlobalDomain = system-wide setting

# Ask for the admin password once (sudo lines below)
sudo -v

# --- Finder ---
# Show hidden files
defaults write com.apple.finder AppleShowAllFiles -bool true
# Show path bar
defaults write com.apple.finder ShowPathbar -bool true
# Show all file extensions
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# --- Dock ---
# Auto-hide
defaults write com.apple.dock autohide -bool false
# Icon size (px)
defaults write com.apple.dock tilesize -int 48
# Delay before showing, in seconds (0 = instant)
defaults write com.apple.dock autohide-delay -float 0
# Show/hide animation time, in seconds (0 = none)
defaults write com.apple.dock autohide-time-modifier -float 0.2
# No magnification on hover
defaults write com.apple.dock magnification -bool false

# --- Privacy: ads ---
# Personalized Apple ads off
defaults write com.apple.AdLib allowApplePersonalizedAdvertising -bool false
defaults write com.apple.AdLib forceLimitAdTracking -bool true

# --- Privacy: analytics ---
# Don't share Mac analytics or crash reports with Apple/developers
sudo defaults write "/Library/Application Support/CrashReporter/DiagnosticMessagesHistory" AutoSubmit -bool false
sudo defaults write "/Library/Application Support/CrashReporter/DiagnosticMessagesHistory" ThirdPartyDataSubmit -bool false

# --- Privacy: Siri ---
defaults write com.apple.assistant.support "Assistant Enabled" -bool false
defaults write com.apple.assistant.support "Siri Data Sharing Opt-In Status" -int 2
defaults write com.apple.Siri StatusMenuVisible -bool false
defaults write com.apple.Siri VoiceTriggerUserEnabled -bool false

# --- Privacy: Spotlight, Handoff, network files ---
# No Siri/web suggestions in Spotlight
defaults write com.apple.lookup.shared LookupSuggestionsDisabled -bool true
# Handoff off
defaults -currentHost write com.apple.coreservices.useractivityd ActivityAdvertisingAllowed -bool false
defaults -currentHost write com.apple.coreservices.useractivityd ActivityReceivingAllowed -bool false
# No .DS_Store on network and USB drives
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true
defaults write com.apple.desktopservices DSDontWriteUSBStores -bool true

# --- Security ---
# Require password immediately after sleep/screensaver
defaults write com.apple.screensaver askForPassword -int 1
defaults write com.apple.screensaver askForPasswordDelay -int 0
# Firewall on, stealth mode
sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setglobalstate on
sudo /usr/libexec/ApplicationFirewall/socketfilterfw --setstealthmode on
# Guest account off, no auto-login
sudo defaults write /Library/Preferences/com.apple.loginwindow GuestEnabled -bool false
sudo defaults delete /Library/Preferences/com.apple.loginwindow autoLoginUser 2>/dev/null || true
# Keep security updates on
sudo defaults write /Library/Preferences/com.apple.SoftwareUpdate AutomaticCheckEnabled -bool true
sudo defaults write /Library/Preferences/com.apple.SoftwareUpdate CriticalUpdateInstall -bool true
sudo defaults write /Library/Preferences/com.apple.SoftwareUpdate ConfigDataInstall -bool true

# --- Apply ---
# Restart so changes take effect (they relaunch automatically)
killall Finder Dock || true
