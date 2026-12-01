#!/bin/bash

run_appimages_with_pattern() {
    local search_term="$1"
    local app_to_run

    app_to_run=$(compgen -G "$APPIMAGES_DIR/${search_term}*.AppImage" | head -n 1)

    if [ -n "$app_to_run" ] && [ -f "$app_to_run" ]; then
        echo "Launching: $app_to_run"
        "$app_to_run" &
    else
        echo "Error: No matching AppImage found for: $search_term"
    fi
}
