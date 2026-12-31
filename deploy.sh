#!/usr/bin/env bash
# folder
mkdir -p "$HOME/.config" "$HOME/.gemini" "$HOME/.codex"
cp -rfv config/nvim "$HOME/.config/"
cp -rfv config/hypr "$HOME/.config/"
cp -rfv config/kitty "$HOME/.config/"
#Gemini Global Instructions
cp -rfv config/gemini/. "$HOME/.gemini/"
#Symlink Codex  Global Instructions
ln -sfn "$HOME/.gemini/config/GEMINI.md" "$HOME/.codex/AGENTS.md"

# file
echo "=======================File======================"
cp -rfv config/gitconfig "$HOME/.gitconfig"
