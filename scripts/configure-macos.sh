#!/usr/bin/env bash
# Apply macOS configurations interactively

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(dirname "$SCRIPT_DIR")"
DRY_RUN="${DRY_RUN:-false}"
INSTALL_ALL="${INSTALL_ALL:-false}"

# Fall back to install-all if gum not available
if [[ "$INSTALL_ALL" != "true" ]] && ! command -v gum &>/dev/null; then
    echo "gum not found, applying all macOS preferences..."
    INSTALL_ALL=true
fi

run_macos_script() {
    local script="$1"
    local name="$2"

    if [[ "$INSTALL_ALL" == "true" ]] || gum confirm "Apply $name preferences?"; then
        DRY_RUN="$DRY_RUN" bash "$script"
    fi
}

echo "🍎 macOS Configuration"
echo ""

run_macos_script "$REPO_DIR/macos/dock.sh" "Dock"
run_macos_script "$REPO_DIR/macos/finder.sh" "Finder"
run_macos_script "$REPO_DIR/macos/keyboard.sh" "Keyboard"

if [[ "$DRY_RUN" != "true" && "$INSTALL_ALL" != "true" ]]; then
    if gum confirm "Restart Dock and Finder to apply changes?"; then
        killall Dock 2>/dev/null || true
        killall Finder 2>/dev/null || true
    fi
fi

echo ""
echo "macOS configuration complete!"
