#!/bin/bash

opt=$(echo -e "Notebook\nTmux Projects\nTmux Config Folder" | noctalia dmenu -p "Pick")

case $opt in
Notebook) kitty -- zsh -c "cd ~/sync/notebook/ && nvim; exec zsh" ;;
Tmux\ Projects) kitty -e tmux new-session -A -s projects-session -c ~/Projects/ ;;
Tmux\ Config\ Folder) kitty -e tmux new-session -A -s config-session -c ~/.dotfiles/.config/ ;;
esac
