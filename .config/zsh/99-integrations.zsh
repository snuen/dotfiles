# Tool integrations and external sources

# OrbStack integration (from your original .zprofile)
if [[ -f ~/.orbstack/shell/init.zsh ]]; then
    source ~/.orbstack/shell/init.zsh 2>/dev/null || :
fi

# fzf integration (if installed)
if command -v fzf &> /dev/null; then
    # Key bindings for fzf
    source <(fzf --zsh) 2>/dev/null || true
    
    # Custom fzf options
    export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border'
    export FZF_CTRL_T_OPTS="--preview 'cat {}' --preview-window down:3:hidden:wrap --bind '?:toggle-preview'"
    export FZF_CTRL_R_OPTS="--sort --exact"
fi

# direnv integration (if installed)
if command -v direnv &> /dev/null; then
    eval "$(direnv hook zsh)"
fi

# zoxide integration (if installed) - better cd
if command -v zoxide &> /dev/null; then
    eval "$(zoxide init zsh)"
    alias cd="z"
fi

# starship prompt (if installed and preferred over custom prompt)
# Uncomment the following line if you want to use starship instead of the custom prompt
# if command -v starship &> /dev/null; then
#     eval "$(starship init zsh)"
# fi

# Additional completions from Homebrew (if available)
if [[ -d /opt/homebrew/share/zsh-completions ]]; then
    fpath=(/opt/homebrew/share/zsh-completions $fpath)
fi
