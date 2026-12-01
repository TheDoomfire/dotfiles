#!/usr/bin/env bash

console_mode=true

if [ -f "$HOME/.bashrc" ]; then
    source "$HOME/.bashrc"
fi

# Imports
source "$HOME/.local/bin/apps/run_appimage.sh"

THIS_SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"


FAUGUS_TO_ESDE_FILE_DIR="$SCRIPTS_DIR/faugus-to-esde.sh"
bash "$FAUGUS_TO_ESDE_FILE_DIR"


if [ "$console_mode" != "true" ]; then
    echo "Controller mode is disabled. Exiting."
    exit 0
fi


current_date=$(date +%m%d)
# November 20 is 1120, December 31 is 1231
if [ "$current_date" -ge 1120 ] && [ "$current_date" -le 1231 ]; then
    if read -r start_date end_date < <("$THIS_SCRIPT_DIR/musikhjalpen_dates.sh"); then
        # Remove hyphens to compare dates easily as integers (YYYYMMDD)
        today=$(date +%Y%m%d)
        start_num=${start_date//-/}
        end_num=${end_date//-/}

        if [ "$today" -ge "$start_num" ] && [ "$today" -le "$end_num" ]; then
            bash "$THIS_SCRIPT_DIR/play_musikhjalpen_picture_in_picture.sh"
            echo "Today is musikhjalpen."
        fi

    fi
fi


# Set volume to the TV
pactl set-default-sink alsa_output.pci-0000_01_00.1.hdmi-stereo

run_appimages_with_pattern "ES-DE"

# Homelab up
hl up

exit 0
