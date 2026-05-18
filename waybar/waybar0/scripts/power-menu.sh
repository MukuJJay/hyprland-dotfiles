#!/usr/bin/env sh

pick_menu() {
    if command -v rofi >/dev/null 2>&1; then
        rofi -dmenu -i -p Power -theme-str 'window {width: 22%;}'
        return
    fi

    if command -v wofi >/dev/null 2>&1; then
        wofi --dmenu --prompt Power
        return
    fi

    return 1
}

choice="$(printf 'Lock\nLogout Hyprland\nSuspend\nReboot\nPower off\n' | pick_menu)"

case "$choice" in
    "Lock")
        if command -v hyprlock >/dev/null 2>&1; then
            hyprlock
        elif command -v swaylock >/dev/null 2>&1; then
            swaylock
        else
            loginctl lock-session
        fi
        ;;
    "Logout Hyprland")
        hyprctl dispatch exit
        ;;
    "Suspend")
        systemctl suspend
        ;;
    "Reboot")
        systemctl reboot
        ;;
    "Power off")
        systemctl poweroff
        ;;
esac
