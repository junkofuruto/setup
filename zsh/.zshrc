ZSH_THEME="superjarin"
CASE_SENSITIVE="true"
HYPHEN_INSENSITIVE="true"

export ZSH="$HOME/.oh-my-zsh"
source $ZSH/oh-my-zsh.sh
zstyle ':omz:update' mode disabled

alias vim="nvim"

plugins=(git zsh-autosuggestions)

$HOME/scripts/tmux_prepare.sh
