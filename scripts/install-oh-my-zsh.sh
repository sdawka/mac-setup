#!/usr/bin/env bash
# Install Oh-My-Zsh and plugins

set -euo pipefail

DRY_RUN="${DRY_RUN:-false}"

install_oh_my_zsh() {
    if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
        echo "Installing Oh-My-Zsh..."
        if [[ "$DRY_RUN" == "true" ]]; then
            echo "[DRY RUN] Would install Oh-My-Zsh"
        else
            sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
        fi
    else
        echo "Oh-My-Zsh already installed."
    fi
}

install_plugin() {
    local name="$1"
    local repo="$2"
    local dest="$HOME/.oh-my-zsh/custom/plugins/$name"

    if [[ ! -d "$dest" ]]; then
        echo "Installing $name plugin..."
        if [[ "$DRY_RUN" == "true" ]]; then
            echo "[DRY RUN] Would clone $repo to $dest"
        else
            git clone "$repo" "$dest"
        fi
    else
        echo "$name plugin already installed."
    fi
}

install_oh_my_zsh

# Install plugins
install_plugin "zsh-autosuggestions" "https://github.com/zsh-users/zsh-autosuggestions"
install_plugin "zsh-syntax-highlighting" "https://github.com/zsh-users/zsh-syntax-highlighting"

echo "Oh-My-Zsh setup complete!"
