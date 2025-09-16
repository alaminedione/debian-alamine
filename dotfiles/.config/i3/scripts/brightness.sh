#!/bin/bash

# You can call this script like this:
# $./brightness.sh up
# $./brightness.sh down

# Icon for notifications
icon="display-brightness-symbolic"

get_brightness() {
    echo $(brightnessctl -m | cut -d, -f4)
}

send_notification() {
    brightness=$(get_brightness)
    # Make the bar with the special character ─ (it's not dash -)
    # https://en.wikipedia.org/wiki/Box-drawing_character
    bar=$(seq -s "─" 0 $(($brightness / 5)) | sed 's/[0-9]//g')
    # Send the notification
    dunstify -i "$icon" -r 5555 -u normal " $bar $brightness"
}

case $1 in
up)
    # Up the brightness by 5%
    brightnessctl set 5%+
    send_notification
    ;;
down)
    # Down the brightness by 5%
    brightnessctl set 5%-
    send_notification
    ;;
esac
