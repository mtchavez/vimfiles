#!/bin/sh
# Install Neovim + LazyVim config. Usage: ./install.sh [-u]   (-u: sync plugins)
set -e

REPO="$(cd "$(dirname "$0")" && pwd)"
TARGET="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"

while getopts "u" option; do
    case "$option" in
    u) UPDATE=1 ;;
    *) exit 1 ;;
    esac
done

if command -v brew >/dev/null 2>&1; then
    echo "----> Brew bundle"
    brew bundle --file="$REPO/Brewfile"
elif command -v pacman >/dev/null 2>&1; then
    echo "----> Pacman install"
    SUDO=sudo
    [ "$(id -u)" -eq 0 ] && SUDO=
    $SUDO pacman -S --needed --noconfirm neovim git ripgrep fd fzf lazygit
else
    echo "error: need brew or pacman (apt is not supported)" >&2
    exit 1
fi

command -v node >/dev/null 2>&1 ||
    echo "warning: node not found; Mason npm-based LSPs won't install (provide node via mise)"

echo "----> Link $TARGET -> $REPO/nvim"
mkdir -p "$(dirname "$TARGET")"
if [ "$(readlink "$TARGET")" = "$REPO/nvim" ]; then
    echo "Already linked."
else
    if [ -e "$TARGET" ] || [ -L "$TARGET" ]; then
        BACKUP="$TARGET.bak.$(date +%Y%m%d%H%M%S)"
        mv "$TARGET" "$BACKUP"
        echo "Backed up existing config to $BACKUP"
    fi
    ln -s "$REPO/nvim" "$TARGET"
fi

if [ -n "$UPDATE" ]; then
    echo "----> Sync plugins"
    nvim --headless "+Lazy! sync" +qa
else
    echo "----> Skipping plugin sync; pass -u to sync plugins"
fi

echo "----> Installed successfully."
