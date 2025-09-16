#!/bin/bash

# You can call this script like this:
# $./volume.sh up
# $./volume.sh down
# $./volume.sh mute

get_volume() {
    wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk -F' ' '{print $2 * 100}' | cut -d. -f1
}

is_mute() {
    wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -q "MUTED"
}

send_notification() {
    if is_mute; then
        dunstify -i audio-volume-muted-symbolic -r 9993 -u normal "Muted"
    else
        volume=$(get_volume)
        dunstify -i audio-volume-high-symbolic -r 9993 -u normal "Volume: ${volume}%" -h int:value:"$volume"
    fi
}

case $1 in
up)
    # Raise volume and unmute
    wpctl set-mute @DEFAULT_AUDIO_SINK@ 0
    # Allow volume to go up to 150%
    wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+
    send_notification
    ;;
down)
    # Lower volume and unmute
    wpctl set-mute @DEFAULT_AUDIO_SINK@ 0
    wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-
    send_notification
    ;;
mute)
    # Toggle mute
    wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
    send_notification
    ;;
esac