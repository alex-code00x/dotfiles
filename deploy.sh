#!/usr/bin/env bash
# folder
mkdir -p "$HOME/.config"
cp -rfv config/nvim "$HOME/.config/"
cp -rfv config/hypr "$HOME/.config/"
cp -rfv config/kitty "$HOME/.config/"
mkdir -p "$HOME/.codex"
cp -rfv config/codex/. "$HOME/.codex/"

# file
echo "=======================File======================"
cp -rfv config/gitconfig "$HOME/.gitconfig"
