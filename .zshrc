# Load all custom zsh configurations
for config_file in $HOME/workspace/dotfiles/.config/zsh/*.zsh; do
  source "$config_file"
done
