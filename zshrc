# Core DotCadence shell options.
#
#  Copyright (C) 2026 Cadence (twonum.org)
#  DotCadence is distributed WITHOUT ANY WARRANTY.
#
# SPDX-License-Identifier: GPL-3.0-only

setopt HIST_IGNORE_SPACE

# whatever *fetch is being used
export CADEFETCH=fastfetch
alias cadefetch=$CADEFETCH
cadefetch
echo # small Pokémon sprites need this

alias eza="eza --icons --hyperlink --group --group-directories-first"
alias ls="eza"
alias tree="eza --tree"
alias l="ls -l"
alias cf="cadefetch"
alias gotodc="cd $DOTCADENCE"
alias stow="stow -t $HOME"
alias sl="sl -e"
alias emacs="emacs -nw"
alias view="nvim -R"
alias mpc="mpc --host $XDG_RUNTIME_DIR/mpd/socket"
alias plasma="dbus-run-session startplasma-wayland"
alias shl="start-hyprland"
alias kssh="kitten ssh"
alias pokemon="echo Pokémon"
alias POKEMON="echo POKÉMON"

# Pokémon references are mandatory in DotCadence.
alias agias="koraidon"
alias koraidon="(paplay $DOTCADENCE/resource/koraidon.wav >/dev/null 2>&1 &)"

setopt histignorealldups sharehistory

autoload -Uz compinit
compinit

autoload -Uz add-zsh-hook

WORDCHARS=${WORDCHARS//[\/_.-=]/}

zstyle ':completion:*' auto-description 'specify: %d'
zstyle ':completion:*' completer _expand _complete _correct _approximate
zstyle ':completion:*' format 'Completing %d'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' menu select=2
zstyle ':completion:*:default' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' list-colors ''
zstyle ':completion:*' list-prompt %SAt %p: Hit TAB for more, or the character to insert%s
zstyle ':completion:*' matcher-list '' 'm:{a-z}={A-Z}' 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=* l:|=*'
zstyle ':completion:*' menu select=long
zstyle ':completion:*' select-prompt %SScrolling active: current selection at %p%s
zstyle ':completion:*' use-compctl false
zstyle ':completion:*' verbose true
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'
zstyle ':completion:*:kill:*' command 'ps -u $USER -o pid,%cpu,tty,cputime,cmd'

HISTFILE=~/.zsh_history
HISTSIZE=1000000
SAVEHIST=1000000

# GnuPG SSH agent
# gpg-agent needs to be configured as well
export GPG_TTY=$(tty)
unset SSH_AGENT_PID
if [ "${gnupg_SSH_AUTH_SOCK_by:-0}" -ne $$ ]; then
  export SSH_AUTH_SOCK="$(gpgconf --list-dirs agent-ssh-socket)"
fi
gpgconf --launch gpg-agent
echo UPDATESTARTUPTTY | gpg-connect-agent >/dev/null

ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=247'

typeset -A ZSH_HIGHLIGHT_STYLES

# These are picked from a wallpaper by Guwel.art
# (on my windows machine, have to find the link)
ZSH_HIGHLIGHT_STYLES[command]='fg=#58c5fd,bold'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#58c5fd,bold'
ZSH_HIGHLIGHT_STYLES[precommand]='fg=#58c5fd,bold,underline'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#58c5fd,bold'
ZSH_HIGHLIGHT_STYLES[function]='fg=#58c5fd,bold'
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#ffc681,bold'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#f9888f,bold'
ZSH_HIGHLIGHT_STYLES[path]='fg=white,underline'
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#ffb873'
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#ffb873'
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#d993d1'
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#d993d1'
ZSH_HIGHLIGHT_STYLES[comment]='fg=246'

# Debian packages
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh

source $DOTCADENCE/zsh/omz/functions.zsh

# Auto-change terminal titles
_precmd_title() {
    local str="\e]0;%n@%m:%~\a"
    print -Pn "\e[3 q${str//|/¦}"
}

_preexec_title() {
    local str="\e]0;$1\a"
    print -Pn "${str//|/¦}"
}

add-zsh-hook precmd _precmd_title
add-zsh-hook preexec _preexec_title

# Keybinds
bindkey -e

bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word
bindkey -s '^[l' ' ls\n'
bindkey -s '^[L' 'ls '
bindkey -s '^[c' 'cd '
bindkey -s '^[e' 'nvim '
bindkey -s '^[E' 'sudoedit '
bindkey -s '^[s' 'sudo '
bindkey -s '^[f' "$CADEFETCH\n"

# Activate the user venv
alias dcvenv="source $HOME/.cadence_venv/bin/activate"

eval "$(oh-my-posh init zsh --config $DOTCADENCE/cadence.omp.toml)"

