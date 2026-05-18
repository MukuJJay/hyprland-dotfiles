#!/usr/bin/env sh

notify_missing() {
    if command -v notify-send >/dev/null 2>&1; then
        notify-send "Clipboard history" "$1"
    fi
}

pick_menu() {
    if command -v rofi >/dev/null 2>&1; then
        rofi -dmenu -i -p "$1" -theme-str 'window {width: 52%;}'
        return
    fi

    if command -v wofi >/dev/null 2>&1; then
        wofi --dmenu --prompt "$1"
        return
    fi

    return 1
}

if ! command -v cliphist >/dev/null 2>&1; then
    notify_missing "Install cliphist to enable clipboard history"
    exit 1
fi

if ! command -v wl-copy >/dev/null 2>&1; then
    notify_missing "Install wl-clipboard to copy selected items"
    exit 1
fi

if [ "$1" = "clear" ]; then
    answer="$(printf 'Cancel\nClear clipboard history\n' | pick_menu "Clipboard")"
    [ "$answer" = "Clear clipboard history" ] || exit 0
    cliphist wipe
    notify_missing "History cleared"
    exit 0
fi

selection="$(cliphist list | pick_menu "Clipboard")"
[ -n "$selection" ] || exit 0

printf '%s' "$selection" | cliphist decode | wl-copy
