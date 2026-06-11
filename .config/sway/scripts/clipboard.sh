#!/usr/bin/env bash

# Tema de Rofi
THEME="$HOME/.config/rofi/themes/clipboard.rasi"

case "$1" in
    d) # Modo eliminación individual
        cliphist list | rofi -dmenu -p "Borrar Portapapeles" -theme "$THEME" | cliphist delete
        ;;
    w) # Modo limpieza completa
        cliphist wipe
        ;;
    *) # Selector estándar
        cliphist list | rofi -dmenu -p "Portapapeles" -theme "$THEME" | cliphist decode | wl-copy
        ;;
esac
