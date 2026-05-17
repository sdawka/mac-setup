#!/usr/bin/env bash
# Symlink dotfiles to system locations

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"
DRY_RUN="${DRY_RUN:-false}"
INSTALL_ALL="${INSTALL_ALL:-false}"

backup_and_link() {
    local src="$1"
    local dest="$2"
    local name="$3"

    if [[ "$DRY_RUN" == "true" ]]; then
        echo "[DRY RUN] Would symlink $src -> $dest"
        return
    fi

    # Create parent directory if needed
    mkdir -p "$(dirname "$dest")"

    # Backup existing file if it exists and is not a symlink
    if [[ -f "$dest" && ! -L "$dest" ]]; then
        echo "Backing up existing $name to ${dest}.backup"
        mv "$dest" "${dest}.backup"
    fi

    # Remove existing symlink
    [[ -L "$dest" ]] && rm "$dest"

    # Create symlink
    ln -sf "$src" "$dest"
    echo "Linked $name"
}

symlink_zsh() {
    backup_and_link "$REPO_DIR/config/zsh/.zshrc" "$HOME/.zshrc" ".zshrc"
}

symlink_git() {
    backup_and_link "$REPO_DIR/config/git/.gitconfig" "$HOME/.gitconfig" ".gitconfig"
}

symlink_ghostty() {
    local dest="$HOME/Library/Application Support/com.mitchellh.ghostty/config"
    backup_and_link "$REPO_DIR/config/ghostty/config" "$dest" "Ghostty config"
}

echo "🔗 Dotfile Symlinks"
echo ""

# Fall back to install-all if gum not available
if [[ "$INSTALL_ALL" != "true" ]] && ! command -v gum &>/dev/null; then
    echo "gum not found, symlinking all dotfiles..."
    INSTALL_ALL=true
fi

if [[ "$INSTALL_ALL" == "true" ]]; then
    symlink_zsh
    symlink_git
    symlink_ghostty
else
    if gum confirm "Symlink .zshrc?"; then
        symlink_zsh
    fi

    if gum confirm "Symlink .gitconfig?"; then
        symlink_git
    fi

    if gum confirm "Symlink Ghostty config?"; then
        symlink_ghostty
    fi
fi

echo ""
echo "Dotfile symlinks complete!"
