#!/bin/bash

# Main script to manage Debian ricing

# Exit on error
set -e

# --- Functions ---

print_header() {
    echo ""
    echo "==============================================================================="
    echo "$1"
    echo "==============================================================================="
}

run_script() {
    if [ -f "$1" ]; then
        print_header "Running $1..."
        bash "$1"
    else
        echo "Script $1 not found!"
    fi
}

# --- Menu ---

while true; do
    echo ""
    echo "Debian Ricing Menu"
    echo "--------------------"
    echo "1. Install all packages"
    echo "2. Configure all settings"
    echo "3. Install all themes"
    echo "4. Run all steps"
    echo "---"
    echo "11. Install Brave"
    echo "12. Install packages"
    echo "13. Install PipeWire"
    echo "14. Install Ghostty"
    echo "15. Install Mega"
    echo "16. Install Nerd Fonts"
    echo "---"
    echo "21. Configure npm"
    echo "22. Configure Vim"
    echo "23. Configure Zsh"
    echo "24. Configure tap-to-click"
    echo "25. Configure Redshift"
    echo "---"
    echo "31. Install Layan cursors"
    echo "32. Install Luv icons"
    echo "33. Install Nord GTK theme"
    echo "---"
    echo "0. Exit"
    echo ""
    read -p "Enter your choice: " choice

    case $choice in
        1)  run_script "install/brave.sh" && \
            run_script "install/packages.sh" && \
            run_script "install/pipewire.sh" && \
            run_script "install/ghostty.sh" && \
            run_script "install/mega.sh" && \
            run_script "install/nerdfont.sh"
            ;; 
        2)  run_script "config/npm.sh" && \
            run_script "config/vim.sh" && \
            run_script "config/zsh.sh" && \
            run_script "config/tap-to-click.sh" && \
            run_script "config/redshift.sh"
            ;; 
        3)  run_script "themes/layan-cursors.sh" && \
            run_script "themes/luv-icons.sh" && \
            run_script "themes/nord-gtk-theme.sh"
            ;; 
        4)  run_script "install/brave.sh" && \
            run_script "install/packages.sh" && \
            run_script "install/pipewire.sh" && \
            run_script "install/ghostty.sh" && \
            run_script "install/mega.sh" && \
            run_script "install/nerdfont.sh" && \
            run_script "config/npm.sh" && \
            run_script "config/vim.sh" && \
            run_script "config/zsh.sh" && \
            run_script "config/tap-to-click.sh" && \
            run_script "config/redshift.sh" && \
            run_script "themes/layan-cursors.sh" && \
            run_script "themes/luv-icons.sh" && \
            run_script "themes/nord-gtk-theme.sh"
            ;; 
        11) run_script "install/brave.sh" ;; 
        12) run_script "install/packages.sh" ;; 
        13) run_script "install/pipewire.sh" ;; 
        14) run_script "install/ghostty.sh" ;; 
        15) run_script "install/mega.sh" ;; 
        16) run_script "install/nerdfont.sh" ;; 
        21) run_script "config/npm.sh" ;; 
        22) run_script "config/vim.sh" ;; 
        23) run_script "config/zsh.sh" ;; 
        24) run_script "config/tap-to-click.sh" ;; 
        25) run_script "config/redshift.sh" ;; 
        31) run_script "themes/layan-cursors.sh" ;; 
        32) run_script "themes/luv-icons.sh" ;; 
        33) run_script "themes/nord-gtk-theme.sh" ;; 
        0)  exit 0 ;; 
        *)  echo "Invalid choice" ;; 
    esac 
done