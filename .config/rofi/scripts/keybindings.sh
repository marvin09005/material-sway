#!/bin/bash

# Directorio de configuración de Sway
SWAY_DIR="$HOME/.config/sway"

# Archivos a procesar
FILES=(
    "$SWAY_DIR/keybindings"
    "$SWAY_DIR/media-keys"
    "$SWAY_DIR/workspaces"
)

# Parsear los archivos
parse_bindings() {
    for f in "${FILES[@]}"; do
        if [ -f "$f" ]; then
            awk '
            /^# ───/ { 
                # Encabezados principales
                print "\n--- " $0 " ---" 
            }
            /^# [^─]/ { 
                # Comentarios descriptivos
                print "\n" $0 
            }
            /^bindsym/ { 
                # Detectar si hay flags (empiezan con --)
                if ($2 ~ /^--/) {
                    keys = $2 " " $3
                    cmd = $0
                    sub(/^bindsym[ \t]+--[^ \t]+[ \t]+[^ \t]+[ \t]+/, "", cmd)
                } else {
                    keys = $2
                    cmd = $0
                    sub(/^bindsym[ \t]+[^ \t]+[ \t]+/, "", cmd)
                }
                # Limpiar el prefijo "exec " si existe
                sub(/^exec /, "", cmd)
                # Formatear salida
                printf "%-25s  ➜  %s\n", keys, cmd
            }
            ' "$f"
        fi
    done
}

# Ejecutar y pasar a Rofi
parse_bindings | sed 's/\$mod/Super/g' | rofi -dmenu -i -p "Atajos" \
    -config "$HOME/.config/rofi/config.rasi" \
    -theme-str 'window {width: 1000px;} listview {lines: 15;} element-text {font: "JetBrainsMono Nerd Font 12";} element-icon {enabled: false;}'
