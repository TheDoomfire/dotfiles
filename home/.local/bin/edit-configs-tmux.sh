#!/bin/bash

configs=(
    "$HOME/.bashrc"
    "$HOME/.config/shell/env.sh"
    "$HOME/.config/autostart/boot-tasks.desktop"
    "$HOME/.local/bin/boot-tasks"
    "$HOME/.config/tmux/tmux.conf"
)

# Use fzf to pick one, or default to bashrc if fzf isn't installed
if command -v fzf &> /dev/null; then
    selected=$(printf "%s\n" "${configs[@]}" | fzf --prompt="Edit Config > ")
    if [ -n "$selected" ]; then
        ${EDITOR:-nano} "$selected"
    fi
else
    nano "$HOME/.bashrc"
fi
