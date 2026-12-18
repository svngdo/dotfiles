#!/bin/bash
# export-macos-settings.sh - READ-ONLY. Exports your custom macOS settings
# to ~/dotfiles/macos/export/ for review. Changes nothing.
#
# Output:
#   customized.sh        keys you changed, as ready-to-use "defaults write" lines
#   not-customized.txt   keys still at the macOS default (nothing to save)
#   system-status.txt    security and system state (read-only checks)
#   raw/*.plist          full dump of each domain, for reference only

OUT="$HOME/dotfiles/macos/export"
RAW="$OUT/raw"
mkdir -p "$RAW"

CUSTOM="$OUT/customized.sh"
DEFAULTS_FILE="$OUT/not-customized.txt"
STATUS="$OUT/system-status.txt"

echo "#!/bin/bash"                              > "$CUSTOM"
echo "# Exported $(date '+%Y-%m-%d %H:%M')"    >> "$CUSTOM"
echo "# REVIEW before using. Delete lines you don't want." >> "$CUSTOM"
echo ""                                        >> "$CUSTOM"
: > "$DEFAULTS_FILE"

# section <title> - adds a header to the output files
section() {
  printf '\n# --- %s ---\n' "$1" >> "$CUSTOM"
  printf '\n# --- %s ---\n' "$1" >> "$DEFAULTS_FILE"
}

# check <domain> <key> <comment> [host]
# Reads one key. If you've set it, writes a "defaults write" line.
# If not, records it as default. Pass "host" for -currentHost settings.
check() {
  local domain=$1 key=$2 comment=$3 host=$4
  local flags=() prefix="defaults"
  if [ "$host" = "host" ]; then
    flags=(-currentHost)
    prefix="defaults -currentHost"
  fi

  # Key not set -> still at the macOS default
  local val
  if ! val=$(defaults "${flags[@]}" read "$domain" "$key" 2>/dev/null); then
    echo "$domain $key  # $comment" >> "$DEFAULTS_FILE"
    return
  fi

  # Ask defaults what type the value is (output: "Type is boolean")
  local type
  type=$(defaults "${flags[@]}" read-type "$domain" "$key" 2>/dev/null | awk '{print $3}')

  case "$type" in
    boolean)
      [ "$val" = "1" ] && val=true || val=false
      echo "$prefix write $domain $key -bool $val  # $comment" >> "$CUSTOM" ;;
    integer)
      echo "$prefix write $domain $key -int $val  # $comment" >> "$CUSTOM" ;;
    float)
      echo "$prefix write $domain $key -float $val  # $comment" >> "$CUSTOM" ;;
    string)
      printf '%s write %s %s -string %q  # %s\n' "$prefix" "$domain" "$key" "$val" "$comment" >> "$CUSTOM" ;;
    *)
      # Arrays and dictionaries: too complex to write as one line
      echo "# $domain $key is a $type, see raw/$domain.plist  # $comment" >> "$CUSTOM" ;;
  esac
}

# ===============================================================
# Settings to check (add your own with: check <domain> <key> "<comment>")
# ===============================================================

section "Finder"
check com.apple.finder AppleShowAllFiles          "show hidden files"
check com.apple.finder ShowPathbar                "path bar"
check com.apple.finder ShowStatusBar              "status bar"
check com.apple.finder FXPreferredViewStyle       "default view (icnv/Nlsv/clmv/glyv)"
check com.apple.finder FXDefaultSearchScope       "search scope (SCcf = current folder)"
check com.apple.finder FXEnableExtensionChangeWarning "warn when changing extension"
check com.apple.finder _FXSortFoldersFirst        "folders first when sorting"
check com.apple.finder NewWindowTarget            "new window opens at"
check NSGlobalDomain AppleShowAllExtensions       "show all file extensions"

section "Dock"
check com.apple.dock autohide                     "auto-hide"
check com.apple.dock autohide-delay               "delay before showing (s)"
check com.apple.dock autohide-time-modifier       "show/hide animation (s)"
check com.apple.dock tilesize                     "icon size (px)"
check com.apple.dock magnification                "magnification"
check com.apple.dock largesize                    "magnified icon size"
check com.apple.dock orientation                  "position (left/bottom/right)"
check com.apple.dock show-recents                 "show recent apps"
check com.apple.dock mru-spaces                   "auto-rearrange Spaces"
check com.apple.dock minimize-to-application      "minimize into app icon"
check com.apple.dock launchanim                   "app launch animation"
check com.apple.dock wvous-tl-corner              "hot corner top-left"
check com.apple.dock wvous-tr-corner              "hot corner top-right"
check com.apple.dock wvous-bl-corner              "hot corner bottom-left"
check com.apple.dock wvous-br-corner              "hot corner bottom-right"

section "Keyboard"
check NSGlobalDomain KeyRepeat                    "key repeat speed (lower = faster)"
check NSGlobalDomain InitialKeyRepeat             "delay before repeat"
check NSGlobalDomain ApplePressAndHoldEnabled     "press-and-hold accents (false = key repeat)"
check NSGlobalDomain com.apple.keyboard.fnState   "F-keys as standard function keys"
check NSGlobalDomain NSAutomaticSpellingCorrectionEnabled   "auto-correct"
check NSGlobalDomain NSAutomaticCapitalizationEnabled       "auto-capitalize"
check NSGlobalDomain NSAutomaticPeriodSubstitutionEnabled   "double-space period"
check NSGlobalDomain NSAutomaticQuoteSubstitutionEnabled    "smart quotes"
check NSGlobalDomain NSAutomaticDashSubstitutionEnabled     "smart dashes"

section "Trackpad & mouse"
check NSGlobalDomain com.apple.swipescrolldirection "natural scrolling"
check com.apple.AppleMultitouchTrackpad Clicking    "tap to click"
check com.apple.AppleMultitouchTrackpad TrackpadThreeFingerDrag "three-finger drag"
check com.apple.driver.AppleBluetoothMultitouch.trackpad Clicking "tap to click (Bluetooth)"
check NSGlobalDomain com.apple.trackpad.scaling     "tracking speed"
check NSGlobalDomain com.apple.mouse.scaling        "mouse tracking speed"

section "Appearance & general"
check NSGlobalDomain AppleInterfaceStyle          "dark mode (Dark = on)"
check NSGlobalDomain AppleInterfaceStyleSwitchesAutomatically "auto light/dark"
check NSGlobalDomain AppleShowScrollBars          "scroll bars (Always/Automatic/WhenScrolling)"
check NSGlobalDomain AppleMeasurementUnits        "measurement units"
check NSGlobalDomain AppleMetricUnits             "use metric"
check NSGlobalDomain AppleTemperatureUnit         "temperature unit"
check NSGlobalDomain NSNavPanelExpandedStateForSaveMode "expanded save dialogs"
check NSGlobalDomain NSDocumentSaveNewDocumentsToCloud  "save to iCloud by default"
check NSGlobalDomain NSWindowShouldDragOnGesture  "drag windows with Ctrl+Cmd"
check com.apple.universalaccess reduceMotion      "reduce motion"
check com.apple.universalaccess reduceTransparency "reduce transparency"
check com.apple.menuextra.clock ShowSeconds       "seconds in menu bar clock"
check com.apple.menuextra.clock Show24Hour        "24-hour clock"
check com.apple.WindowManager GloballyEnabled     "Stage Manager"

section "Screenshots"
check com.apple.screencapture location            "save folder"
check
