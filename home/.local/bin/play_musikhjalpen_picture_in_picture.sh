#!/bin/bash

URL="https://www.svtplay.se/video/KLJrEGW/musikhjalpen"

# THIS_SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# TODO: FIX THIS!!

# # TODO: Add this to a file instead. So I wont have to scrape it daily.
# read -r START_DATE_MUSIKHJALPEN END_DATE_MUSIKHJALPEN < <(./musikhjalpen_dates.sh)
#
# # Only run between the start and end date (inclusive)
# TODAY=$(date +%F)
# if [[ "$TODAY" < "$START_DATE_MUSIKHJALPEN" || "$TODAY" > "$END_DATE_MUSIKHJALPEN" ]]; then
#     exit 0
# fi

firefox --new-window "$URL" &
sleep 10

WID=$(xdotool search --onlyvisible --class firefox | tail -1)
xdotool windowactivate --sync "$WID"
sleep 1

# Quick find (links only): ' then the link text, then Enter follows the link
xdotool key apostrophe
sleep 0.5
xdotool type --delay 100 "Spela"
sleep 0.5
xdotool key Return
sleep 6          # wait for the player to load and start

# Picture-in-Picture shortcut
setxkbmap us
sleep 0.5
xdotool key ctrl+shift+bracketright
sleep 1
setxkbmap se

# Move PiP to the top right corner
PIP=$(xdotool search --name "Picture-in-Picture" | head -1)
if [ -n "$PIP" ]; then
    read SW SH < <(xdotool getdisplaygeometry)
    eval "$(xdotool getwindowgeometry --shell "$PIP")"
    xdotool windowmove "$PIP" $((SW - WIDTH - 20)) 40
fi
