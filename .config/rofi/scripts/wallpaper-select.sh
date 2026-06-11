#!/usr/bin/env bash

WALLPAPER_DIR="$HOME/Imágenes/wallpapers"
CACHE_DIR="$HOME/.cache/rofi-wallpapers"
THEME="$HOME/.config/rofi/themes/wallpaper.rasi"

mkdir -p "$CACHE_DIR"

# Función para generar miniaturas cuadradas (1:1 center crop)
generate_thumbnails() {
    for img in "$WALLPAPER_DIR"/*.{jpg,jpeg,png,webp}; do
        [ -e "$img" ] || continue
        filename=$(basename "$img")
        thumb="$CACHE_DIR/$filename.png"
        
        # Generar miniatura solo si no existe o si el original es más reciente
        if [ ! -f "$thumb" ] || [ "$img" -nt "$thumb" ]; then
            magick "$img" -gravity center -extent 1:1 -resize 300x300^ -gravity center -extent 300x300 "$thumb"
        fi
        
        echo -en "$filename\0icon\x1f$thumb\n"
    done
}

# Buscar el índice del wallpaper actual
current_wallpaper_file="$HOME/.config/matugen/wallpapers/current_wallpaper"
current_idx=0
i=0
for img in "$WALLPAPER_DIR"/*.{jpg,jpeg,png,webp}; do
    [ -e "$img" ] || continue
    if cmp -s "$img" "$current_wallpaper_file"; then
        current_idx=$i
        break
    fi
    ((i++))
done

# Ejecutar rofi
choice=$(generate_thumbnails | rofi -dmenu -selected-row "$current_idx" -theme "$THEME" -p "Seleccionar Wallpaper")

if [ -n "$choice" ]; then
    FULL_PATH="$WALLPAPER_DIR/$choice"
    
    # 0. Guardar copia fija para hyprlock/apps
    mkdir -p "$HOME/.config/matugen/wallpapers"
    cp "$FULL_PATH" "$HOME/.config/matugen/wallpapers/current_wallpaper"

    # 1. Aplicar con awww usando el subcomando correcto 'img' y la animación 'outer'
    if command -v awww &> /dev/null; then
        awww img "$FULL_PATH" --transition-type outer --transition-duration 1
    elif command -v swww &> /dev/null; then
        swww img "$FULL_PATH"
    fi
    
    # 2. Generar paleta con matugen (Fidelidad total al wallpaper)
    matugen image "$FULL_PATH" --source-color-index 0 -t scheme-content --contrast 0.0
    
    # 3. Recargar Mango
    mmsg -d reload_config &> /dev/null || true
    
    # 4. Actualizar Firefox con pywalfox
    if command -v pywalfox &> /dev/null; then
        pywalfox update
    fi

    notify-send "Wallpaper" "Ambiente actualizado: $choice" -i "$FULL_PATH"
fi
