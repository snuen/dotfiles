# Key bindings and input handling

# Use emacs key bindings
bindkey -e

# History search
bindkey '^R' history-incremental-search-backward
bindkey '^S' history-incremental-search-forward

# Word movement
bindkey '^[[1;5C' forward-word    # Ctrl+Right
bindkey '^[[1;5D' backward-word   # Ctrl+Left

# Line editing
bindkey '^A' beginning-of-line    # Ctrl+A
bindkey '^E' end-of-line          # Ctrl+E
bindkey '^K' kill-line            # Ctrl+K
bindkey '^U' kill-whole-line      # Ctrl+U
bindkey '^W' backward-kill-word   # Ctrl+W

# Directory navigation
bindkey -s '^O' 'cd ..\n'         # Ctrl+O to go up a directory

# Clear screen
bindkey '^L' clear-screen         # Ctrl+L

# Accept autosuggestion
bindkey '^F' forward-char         # Ctrl+F to accept suggestion

# Delete key fix
bindkey '^[[3~' delete-char       # Delete key
