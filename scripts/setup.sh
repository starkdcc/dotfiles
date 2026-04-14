#!/usr/bin/env bash
# dotfiles setup — symlinks configs to $HOME

set -e

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
echo "Installing dotfiles from: $DOTFILES"

link() {
    local src="$DOTFILES/$1"
    local dst="$HOME/$1"
    if [ -e "$dst" ] && [ ! -L "$dst" ]; then
        mv "$dst" "$dst.backup.$(date +%s)"
        echo "  Backed up existing $1"
    fi
    ln -sf "$src" "$dst"
    echo "  Linked $1"
}

link .bashrc
link .gitconfig
link .gitignore_global

# Git global gitignore
git config --global core.excludesfile "$HOME/.gitignore_global"

echo "Done. Run: source ~/.bashrc"
