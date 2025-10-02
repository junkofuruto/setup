#!/bin/bash

if [ "$EUID" -ne 0 ]; then
    echo "☾ This script requires root priveleges"
    exit 1
fi

declare -A PROGRAMS
PROGRAMS=(["git"]="git" ["nvim"]="neovim" ["tmux"]="tmux" ["zsh"]="zsh")

echo "☾ Updating..."
sudo pacman -Sy > /dev/null 2>&1

for PROGRAM in "${!PROGRAMS[@]}"; do
    if command -v "$PROGRAM" &> /dev/null; then
        echo "  $PROGRAM is already installed."
    else
        echo "  $PROGRAM is not installed. Installing ${PROGRAMS[$PROGRAM]}..."
        sudo pacman -S --noconfirm "${PROGRAMS[$PROGRAM]}" > /dev/null 2>&1
    fi
done

source ./zsh.sh
source ./tmux.sh
source ./nvim.sh

echo "☾ Copying scripts..."
mkdir -p $HOME/scripts
cp ./source/. $HOME/scripts/. > /dev/null 2>&1
