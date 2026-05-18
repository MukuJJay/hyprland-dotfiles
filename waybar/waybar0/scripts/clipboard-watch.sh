#!/usr/bin/env sh

if ! command -v cliphist >/dev/null 2>&1 || ! command -v wl-paste >/dev/null 2>&1; then
    printf '{"text":""}\n'
    exit 0
fi

start_watch() {
    type="$1"
    pattern="wl-paste --type $type --watch cliphist store"

    if ! pgrep -u "$(id -u)" -f "$pattern" >/dev/null 2>&1; then
        nohup wl-paste --type "$type" --watch cliphist store >/dev/null 2>&1 &
    fi
}

start_watch text
start_watch image

printf '{"text":""}\n'
