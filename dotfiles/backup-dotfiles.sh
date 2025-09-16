#!/bin/bash

# This script copies dotfiles from your home directory to the dotfiles directory.

# Exit on error
set -e

# Get the directory of this script
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Backup existing dotfiles in the project
BACKUP_DIR="$DOTFILES_DIR/backup_$(date +%Y%m%d_%H%M%S)"
mkdir -p "$BACKUP_DIR"

# Copy dotfiles from home to the project

cp -r ~/{.config,.vim,.wallpaper,.aliases.sh,.vimrc,.zshrc} "$BACKUP_DIR"
echo "Backup of project dotfiles created in $BACKUP_DIR"

cp -r ~/{.config,.vim,.wallpaper,.aliases.sh,.vimrc,.zshrc} "$DOTFILES_DIR"

echo "Dotfiles copied successfully from home to the project."
