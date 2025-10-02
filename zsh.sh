#!/bin/bash

echo "☾ ZSH configuration in progress..."

yes '' | sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" > /dev/null 2>&1

if [ ! -e "$HOME/.zshrc" ]; then
    echo "  .zshrc file does not exist. Copying..."
    cp ./zsh/.zshrc $HOME/.zshrc
fi

echo "  ZSH configuration completed! Keep going."
