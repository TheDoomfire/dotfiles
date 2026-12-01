#!/bin/bash

if [ -f "$HOME/.bashrc" ]; then
    source "$HOME/.bashrc"
fi

source "$HOME/.local/bin/apps/run_appimage.sh"

FAUGUS_TO_ESDE_FILE_DIR="$SCRIPTS_DIR/faugus-to-esde.sh"
bash "$FAUGUS_TO_ESDE_FILE_DIR"

# Set volume to the TV
pactl set-default-sink alsa_output.pci-0000_01_00.1.hdmi-stereo

run_appimages_with_pattern "ES-DE"

# Homelab up
hl up

exit 0
