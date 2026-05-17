#!/usr/bin/env bash
# macOS defaults orchestrator

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DRY_RUN="${DRY_RUN:-false}"

run_script() {
    local script="$1"
    if [[ "$DRY_RUN" == "true" ]]; then
        echo "[DRY RUN] Would run: $script"
    else
        bash "$script"
    fi
}

echo "Applying macOS defaults..."

run_script "$SCRIPT_DIR/dock.sh"
run_script "$SCRIPT_DIR/finder.sh"
run_script "$SCRIPT_DIR/keyboard.sh"

if [[ "$DRY_RUN" != "true" ]]; then
    echo ""
    echo "Restarting affected applications..."
    killall Dock 2>/dev/null || true
    killall Finder 2>/dev/null || true
fi

echo "macOS defaults applied!"
