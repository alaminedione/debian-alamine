#!/bin/bash

# Exit on error
set -e

# Function to check if a command exists
command_exists() {
    command -v "$1" &> /dev/null
}

# --- Package Installation ---

# Update package list
sudo apt update

# Install basic utilities and development tools
echo "Installing basic utilities and development tools..."
sudo apt install -y galculator ripgrep nodejs npm gammastep fastfetch bat trash-cli i3lock-fancy vlc feh thunar file-roller clementine podman freedownloadmanager  fd-find\
    gcc clang ranger gnome-boxes blueman network-manager ccache sccache zoxide

# Install yt-dlp
echo "Installing yt-dlp..."
sudo apt install -y yt-dlp

# Install lazygit
echo "Installing lazygit..."
sudo apt install -y lazygit

# --- Rust ---
if command_exists rustc; then
    echo "Rust is already installed."
else
    echo "Installing Rust..."
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
fi

# --- Exa (Rust-based ls replacement) ---
if command_exists exa; then
    echo "Exa is already installed."
else
    if command_exists cargo; then
        echo "Installing Exa..."
        cargo install exa
    else
        echo "Cargo (Rust package manager) not found. Please install Rust first to install Exa."
    fi
fi


#TODO: installer oneetch avec cargo

# --- Flatpak ---
if command_exists flatpak; then
    echo "Flatpak is already installed."
else
    echo "Installing Flatpak..."
    sudo apt install -y flatpak
    flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo
fi

# --- Flatpak Applications ---
echo "Installing Flatpak applications..."
flatpak install flathub org.telegram.desktop
flatpak install flathub org.onlyoffice.desktopeditors

# --- Thunar (MTP and thumbnails) ---
echo "Installing Thunar MTP and thumbnail plugins..."
sudo apt install -y gvfs-backends mtp-tools tumbler tumbler-plugins-extra ffmpegthumbnailer

# --- File Roller archive formats ---
echo "Installing archive format support for File Roller..."
sudo apt install -y p7zip-full unzip poppler-utils gzip bzip2 lzma xz-utils arj cabextract rpm2cpio unar ncompress lzop lzip sharutils jlha-utils

# --- MTPfs ---
echo "Installing MTPfs..."
sudo apt install -y mtpfs jmtpfs gmtp go-mtpfs

# --- pnpm ---
if command_exists pnpm; then
    echo "pnpm is already installed."
else
    echo "Installing pnpm..."
    npm install -g pnpm
fi

echo "All packages installed successfully."
