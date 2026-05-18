#!/usr/bin/env sh

if ! command -v cliphist >/dev/null 2>&1; then
    printf '{"text":"󰅌","tooltip":"Clipboard history is not installed\\nInstall cliphist to enable KDE-like history","class":"missing"}\n'
    exit 0
fi

count="$(cliphist list 2>/dev/null | wc -l | tr -d ' ')"

if [ -z "$count" ] || [ "$count" = "0" ]; then
    printf '{"text":"󰅌","tooltip":"Clipboard history is empty\\nLeft click: open history\\nRight click: clear history","class":"empty"}\n'
else
    printf '{"text":"󰅌 %s","tooltip":"Clipboard history: %s items\\nLeft click: open history\\nRight click: clear history","class":"ready"}\n' "$count" "$count"
fi
