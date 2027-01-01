#!/usr/bin/env bash
# folder
mkdir -p "$HOME/.config"
cp -rfv config/nvim "$HOME/.config/"
cp -rfv config/awesome "$HOME/.config/"
cp -rfv config/fish "$HOME/.config/"
cp -rfv config/kitty "$HOME/.config/"
mkdir -p "$HOME/.codex"
cp -rfv config/codex/. "$HOME/.codex/"

# file
echo "=======================File======================"
cp -rfv config/gitconfig "$HOME/.gitconfig"
