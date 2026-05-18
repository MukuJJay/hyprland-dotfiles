#!/usr/bin/env sh

if command -v rofi >/dev/null 2>&1; then
    exec rofi -show drun -show-icons
fi

if command -v wofi >/dev/null 2>&1; then
    exec wofi --show drun
fi

if command -v notify-send >/dev/null 2>&1; then
    notify-send "Waybar" "Install rofi or wofi for the app launcher"
fi
