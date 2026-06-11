#!/usr/bin/env bash

# Opciones
shutdown=""
reboot="󰜉"
lock=""
suspend="󰤄"
logout="󰍃"

# Variable para pasar a rofi
options="$shutdown\n$reboot\n$lock\n$suspend\n$logout"

# Ejecutar rofi
chosen="$(echo -e "$options" | rofi -dmenu -theme ~/.config/rofi/themes/powermenu.rasi)"

# Acciones
case "$chosen" in
    "$shutdown")
        systemctl poweroff
        ;;
    "$reboot")
        systemctl reboot
        ;;
    "$lock")
        hyprlock
        ;;
    "$suspend")
        systemctl suspend
        ;;
    "$logout")
        loginctl terminate-user $USER
        ;;
esac
