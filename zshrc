setopt HIST_IGNORE_SPACE

#alias cadefetch="krabby name charcadet --no-title --padding-left 2 | fastfetch --logo-type file --logo -"
function cadefetch {
     fastfetch --logo-type file --logo $($DOTCADENCE/cadefetch_pokemon_path)
}
cadefetch
echo # small Pokémon sprites need this

alias cf="cadefetch"
alias gotodc="cd $DOTCADENCE"
alias stow="stow -t $HOME"
alias plasma="dbus-run-session startplasma-wayland"
alias sl="sl -e"
alias emacs="emacs -nw"
alias view="nvim -R"
alias shl=start-hyprland
alias mpc="mpc --host $XDG_RUNTIME_DIR/mpd/socket"

alias kssh="kitten ssh"

setopt histignorealldups sharehistory

bindkey -e

autoload -Uz compinit
compinit

autoload -Uz add-zsh-hook

WORDCHARS=${WORDCHARS//[\/_.-=]/}

zstyle ':completion:*' auto-description 'specify: %d'
zstyle ':completion:*' completer _expand _complete _correct _approximate
zstyle ':completion:*' format 'Completing %d'
zstyle ':completion:*' group-name ''
zstyle ':completion:*' menu select=2
eval "$(dircolors -b)"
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
    print -Pn "\e]0;%n@%m:%~\a"
}

_preexec_title() {
    print -Pn "\e]0;$1\a"
}

add-zsh-hook precmd _precmd_title
add-zsh-hook preexec _preexec_title

# Keybinds
bindkey -s '^[l' ' ls\n'
bindkey -s '^[f' ' cadefetch\n'
bindkey -s '^[e' 'nvim '
bindkey -s '^[E' 'sudoedit '
bindkey -s '^[s' 'sudo '

# Activate the user venv
source $HOME/.cadence_venv/bin/activate

eval "$(oh-my-posh init zsh --config $DOTCADENCE/cadence.omp.toml)"

