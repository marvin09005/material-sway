#!/usr/bin/env bash

# Tema de rofi
THEME="$HOME/.config/rofi/themes/pill-menu.rasi"

# Función para obtener todos los dispositivos conocidos y su estado
get_devices() {
    # Obtenemos todos los dispositivos (emparejados y descubiertos)
    bluetoothctl devices | while read -r _ mac name; do
        # Obtener info detallada
        info=$(bluetoothctl info "$mac")
        
        # Limitar longitud del nombre para mejor alineación
        clean_name=$(echo "$name" | cut -c1-25)
        
        if echo "$info" | grep -q "Connected: yes"; then
            printf "󰂱  %-25s  (Conectado)|%s\n" "$clean_name" "$mac"
        elif echo "$info" | grep -q "Paired: yes"; then
            printf "󰂲  %-25s  (Emparejado)|%s\n" "$clean_name" "$mac"
        else
            printf "󰂰  %-25s  (Disponible)|%s\n" "$clean_name" "$mac"
        fi
    done
}

# Estado del controlador
if bluetoothctl show | grep -q "Powered: yes"; then
    POWER_TEXT="Desactivar Bluetooth"
    POWER_ICON="󰂲"
    POWER_STATE="(Encendido)"
    POWER_ACTION="power_off"
    # Iniciamos un escaneo rápido en segundo plano
    bluetoothctl --timeout 2 scan on > /dev/null 2>&1 &
else
    POWER_TEXT="Activar Bluetooth"
    POWER_ICON=""
    POWER_STATE="(Apagado)"
    POWER_ACTION="power_on"
fi

# Construir opciones de poder y terminal
OPT_POWER=$(printf "%s  %-25s  %s|%s" "$POWER_ICON" "$POWER_TEXT" "$POWER_STATE" "$POWER_ACTION")
OPT_TERM=$(printf "󰂰  %-25s  (Consola)|terminal" "Abrir en Terminal")

# Obtener dispositivos
DEVICES=$(get_devices)

# Construir menú final
MENU_OPTIONS="$OPT_POWER\n$DEVICES\n$OPT_TERM"

# Ejecutar rofi
CHOICE=$(echo -e "$MENU_OPTIONS" | cut -d'|' -f1 | rofi -dmenu -i -p "Bluetooth" -theme "$THEME")

if [ -z "$CHOICE" ]; then
    exit 0
fi

# Recuperar el MAC o la acción asociada a la elección
# Usamos grep para encontrar la línea que comienza exactamente con la elección del usuario
MAC_OR_ACTION=$(echo -e "$MENU_OPTIONS" | grep "^$CHOICE" | head -n 1 | cut -d'|' -f2)

case "$MAC_OR_ACTION" in
    "power_on")
        bluetoothctl power on
        ;;
    "power_off")
        bluetoothctl power off
        ;;
    "terminal")
        kitty -e bluetoothctl
        ;;
    *)
        # Es una dirección MAC
        MAC="$MAC_OR_ACTION"
        
        # Obtener info para saber qué hacer
        info=$(bluetoothctl info "$MAC")
        
        if echo "$info" | grep -q "Connected: yes"; then
            notify-send "Bluetooth" "Desconectando..."
            bluetoothctl disconnect "$MAC"
        else
            notify-send "Bluetooth" "Conectando..."
            if ! echo "$info" | grep -q "Paired: yes"; then
                bluetoothctl pair "$MAC"
                bluetoothctl trust "$MAC"
            fi
            bluetoothctl connect "$MAC"
        fi
        ;;
esac
