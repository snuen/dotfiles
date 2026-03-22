# Environment variables and exports

# Default editor
export EDITOR="code"
export VISUAL="code"

# Language
export LANG="en_US.UTF-8"
export LC_ALL="en_US.UTF-8"

# PATH modifications
export PATH="/opt/homebrew/bin:$PATH"
export PATH="$HOME/.local/bin:$PATH"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

# Mise (if using for version management)
if command -v mise &> /dev/null; then
    znap eval mise 'mise activate zsh'
fi

# Custom function path
fpath=($HOME/workspace/dotfiles/.config/zsh/functions $fpath)

# Completion path
fpath=($HOME/workspace/dotfiles/.config/zsh/completions $fpath)

# Load custom functions
autoload -Uz $HOME/workspace/dotfiles/.config/zsh/functions/*(:t)
