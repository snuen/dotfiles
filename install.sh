#!/bin/bash

# Dotfiles installation script
# This script creates symlinks from home directory to dotfiles repository

DOTFILES_DIR="$HOME/workspace/dotfiles"

echo "🔧 Setting up dotfiles..."

# Function to create symlink with backup
create_symlink() {
    local source="$1"
    local target="$2"
    
    if [ -L "$target" ]; then
        echo "⚠️  Removing existing symlink: $target"
        rm "$target"
    elif [ -f "$target" ]; then
        echo "📦 Backing up existing file: $target -> ${target}.backup"
        mv "$target" "${target}.backup"
    fi
    
    echo "🔗 Creating symlink: $target -> $source"
    ln -s "$source" "$target"
}

# Check if dotfiles directory exists
if [ ! -d "$DOTFILES_DIR" ]; then
    echo "❌ Dotfiles directory not found: $DOTFILES_DIR"
    exit 1
fi

# Create symlinks for zsh configs
create_symlink "$DOTFILES_DIR/.zshrc" "$HOME/.zshrc"
create_symlink "$DOTFILES_DIR/.zprofile" "$HOME/.zprofile"

echo "✅ Dotfiles installation complete!"
echo "🔄 Reload your shell with: source ~/.zshrc"
