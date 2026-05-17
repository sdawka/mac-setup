#!/usr/bin/env bash
# Install Homebrew and gum

set -euo pipefail

DRY_RUN="${DRY_RUN:-false}"

install_xcode_cli() {
    if ! xcode-select -p &>/dev/null; then
        echo "Installing Xcode Command Line Tools..."
        if [[ "$DRY_RUN" == "true" ]]; then
            echo "[DRY RUN] Would install Xcode CLI tools"
        else
            xcode-select --install
            echo "Please complete the Xcode CLI tools installation, then re-run this script."
            exit 0
        fi
    else
        echo "Xcode CLI tools already installed."
    fi
}

install_homebrew() {
    if ! command -v brew &>/dev/null; then
        echo "Installing Homebrew..."
        if [[ "$DRY_RUN" == "true" ]]; then
            echo "[DRY RUN] Would install Homebrew"
        else
            /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

            # Add Homebrew to PATH for Apple Silicon
            if [[ -f /opt/homebrew/bin/brew ]]; then
                eval "$(/opt/homebrew/bin/brew shellenv)"
            fi
        fi
    else
        echo "Homebrew already installed."
    fi
}

install_gum() {
    if ! command -v gum &>/dev/null; then
        echo "Installing gum..."
        if [[ "$DRY_RUN" == "true" ]]; then
            echo "[DRY RUN] Would install gum"
        else
            brew install gum
        fi
    else
        echo "gum already installed."
    fi
}

install_xcode_cli
install_homebrew
install_gum

echo "Prerequisites installed!"
