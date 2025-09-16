#!/bin/bash

# Script pour activer une réduction de lumière bleue (Blue Eye Fix) sur Debian LXDE avec redshift

echo "📦 Installation de redshift..."
sudo apt update && sudo apt install -y redshift redshift-gtk

echo "📁 Création du dossier de config redshift..."
mkdir -p ~/.config

echo "📝 Écriture de la configuration redshift..."
cat > ~/.config/redshift.conf <<EOF
[redshift]
temp-day=5000
temp-night=3500
transition=1
gamma=0.8
adjustment-method=randr

[manual]
lat=14.5
lon=-16.5
EOF

echo "⚙️ Ajout de redshift-gtk au démarrage LXDE..."
mkdir -p ~/.config/lxsession/LXDE
AUTOSTART=~/.config/lxsession/LXDE/autostart

# Ajoute redshift-gtk s’il n’est pas déjà là
if ! grep -q "redshift-gtk" "$AUTOSTART" 2>/dev/null; then
    echo "@redshift-gtk" >> "$AUTOSTART"
fi

echo "🚀 Lancement immédiat de redshift-gtk..."
pkill redshift-gtk 2>/dev/null
nohup redshift-gtk >/dev/null 2>&1 &

echo "✅ Configuration terminée. Redshift est activé avec filtre lumière bleue."

