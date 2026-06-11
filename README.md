# dotfiles

Una configuración minimalista, rápida y consistente para el entorno de escritorio bajo el compositor Wayland.

---

## Componentes del Sistema

El ecosistema se compone de herramientas ligeras y modernas, sincronizadas bajo la misma paleta de colores:

| Componente | Herramienta | Propósito / Rol |
| :--- | :--- | :--- |
| **Sistema Operativo** | Arch Linux | Distribución Linux de liberación continua (rolling release) |
| **Gestor de Ventanas** | Sway | Compositor Wayland modular basado en i3 |
| **Bloqueo e Inactividad** | Hyprlock y Hypridle | Gestión de pantalla de bloqueo y suspensión de energía |
| **Terminal** | Kitty | Emulador de terminal acelerado por GPU |
| **Shell** | Zsh | Intérprete de comandos con autocompletado avanzado |
| **Barra de Estado** | Waybar | Barra de información superior altamente configurable |
| **Menús y Lanzador** | Rofi (Wayland) | Lanzador de aplicaciones, selector de Wi-Fi, bluetooth y fondos |
| **Notificaciones** | SwayNC | Centro de notificaciones nativo de Wayland |
| **Control OSD** | SwayOSD | Indicadores visuales de volumen y brillo en pantalla |
| **Editor de Código** | Zed | Editor de texto moderno, ligero y veloz |
| **Tematización** | Matugen | Generador dinámico de paletas de colores basadas en material design |
| **Utilidades** | bat, fastfetch, eza, cliphist | Complementos para visualización y portapapeles |

---

## Características Principales

* **Tematización Dinámica Automática**: Matugen extrae los colores predominantes del fondo de pantalla seleccionado y regenera al instante las configuraciones visuales de Waybar, Kitty, Rofi, SwayNC, SwayOSD, Hyprlock y Zed sin necesidad de reiniciar el entorno.
* **Entorno de Red e Interconectividad**: Scripts interactivos integrados con Rofi para gestionar conexiones inalámbricas (Wi-Fi) y dispositivos Bluetooth directamente desde el teclado.
* **Control de Energía y Sesión**: Menú de apagado, reinicio y suspensión controlado mediante atajos y visualizado con Rofi.
* **Notificaciones de Audio de Sistema**: Alertas sonoras sutiles al iniciar el entorno y al conectar o desconectar dispositivos USB en caliente.
* **Portapapeles Inteligente**: Historial de copiado persistente accesible a través de una interfaz de búsqueda rápida.

---

## Atajos de Teclado Principales

El sistema está configurado con atajos prácticos e intuitivos (utilizando la tecla `Super` como modificador principal `$mod`).

> [!IMPORTANT]
> **Consultor de Atajos**: Presiona **`Super + F1`** en cualquier momento para desplegar un buscador interactivo de Rofi que te mostrará todos los atajos de teclado disponibles en el sistema en tiempo real.

| Atajo | Acción / Programa |
| :--- | :--- |
| **`Super + F1`** | **Consultor de Atajos** (Buscador interactivo en pantalla) |
| **`Super + Return`** | Abrir la terminal (**Kitty**) |
| **`Super + Espacio`** | Lanzador de aplicaciones (**Rofi**) |
| **`Super + Q`** | Cerrar la ventana activa |
| **`Super + L`** | Bloquear la pantalla (**Hyprlock**) |
| **`Super + X`** | Menú de apagado y sesión (**Rofi Powermenu**) |
| **`Super + V`** | Historial del portapapeles (**Rofi Clipboard**) |
| **`Super + W`** | Selector dinámico de fondos de pantalla (**Rofi Wallpaper**) |
| **`Super + N`** | Abrir el gestor de archivos (**Thunar**) |
| **`Super + B`** | Abrir el navegador web (**Firefox**) |
| **`Super + Tab`** | Alternar entre el espacio de trabajo actual y el anterior (*back and forth*) |
| **`Super + F`** | Activar/desactivar pantalla completa |
| **`Super + Shift + F`** | Activar/desactivar ventana flotante |
| **`Super + S`** | Entrar al modo de redimensionamiento de ventana (flechas para ajustar, `Esc` para salir) |
| **`Print`** | Captura de pantalla completa |
| **`Shift + Print`** | Menú de captura de pantalla interactivo |

---

## Galería de Muestras

A continuación se presentan capturas y animaciones de los distintos componentes del entorno en funcionamiento:

### Escritorio y Barra de Estado
Demostración del espacio de trabajo limpio, mostrando el fondo de pantalla y los widgets superiores de Waybar:
<img src="./preview/desktop.gif" width="800" alt="Escritorio">

### Selector de Fondos de Pantalla
Interfaz del selector de fondos de pantalla ejecutándose a través de Rofi:
<img src="./preview/wallpaper_selector.png" width="800" alt="Selector de Fondos">

### Lanzador y Menús Interactivos
Vista de los menús dinámicos y atajos de Rofi en acción:
<img src="./preview/rofi.gif" width="800" alt="Menús de Rofi">

### Gestión de Ventanas y Aplicaciones
Visualización de las ventanas organizadas en mosaico (tiling) dinámico:
<img src="./preview/apps.gif" width="800" alt="Aplicaciones">

### Pantalla de Bloqueo
Estilo visual y campo de entrada de contraseña en la pantalla de bloqueo de Hyprlock:
<img src="./preview/hyprlock.gif" width="800" alt="Pantalla de Bloqueo">

---

## Estructura del Repositorio

La distribución de archivos dentro del repositorio sigue el estándar de directorios de configuración de usuario de Linux:

```text
dotfiles/
├── .config/
│   ├── bat/          # Configuración del visor de archivos bat
│   ├── fastfetch/    # Configuración de la información del sistema
│   ├── hypr/         # Reglas de bloqueo e inactividad (hyprlock y hypridle)
│   ├── kitty/        # Estilo y atajos de la terminal
│   ├── matugen/      # Plantillas de colores dinámicos
│   ├── rofi/         # Menús, temas y scripts del sistema
│   ├── sway/         # Reglas, atajos y variables del gestor de ventanas
│   ├── swaync/       # Estilo del centro de notificaciones
│   ├── swayosd/      # Hojas de estilo del indicador de volumen/brillo
│   ├── waybar/       # Estructura y estilo de la barra superior
│   └── zed/          # Configuración y temas del editor
├── .gitignore        # Archivos locales y temporales excluidos
└── .zshrc            # Configuración principal de la shell Zsh
```

---

## Instrucciones de Instalación

### 1. Clonar el repositorio

Ejecuta el comando para descargar tus archivos de configuración localmente:

```bash
git clone https://github.com/marvin09005/material-sway.git
cd material-sway
```

### 2. Instalar dependencias necesarias

Asegúrate de contar con los repositorios `extra` activos para instalar el software base y las fuentes tipográficas requeridas:

```bash
# Instalación del entorno, tipografías y herramientas del sistema
sudo pacman -S sway hyprlock hypridle kitty zsh rofi-wayland waybar swaync swayosd bat fastfetch eza cliphist pipewire-utils wl-clipboard otf-font-awesome ttf-jetbrains-mono-nerd ttf-victor-mono-nerd ttf-ibmplex-mono-nerd

# Instalación de herramientas complementarias desde AUR (usando paru o yay)
paru -S matugen zsh-autosuggestions zsh-syntax-highlighting zsh-history-substring-search zsh-fzf-tab-git
```

### 3. Aplicar las configuraciones

Utiliza GNU Stow para enlazar los archivos del repositorio directamente en tu carpeta de usuario sin copiar los directorios de forma manual:

```bash
stow -t ~ .
```

---

## Notas de Configuración

> [!NOTE]
> Estas configuraciones están adaptadas a un flujo de trabajo personal y específico de hardware. Dependiendo de tu tarjeta de video (Intel, AMD o NVIDIA) o la resolución de tus monitores, podrías necesitar ajustar las líneas referentes a salidas de video (outputs) en la configuración de Sway.

---

## Licencia y Uso

Cualquier persona es libre de copiar, modificar y reutilizar cualquiera de los scripts y estilos aquí compartidos para adaptarlos a su propio entorno de trabajo.
