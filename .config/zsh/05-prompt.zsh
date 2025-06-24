# Prompt configuration

# Enable colors
autoload -U colors && colors

# Git prompt function
function git_prompt_info() {
    local git_branch
    git_branch=$(git symbolic-ref --short HEAD 2>/dev/null)
    if [[ -n $git_branch ]]; then
        local git_status
        git_status=$(git status --porcelain 2>/dev/null)
        if [[ -n $git_status ]]; then
            echo " %F{red}($git_branch*)%f"
        else
            echo " %F{green}($git_branch)%f"
        fi
    fi
}

# Directory prompt (show last 2 directories)
function dir_prompt() {
    echo "%F{blue}%2~%f"
}

# Simple, clean prompt
PROMPT='$(dir_prompt)$(git_prompt_info) %F{cyan}❯%f '

# Right prompt with timestamp
RPROMPT='%F{240}%T%f'

# Continuation prompt
PROMPT2='%F{cyan}❯%f '

# Selection prompt
PROMPT3='?# '

# Execution trace prompt
PROMPT4='+%N:%i:%_> '
