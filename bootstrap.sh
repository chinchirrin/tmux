#!/bin/bash

unlink ~/.tmux.conf

# Install Tmux Plugin Manager (tpm)
mkdir -p ~/.tmux/plugins
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

ln -s $(pwd)/tmux.conf ~/.tmux.conf

