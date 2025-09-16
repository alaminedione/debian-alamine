#!/bin/bash

# Script pour activer le "tap-to-click" (taper pour cliquer) sur touchpad avec libinput

# Vérifie si le paquet est déjà installé
echo "🔍 Vérification de xserver-xorg-input-libinput..."
if dpkg -l | grep -q xserver-xorg-input-libinput; then
    echo "✅ Le paquet est déjà installé."
else
    echo "📦 Installation du paquet requis..."
    sudo apt update && sudo apt install -y xserver-xorg-input-libinput
fi

# Création du dossier de config si nécessaire
CONFIG_DIR="/etc/X11/xorg.conf.d"
CONFIG_FILE="$CONFIG_DIR/40-libinput.conf"

echo "🛠️ Création ou mise à jour de la configuration dans : $CONFIG_FILE"

sudo mkdir -p "$CONFIG_DIR"
sudo tee "$CONFIG_FILE" > /dev/null <<EOF
Section "InputClass"
    Identifier "libinput touchpad catchall"
    MatchIsTouchpad "on"
    MatchDevicePath "/dev/input/event*"
    Driver "libinput"
    Option "Tapping" "on"
EndSection
EOF

echo "✅ Configuration terminée."

echo "🔁 Veuillez redémarrer votre ordinateur ou vous déconnecter/reconnecter pour appliquer les changements."

