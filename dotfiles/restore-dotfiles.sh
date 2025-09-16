#!/bin/bash

# This script copies dotfiles from the dotfiles directory to your home directory.

# Exit on error
set -e

# Get the directory of this script
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Backup existing dotfiles in the home directory
BACKUP_DIR="~/dotfiles_backup_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"

# Copy dotfiles from the project to home

cp -r ~/.config ~/.vim ~/.wallpaper ~/.aliases.sh ~/.vimrc ~/.zshrc "$BACKUP_DIR"
echo "Backup of home dotfiles created in $BACKUP_DIR"

cp -r "$DOTFILES_DIR"/{.config,.vim,.wallpaper,.aliases.sh,.vimrc,.zshrc} ~/

echo "Dotfiles copied successfully from the project to home."
