# Core zsh options and settings

# History configuration
HISTFILE="$HOME/.zsh_history"
HISTSIZE=10000
SAVEHIST=10000

# History options
setopt APPEND_HISTORY          # Append to history file
setopt SHARE_HISTORY          # Share history between sessions
setopt HIST_IGNORE_DUPS       # Don't record duplicate commands
setopt HIST_IGNORE_ALL_DUPS   # Remove older duplicates
setopt HIST_IGNORE_SPACE      # Don't record commands starting with space
setopt HIST_REDUCE_BLANKS     # Remove superfluous blanks
setopt HIST_VERIFY            # Show command with history expansion before running

# Directory navigation
setopt AUTO_CD                # Change directory without cd
setopt AUTO_PUSHD             # Push directories to stack
setopt PUSHD_IGNORE_DUPS      # Don't push duplicates
setopt PUSHD_SILENT           # Don't print directory stack

# Completion
setopt AUTO_MENU              # Show completion menu on tab
setopt COMPLETE_IN_WORD       # Complete from both ends of word
setopt ALWAYS_TO_END          # Move cursor to end after completion

# Globbing
setopt EXTENDED_GLOB          # Enable extended globbing
setopt GLOB_DOTS              # Include dotfiles in globbing

# Other useful options
setopt CORRECT               # Correct commands
setopt PROMPT_SUBST          # Enable prompt substitution
