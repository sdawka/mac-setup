#!/usr/bin/env bash
# Interactive package installation with gum TUI

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"
BREWFILE="$REPO_DIR/Brewfile"
DRY_RUN="${DRY_RUN:-false}"
INSTALL_ALL="${INSTALL_ALL:-false}"

# Extract formulae and casks from Brewfile
get_formulae() {
    grep '^brew "' "$BREWFILE" | sed 's/brew "\([^"]*\)"/\1/'
}

get_casks() {
    grep '^cask "' "$BREWFILE" | sed 's/cask "\([^"]*\)"/\1/'
}

install_selected() {
    local type="$1"
    shift
    local packages=("$@")

    for pkg in "${packages[@]}"; do
        if [[ "$DRY_RUN" == "true" ]]; then
            echo "[DRY RUN] Would install $type: $pkg"
        else
            echo "Installing $pkg..."
            if [[ "$type" == "formula" ]]; then
                brew install "$pkg" || echo "Warning: Failed to install $pkg"
            else
                brew install --cask "$pkg" || echo "Warning: Failed to install $pkg"
            fi
        fi
    done
}

echo "📦 Package Installation"
echo ""

# Get available packages
FORMULAE=($(get_formulae))
CASKS=($(get_casks))

# Fall back to install-all if gum not available
if [[ "$INSTALL_ALL" != "true" ]] && ! command -v gum &>/dev/null; then
    echo "gum not found, installing all packages..."
    INSTALL_ALL=true
fi

if [[ "$INSTALL_ALL" == "true" ]]; then
    echo "Installing all packages..."
    install_selected "formula" "${FORMULAE[@]}"
    install_selected "cask" "${CASKS[@]}"
else
    # Interactive selection with gum
    echo "Select formulae to install (Tab to select, Enter to confirm):"
    SELECTED_FORMULAE=$(gum choose --no-limit --height=15 "${FORMULAE[@]}" || true)

    echo ""
    echo "Select casks to install:"
    SELECTED_CASKS=$(gum choose --no-limit --height=10 "${CASKS[@]}" || true)

    # Install selected packages
    if [[ -n "$SELECTED_FORMULAE" ]]; then
        IFS=$'\n' read -r -d '' -a FORMULA_ARRAY <<< "$SELECTED_FORMULAE" || true
        install_selected "formula" "${FORMULA_ARRAY[@]}"
    fi

    if [[ -n "$SELECTED_CASKS" ]]; then
        IFS=$'\n' read -r -d '' -a CASK_ARRAY <<< "$SELECTED_CASKS" || true
        install_selected "cask" "${CASK_ARRAY[@]}"
    fi
fi

echo ""
echo "Package installation complete!"
