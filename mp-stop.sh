#!/bin/bash
# source "$HOME/.config/mp-stop/wallpapers.config"
wallpaper=$(cat "$HOME/.config/mp-stop/wallpapers.config" | grep "wallpaper='*'" | awk -F "'" '{print $2}')
mpvpaper -f -o "loop --input-ipc-server=/tmp/mpvsocket" '*' "$wallpaper"
last_state="tmp"
while true; do
    state=$(hyprctl activewindow | grep "fullscreen:" | awk '{print $2}')
    [ -z "$state" ] && state="0"
    if [ "$state" != "$last_state" ]; then
        playback=$(printf '%s\n' '{ "command": ["get_property", "pause"] }' | socat - /tmp/mpvsocket | awk -F '[,:]' '{print $2}')
        if [ "$playback" = "false" ]; then
        case "$state" in
        "0") ;;
        "1") echo "set pause yes" | socat - /tmp/mpvsocket ;;
        "2") echo "set pause yes" | socat - /tmp/mpvsocket ;;
        esac
        fi
        if [ "$playback" = "true" ]; then
        case "$state" in
        "0") echo "set pause no" | socat - /tmp/mpvsocket ;;
        "1") ;;
        "2") ;;
        esac
        fi
        last_state="$state"
    fi
    sleep 0.5
done