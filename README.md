# Mac Setup

One-liner setup for a new Mac with interactive package selection.

## Quick Start

```bash
curl -fsSL https://raw.githubusercontent.com/YOUR_USERNAME/mac-setup/main/setup.sh | bash
```

## Options

### Interactive Mode (default)
Select packages and configurations interactively:
```bash
./setup.sh
```

### Install Everything
Skip all prompts and install everything:
```bash
./setup.sh --all
```

### Dry Run
See what would happen without making changes:
```bash
./setup.sh --dry-run
```

## What's Included

### Packages (Brewfile)
- **Formulae:** gh, node, ffmpeg, cmake, python, tailscale, opencode, turso
- **Casks:** claude-code, ghostty, 1password-cli, scroll-reverser

### Dotfiles
- **Ghostty:** Tokyo Night theme, transparency, global toggle
- **Zsh:** Oh-My-Zsh with autosuggestions and syntax highlighting
- **Git:** User config and URL rewrites

### macOS Preferences
- **Dock:** Auto-hide, smaller icons, no recents
- **Finder:** Show extensions, hidden files, list view
- **Keyboard:** Fast repeat, no auto-correct

## Customization

Edit files in this repo and push changes. On the next Mac, pull the latest.

## License

MIT
