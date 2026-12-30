#!/usr/bin/env bash
# folder
mkdir -p "$HOME/.config" "$HOME/.gemini" "$HOME/.codex"
cp -rfv nvim "$HOME/.config/"
#cp -rfv hypr "$HOME/.config/"
cp -rfv kitty "$HOME/.config/"
#Gemini Global Instructions
cp -rfv gemini/. "$HOME/.gemini/"
#Symlink Codex  Global Instructions
ln -sfn "$HOME/.gemini/config/GEMINI.md" "$HOME/.codex/AGENTS.md"

# file
echo "=======================File======================"
cp -rfv gitconfig "$HOME/.gitconfig"
