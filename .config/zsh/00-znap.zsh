# Bootstrap znap (zsh-snap plugin manager)
# https://github.com/marlonrichert/zsh-snap
ZNAP_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/zsh-snap"

[[ -r "$ZNAP_DIR/znap.zsh" ]] ||
    git clone --depth 1 -- https://github.com/marlonrichert/zsh-snap.git "$ZNAP_DIR"

source "$ZNAP_DIR/znap.zsh"

# Plugins (must load before compinit)
znap source marlonrichert/zsh-autocomplete
