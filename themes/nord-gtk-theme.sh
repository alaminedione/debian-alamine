git clone https://github.com/EliverLara/Nordic.git
mkdir -p ~/.themes
cp -r Nordic ~/.themes/
sudo cp -r Nordic /usr/share/themes/

gsettings set org.gnome.desktop.interface gtk-theme "Nordic"
gsettings set org.gnome.desktop.wm.preferences theme "Nordic"

