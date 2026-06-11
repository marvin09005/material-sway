#  ███████ ███████ ██   ██ ██████   ██████
#  ╚══███  ██      ██   ██ ██   ██ ██
#    ███   ███████ ███████ ██████  ██
#   ███         ██ ██   ██ ██   ██ ██
#  ███████ ███████ ██   ██ ██   ██  ██████
#
# Configuración de Zsh Optimizada y Limpia

# --- 1. Entorno y Rutas ---
export PATH="$HOME/.local/bin:$PATH"
export SUDO_PROMPT="Clave para %u PLS: "
export HISTORY_IGNORE="(ls|cd|pwd|exit|sudo reboot|history|cd -|cd ..)"

# --- 2. Configuración de Historial ---
HISTFILE=~/.config/zsh/zhistory
HISTSIZE=10000
SAVEHIST=10000
setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_SPACE
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_SAVE_NO_DUPS
setopt HIST_FIND_NO_DUPS

# --- 3. Opciones de Shell ---
setopt AUTOCD              # Cambiar de directorio escribiendo el nombre
setopt PROMPT_SUBST        # Habilitar sustitución en el prompt
setopt MENU_COMPLETE       # Resaltar primer elemento del menú
setopt LIST_PACKED         # Menú de autocompletado compacto
setopt AUTO_LIST           # Listar opciones en autocompletado ambiguo
setopt COMPLETE_IN_WORD    # Autocompletar desde ambos extremos

# --- 4. Sistema de Autocompletado ---
autoload -Uz compinit
zstyle ':completion:*' menu select
zstyle ':completion:*:descriptions' format '[%d]'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' '+r:|[._-]=* r:|=*' '+l:|=*'

# compinit optimizado (se ejecuta una vez al día)
local zcompdump="$HOME/.config/zsh/zcompdump"
if [[ -n "$zcompdump"(#qN.mh+24) ]]; then
    compinit -i -d "$zcompdump"
else
    compinit -C -d "$zcompdump"
fi
[[ ! -f "${zcompdump}.zwc" || "$zcompdump" -nt "${zcompdump}.zwc" ]] && zcompile -U "$zcompdump"

# --- 5. Configuración de Plugins ---
# Cargar Plugins
source /usr/share/zsh/plugins/fzf-tab-git/fzf-tab.zsh 2>/dev/null
source /usr/share/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh 2>/dev/null
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh 2>/dev/null
source /usr/share/zsh/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh 2>/dev/null

# Atajos de Teclado
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down
bindkey '^[[3~' delete-char
bindkey "^[[H" beginning-of-line
bindkey "^[[F" end-of-line

# --- 6. Prompt ---
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:*' formats ' %B%F{magenta} %b%f'

# Icono basado en el directorio
get_dir_icon() {
  [[ "$PWD" == "$HOME" ]] && echo "%F{cyan}%f" || echo "%F{cyan}%f"
}

PROMPT='%B%F{blue}%f  %n $(get_dir_icon)  %F{red}%~%f${vcs_info_msg_0_} %(?.%F{green}.%F{red})%f '

# --- 7. Alias ---
alias mirrors="sudo reflector --latest 5 --sort rate --save /etc/pacman.d/mirrorlist"
alias cat="bat"
alias ls='eza --icons=always --color=always'
alias ll='ls -la'

# --- 8. Título de Terminal ---
case "$TERM" in
    kitty*)
        precmd() { print -Pn "\e]2;%n@%m: %~\a"; vcs_info }
        ;;
esac

# --- 9. Configuración Local (Privada / No compartida en GitHub) ---
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
