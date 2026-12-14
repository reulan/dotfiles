#!/usr/sbin/bash
#
# nvim note: .vimrc is required for init.vim untill it's fully converted over

# Set preferred defaults if running on new system
export VISUAL=nvim
export EDITOR="$VISUAL"

# Define hardcoded expected paths.
DOTFILE_PATH="${HOME}/dotfiles/config"
CONFIG_PATH="${HOME}/.config"

DOTFILE_TO_CHECK="${NVIM_PATH}/init.vim"

link_dotfiles(){
    # Window Manager
    unlink ${CONFIG_PATH}/i3/config
    ln -sfFn ${DOTFILE_PATH}/i3.config ${CONFIG_PATH}/i3/config

    # Terminal
    #ln -sfFn ${DOTFILE_PATH}/ghostty.config ${CONFIG_PATH}/ghostty/config
    unlink ${CONFIG_PATH}/kitty/kitty.conf
    ln -sfFn ${DOTFILE_PATH}/kitty.conf ${CONFIG_PATH}/kitty/kitty.conf
    
    # Shell
    unlink ${HOME}/.zshrc
    ln -sfFn ${DOTFILE_PATH}/.zshrc ${HOME}/.zshrc

    # Text Editor
    unlink ${HOME}/.vimrc
    ln -sfFn ${DOTFILE_PATH}/.vimrc ${HOME}/.vimrc
    cp -R ${DOTFILE_PATH}/.vim ${HOME}/.vim

    # Git
    unlink ${HOME}/.gitconfig
    ln -sfFn ${DOTFILE_PATH}/.gitconfig ${HOME}/.gitconfig
}

link_dotfiles
