#!/usr/bin/env bash

# Directorio de capturas
DIR="$HOME/Imágenes/Screenshots"
mkdir -p "$DIR"

# Nombre del archivo
FILE="$DIR/screenshot_$(date +%Y%m%d_%H%M%S).png"

# Opciones (Iconos de Nerd Fonts)
fullscreen="󰹑"
selection="󰆟"
window="󰖲"

# Variable para pasar a rofi
options="$fullscreen\n$selection\n$window"

# Función para notificar, copiar al portapapeles y reproducir sonido
notify_and_copy() {
    if [ -f "$1" ]; then
        wl-copy < "$1"
        notify-send "Captura de pantalla" "Guardada en $1 y copiada al portapapeles" -i camera-photo
        [ -f "$HOME/.local/share/sounds/custom/screenshot.flac" ] && pw-play "$HOME/.local/share/sounds/custom/screenshot.flac"
    fi
}

# Si se pasa el argumento para captura directa, ejecutarlo inmediatamente
if [ "$1" = "fullscreen" ]; then
    grim "$FILE"
    notify_and_copy "$FILE"
    exit 0
elif [ "$1" = "selection" ]; then
    grim -g "$(slurp)" "$FILE"
    notify_and_copy "$FILE"
    exit 0
fi

# Ejecutar rofi si no hay argumentos
chosen="$(echo -e "$options" | rofi -dmenu -p "screenshot" -theme ~/.config/rofi/themes/screenshot.rasi)"

case "$chosen" in
    "$fullscreen")
        sleep 0.5 # Pequeña pausa para que desaparezca el menú
        grim "$FILE"
        notify_and_copy "$FILE"
        ;;
    "$selection")
        grim -g "$(slurp)" "$FILE"
        notify_and_copy "$FILE"
        ;;
    "$window")
        sleep 0.5
        # Obtenemos la geometría de la ventana enfocada usando python3
        GEOM=$(swaymsg -t get_tree | python3 -c '
import sys, json
def find_focused(nodes):
    for n in nodes:
        if n.get("focused") and n.get("type") != "output": return n.get("rect")
        res = find_focused(n.get("nodes", []) + n.get("floating_nodes", []))
        if res: return res
    return None
data = json.load(sys.stdin)
r = find_focused([data])
if r: print("%d,%d %dx%d" % (r["x"], r["y"], r["width"], r["height"]))
')
        if [ ! -z "$GEOM" ]; then
            grim -g "$GEOM" "$FILE"
            notify_and_copy "$FILE"
        else
            notify-send "Error" "No se pudo detectar la ventana enfocada"
        fi
        ;;
esac
