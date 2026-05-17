#!/usr/bin/env bash
# Dock preferences

set -euo pipefail

echo "Configuring Dock..."

# Auto-hide the Dock
defaults write com.apple.dock autohide -bool true

# Set Dock icon size
defaults write com.apple.dock tilesize -int 48

# Minimize windows using scale effect
defaults write com.apple.dock mineffect -string "scale"

# Don't show recent applications
defaults write com.apple.dock show-recents -bool false

# Speed up Dock auto-hide animation
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock autohide-time-modifier -float 0.4

echo "Dock configured. Restart Dock to apply changes."
