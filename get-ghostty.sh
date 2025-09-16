#!/bin/bash

# Variables
REPO_LIST="/etc/apt/sources.list.d/home:clayrisser:bookworm.list"
KEYRING="/etc/apt/trusted.gpg.d/home_clayrisser_bookworm.gpg"
REPO_URL="http://download.opensuse.org/repositories/home:/clayrisser:/bookworm/Debian_12/"
KEY_URL="https://download.opensuse.org/repositories/home:clayrisser:bookworm/Debian_12/Release.key"

echo "Ajout du dépôt ghostty à APT"
echo "deb $REPO_URL /" | sudo tee $REPO_LIST

echo "Ajout de la clé de signature"
curl -fsSL $KEY_URL | gpg --dearmor | sudo tee $KEYRING > /dev/null

echo "Mise à jour des dépôts"
sudo apt update

echo "Installation de ghostty"
sudo apt remove ncurses-term
sudo apt install -y ghostty

echo "Installation terminée. Vérifiez avec : ghostty --version"

