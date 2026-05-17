# Path to Oh My Zsh installation
export ZSH="$HOME/.oh-my-zsh"

# Theme
ZSH_THEME="robbyrussell"

# Plugins
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

source $ZSH/oh-my-zsh.sh

# Forge shell integration (if available)
if command -v forge &> /dev/null; then
    if [[ -z "$_FORGE_PLUGIN_LOADED" ]]; then
        eval "$(forge zsh plugin)"
    fi
    if [[ -z "$_FORGE_THEME_LOADED" ]]; then
        eval "$(forge zsh theme)"
    fi
    export FORGE_EDITOR="nvim"
fi

# PATH additions
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.lmstudio/bin:$PATH"
export PATH="$HOME/.bun/bin:$PATH"

# Bun completions
[ -s "$HOME/.bun/_bun" ] && source "$HOME/.bun/_bun"

# Spawn integration
[ -f ~/.spawnrc ] && source ~/.spawnrc

# Clean up OpenAI base URL if set elsewhere
unset OPENAI_BASE_URL
