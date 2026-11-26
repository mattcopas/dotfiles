#!/usr/bin/env bash

relative_directory=$(dirname "$0")
dotfiles_directory=$(realpath $relative_directory/nvim-kickstart)
config_directory="$HOME/.config/nvim"
# Don't create the nvim directory, as that's going to be a symlink, not a real directory
mkdir -p $HOME/.config
echo "Creating symlink for $config_directory to $dotfiles_directory/nvim"
# ln -s <real_file> <link>
ln -s -f $dotfiles_directory $config_directory
