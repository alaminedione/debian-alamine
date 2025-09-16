#!/bin/bash

# Rofi Power Menu

# Options
shutdown=" Shutdown"
reboot=" Reboot"
suspend=" Suspend"
logout=" Logout"
lock=" Lock"

# Rofi command
chosen="$(echo -e "$shutdown\n$reboot\n$suspend\n$logout\n$lock" | rofi -dmenu -i -p "Power Menu")"

case "$chosen" in
    "$shutdown")
        ans="$(echo -e "No\nYes" | rofi -dmenu -i -p "Are you sure you want to shutdown?")"
        if [ "$ans" == "Yes" ]; then
            systemctl poweroff
        fi
        ;;
    "$reboot")
        ans="$(echo -e "No\nYes" | rofi -dmenu -i -p "Are you sure you want to reboot?")"
        if [ "$ans" == "Yes" ]; then
            systemctl reboot
        fi
        ;;
    "$suspend")
        systemctl suspend
        ;;
    "$logout")
        # Replace with your specific logout command (e.g., for i3, Openbox, etc.)
        # For systemd-logind:
        loginctl terminate-session "$XDG_SESSION_ID"
        # For a more general approach, you might use:
        # pkill -KILL -u "$USER"
        ;;
    "$lock")
        i3lock-fancy
        ;;
esac
