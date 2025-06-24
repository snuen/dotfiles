# Alias
alias ~="cd ~"
alias ws="cd ~/workspace"

# Mise activation line
eval "$(mise activate zsh)"

# bun completions
[ -s "/Users/sungjoonpark/.bun/_bun" ] && source "/Users/sungjoonpark/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"
