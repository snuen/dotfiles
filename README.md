# Dotfiles

My personal dotfiles repository for macOS development environment.

## Contents

- `.zshrc` - Zsh shell configuration with aliases and tool integrations
- `.zprofile` - Zsh profile configuration for Homebrew and OrbStack
- `install.sh` - Setup script to create symlinks

## Tools Configured

- **Zsh** - Shell configuration with custom aliases
- **Mise** - Runtime version manager
- **Bun** - JavaScript runtime and package manager  
- **Homebrew** - macOS package manager
- **OrbStack** - Docker Desktop alternative

## Installation

```bash
# Clone the repository
git clone <repository-url> ~/workspace/dotfiles

# Run the install script
cd ~/workspace/dotfiles
./install.sh
```

## Manual Installation

```bash
# Backup existing configs
mv ~/.zshrc ~/.zshrc.backup
mv ~/.zprofile ~/.zprofile.backup

# Create symlinks
ln -s ~/workspace/dotfiles/.zshrc ~/.zshrc
ln -s ~/workspace/dotfiles/.zprofile ~/.zprofile

# Reload shell
source ~/.zshrc
```

## Aliases

- `~` - Navigate to home directory
- `ws` - Navigate to workspace directory

## Adding New Configs

1. Add the config file to this repository
2. Update the install script to create the symlink
3. Commit and push changes
