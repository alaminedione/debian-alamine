#!/bin/bash

# This script installs Nerd Fonts.

# Run the installer script
bash -c "$(curl -fsSL https://raw.githubusercontent.com/officialrajdeepsingh/nerd-fonts-installer/main/install.sh)"

# Update the font cache
fc-cache -f -v
