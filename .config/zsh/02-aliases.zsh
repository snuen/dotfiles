# Aliases and shortcuts

# Basic navigation
alias ~="cd ~"
alias ws="cd ~/workspace"
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."

# File operations
alias ll="ls -alh"
alias la="ls -la"
alias l="ls -l"
alias ls="ls -G"  # colorized output on macOS

# Git shortcuts
alias g="git"
alias gs="git status"
alias ga="git add"
alias gc="git commit"
alias gp="git push"
alias gl="git pull"
alias gd="git diff"
alias gb="git branch"
alias gco="git checkout"
alias gcb="git checkout -b"
alias glog="git log --oneline --graph --decorate"

# Development shortcuts
alias code.="code ."
alias serve="python3 -m http.server"
alias py="python3"
alias pip="pip3"

# System shortcuts
alias reload="source ~/.zshrc"
alias c="clear"
alias h="history"
alias grep="grep --color=auto"

# Docker shortcuts (if using Docker)
if command -v docker &> /dev/null; then
    alias d="docker"
    alias dc="docker-compose"
    alias dps="docker ps"
    alias di="docker images"
fi

# Homebrew shortcuts
if command -v brew &> /dev/null; then
    alias br="brew"
    alias bri="brew install"
    alias brs="brew search"
    alias bru="brew update && brew upgrade"
    alias brc="brew cleanup"
fi
