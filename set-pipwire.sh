#!/bin/bash

echo "Mise à jour des dépôts"
sudo apt update

echo "Installation de PipeWire et dépendances"
sudo apt install -y pipewire-audio wireplumber pipewire-pulse pipewire-alsa libspa-0.2-bluetooth

echo "Activation du gestionnaire de session WirePlumber"
systemctl --user enable --now wireplumber.service

echo "Installation terminée. Il est recommandé de redémarrer le système."
echo "Vous pouvez redémarrer maintenant avec : sudo reboot"

