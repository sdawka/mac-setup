#!/usr/bin/env bash
# Mac Setup - Bootstrap script
# Usage: curl -fsSL https://raw.githubusercontent.com/USER/mac-setup/main/setup.sh | bash
# Options:
#   --all      Install everything without prompts
#   --dry-run  Show what would happen without making changes

set -euo pipefail

# Parse arguments
DRY_RUN=false
INSTALL_ALL=false

for arg in "$@"; do
    case $arg in
        --dry-run)
            DRY_RUN=true
            ;;
        --all)
            INSTALL_ALL=true
            ;;
    esac
done

export DRY_RUN
export INSTALL_ALL

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_header() {
    echo ""
    echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
    echo -e "${BLUE}  🍎 Mac Setup${NC}"
    echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
    echo ""
    [[ "$DRY_RUN" == "true" ]] && echo -e "${RED}[DRY RUN MODE]${NC}"
    [[ "$INSTALL_ALL" == "true" ]] && echo -e "${GREEN}[INSTALL ALL MODE]${NC}"
    echo ""
}

# Determine repo location
if [[ -f "$(dirname "${BASH_SOURCE[0]}")/Brewfile" ]]; then
    # Running from cloned repo
    REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
else
    # Running from curl | bash - clone to temp
    REPO_DIR="$(mktemp -d)/mac-setup"
    echo "Cloning mac-setup repository..."
    if [[ "$DRY_RUN" == "true" ]]; then
        echo "[DRY RUN] Would clone repository to $REPO_DIR"
        # Create mock structure for dry run
        mkdir -p "$REPO_DIR/scripts" "$REPO_DIR/macos"
    else
        git clone https://github.com/YOUR_USERNAME/mac-setup.git "$REPO_DIR"
    fi
fi

cd "$REPO_DIR"

print_header

# Step 1: Install prerequisites (Homebrew + gum)
echo "Step 1: Installing prerequisites..."
bash scripts/install-homebrew.sh

# Step 2: Install packages
echo ""
echo "Step 2: Installing packages..."
bash scripts/install-packages.sh

# Step 3: Install Oh-My-Zsh
echo ""
echo "Step 3: Setting up Oh-My-Zsh..."
bash scripts/install-oh-my-zsh.sh

# Step 4: Symlink dotfiles
echo ""
echo "Step 4: Symlinking dotfiles..."
bash scripts/symlink-dotfiles.sh

# Step 5: Configure macOS
echo ""
echo "Step 5: Configuring macOS..."
bash scripts/configure-macos.sh

echo ""
echo -e "${GREEN}════════════════════════════════════════════════════════════${NC}"
echo -e "${GREEN}  ✅ Mac setup complete!${NC}"
echo -e "${GREEN}════════════════════════════════════════════════════════════${NC}"
echo ""
echo "You may need to:"
echo "  • Restart your terminal for shell changes"
echo "  • Log out and back in for some macOS changes"
echo ""
