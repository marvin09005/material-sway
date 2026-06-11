#!/usr/bin/env bash

# Tema de rofi (usamos el mismo que bluetooth para consistencia)
THEME="$HOME/.config/rofi/themes/pill-menu.rasi"

# Función para obtener redes wifi disponibles
get_wifi_list() {
    # Escanear redes (esto puede tardar un poco, se hace en segundo plano en el inicio real)
    # Formato: SSID:BARS:SECURITY:ACTIVE
    nmcli -t -f SSID,BARS,SECURITY,ACTIVE device wifi list | while read -r line; do
        IFS=":" read -r ssid bars security active <<< "$line"
        if [ -n "$ssid" ]; then
            if [ "$active" = "yes" ]; then
                printf "󰤨  %-25s  (Conectado)|%s\n" "$ssid" "active"
            else
                icon="󰤨"
                if [ -n "$security" ] && [ "$security" != "--" ]; then
                    icon="󰤪"
                fi
                printf "%s  %-25s  (Disponible)|%s\n" "$icon" "$ssid" "$ssid"
            fi
        fi
    done | sort -u -t'|' -k1,1
}

# Estado del WiFi
wifi_state=$(nmcli -t -f WIFI g)
if [ "$wifi_state" = "enabled" ]; then
    POWER_TEXT="Desactivar WiFi"
    POWER_ICON="󰤮"
    POWER_STATE="(Encendido)"
    POWER_ACTION="power_off"
else
    POWER_TEXT="Activar WiFi"
    POWER_ICON="󰤨"
    POWER_STATE="(Apagado)"
    POWER_ACTION="power_on"
fi

# Construir opciones
OPT_POWER=$(printf "%s  %-25s  %s|%s" "$POWER_ICON" "$POWER_TEXT" "$POWER_STATE" "$POWER_ACTION")
OPT_TERM=$(printf "󰂰  %-25s  (Consola)|terminal" "Abrir en Terminal")

# Obtener lista de redes (si el wifi está encendido)
if [ "$wifi_state" = "enabled" ]; then
    # Escaneo rápido
    nmcli device wifi rescan > /dev/null 2>&1 &
    WIFI_LIST=$(get_wifi_list)
    MENU_OPTIONS="$OPT_POWER\n$WIFI_LIST\n$OPT_TERM"
else
    MENU_OPTIONS="$OPT_POWER\n$OPT_TERM"
fi

# Ejecutar rofi
CHOICE=$(echo -e "$MENU_OPTIONS" | cut -d'|' -f1 | rofi -dmenu -i -p "WiFi" -theme "$THEME")

if [ -z "$CHOICE" ]; then
    exit 0
fi

# Recuperar acción o SSID
# Buscamos la coincidencia exacta
ACTION_OR_SSID=$(echo -e "$MENU_OPTIONS" | grep "^$CHOICE" | head -n 1 | cut -d'|' -f2)

case "$ACTION_OR_SSID" in
    "power_on")
        nmcli radio wifi on
        ;;
    "power_off")
        nmcli radio wifi off
        ;;
    "terminal")
        kitty -e nmtui
        ;;
    "active")
        # Ya está conectado, no hacemos nada o podríamos desconectar
        ;;
    *)
        # Es un SSID
        SSID="$ACTION_OR_SSID"
        notify-send "WiFi" "Intentando conectar a $SSID..."
        
        # Intentar conectar
        if nmcli device wifi connect "$SSID" > /dev/null 2>&1; then
            notify-send "WiFi" "Conectado exitosamente a $SSID"
        else
            # Si falla, puede que necesite contraseña
            PASSWORD=$(rofi -dmenu -p "Contraseña para $SSID" -password -theme "$THEME")
            if [ -n "$PASSWORD" ]; then
                if nmcli device wifi connect "$SSID" password "$PASSWORD" > /dev/null 2>&1; then
                    notify-send "WiFi" "Conectado exitosamente a $SSID"
                else
                    notify-send "WiFi" "Error al conectar a $SSID" -u critical
                fi
            fi
        fi
        ;;
esac
