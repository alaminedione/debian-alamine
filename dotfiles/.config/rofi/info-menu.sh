#!/usr/bin/env bash

# ===================================================================
# Script d'informations système amélioré pour Rofi
# ===================================================================

# -------------------------------------------------------------------
# Configuration des icônes
# (Nécessite une police "Nerd Font" dans votre configuration Rofi)
# -------------------------------------------------------------------
ICON_DATE=""
ICON_UPTIME=""
ICON_CPU=""
ICON_RAM="🧠"
ICON_DISK=""
ICON_BATTERY="🔋"
ICON_BATTERY_CHARGING=""
ICON_WIFI=""
ICON_BT=""

# -------------------------------------------------------------------
# Fonctions pour récupérer chaque information
# -------------------------------------------------------------------

# -- Date et heure --
get_datetime() {
    date "+%A %d %B %Y | %H:%M"
}

# -- Uptime --
get_uptime() {
    # Formate la sortie de `uptime` pour être plus concise
    uptime -p | sed -e 's/up //;s/ hours, /h /;s/ minutes/m/'
}


# -- Utilisation CPU --
get_cpu() {
    # Calcule l'utilisation en soustrayant le temps d'inactivité (idle) de 100%
    top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}' | cut -d"." -f1
}

# -- Utilisation RAM --
get_ram() {
    free -h | grep Mem | awk '{print $3 "/" $2}'
}

# -- Utilisation du disque racine --
get_disk() {
    df -h / | awk 'NR==2 {print $3 "/" $2 " (" $5 ")"}'
}

# -- État de la batterie --
get_battery() {
    local battery_path=$(find /sys/class/power_supply/ -name 'BAT*' | head -n 1)
    if [ -n "$battery_path" ]; then
        local level=$(cat "$battery_path/capacity")
        local status=$(cat "$battery_path/status")

        if [ "$status" = "Charging" ]; then
            echo "$ICON_BATTERY_CHARGING $level% (En charge)"
        else
            # Traduction simple du statut
            case "$status" in
                "Discharging") status_fr="Décharge";;
                "Full") status_fr="Pleine";;
                "Not charging") status_fr="Pas en charge";;
                *) status_fr=$status;;
            esac
            echo "$ICON_BATTERY $level% ($status_fr)"
        fi
    else
        echo "$ICON_BATTERY N/A (Secteur)"
    fi
}

# -- État du WiFi --
get_wifi() {
    if [ "$(nmcli r wifi)" = "enabled" ]; then
        local ssid=$(nmcli -t -f NAME,DEVICE connection show --active | grep -E 'wlan|wifi' | cut -d':' -f1 | head -n 1)
        if [ -n "$ssid" ]; then
            echo "Connecté à $ssid"
        else
            echo "Activé (non connecté)"
        fi
    else
        echo "Désactivé"
    fi
}

# -- État du Bluetooth --
get_bluetooth() {
    if bluetoothctl show | grep -q "Powered: yes"; then
        local device=$(bluetoothctl devices Connected | cut -d' ' -f3- | head -n 1)
        if [ -n "$device" ]; then
            echo "Connecté à $device"
        else
            echo "Activé"
        fi
    else
        echo "Désactivé"
    fi
}

# -------------------------------------------------------------------
# Script principal
# -------------------------------------------------------------------

# Appelle chaque fonction pour récupérer les données
datetime_val=$(get_datetime)
uptime_val=$(get_uptime)
cpu_val=$(get_cpu)
ram_val=$(get_ram)
disk_val=$(get_disk)
battery_val=$(get_battery)
wifi_val=$(get_wifi)
bt_val=$(get_bluetooth)

# Formate la chaîne de caractères finale pour Rofi
INFO="$ICON_DATE  $datetime_val
$ICON_UPTIME  Uptime: $uptime_val
$ICON_CPU  CPU: $cpu_val%
$ICON_RAM  RAM: $ram_val
$ICON_DISK  Disque: $disk_val
$battery_val
$ICON_WIFI  WiFi: $wifi_val
$ICON_BT  Bluetooth: $bt_val"

# Affiche le menu dans Rofi
echo -e "$INFO" | rofi -dmenu -i -p "Informations Système" -theme-str 'window {lines: 9;}'
