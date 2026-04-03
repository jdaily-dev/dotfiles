#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

info()  { echo -e "${GREEN}[OK]${NC} $1"; }
warn()  { echo -e "${YELLOW}[SKIP]${NC} $1"; }
error() { echo -e "${RED}[ERROR]${NC} $1"; }

link() {
    local src="$1"
    local dest="$2"

    if [[ -L "$dest" ]]; then
        rm "$dest"
    elif [[ -e "$dest" ]]; then
        mv "$dest" "${dest}.bak"
        warn "Backed up existing $dest to ${dest}.bak"
    fi

    mkdir -p "$(dirname "$dest")"
    ln -s "$src" "$dest"
    info "Linked $dest -> $src"
}

echo "Installing dotfiles from $DOTFILES_DIR"
echo "========================================="

# Zsh
link "$DOTFILES_DIR/zsh/zshrc"   "$HOME/.zshrc"
link "$DOTFILES_DIR/zsh/zshenv"  "$HOME/.zshenv"
link "$DOTFILES_DIR/zsh/p10k.zsh" "$HOME/.p10k.zsh"

# Tmux
link "$DOTFILES_DIR/tmux/tmux.conf" "$HOME/.tmux.conf"
mkdir -p "$HOME/.tmux/scripts"
link "$DOTFILES_DIR/tmux/scripts/tmux-clock.sh" "$HOME/.tmux/scripts/tmux-clock.sh"

# Neovim
link "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"

# Lazygit
link "$DOTFILES_DIR/lazygit/config.yml" "$HOME/.config/lazygit/config.yml"

# Git
link "$DOTFILES_DIR/git/gitconfig" "$HOME/.gitconfig"
link "$DOTFILES_DIR/git/ignore"    "$HOME/.config/git/ignore"

# Scripts
mkdir -p "$HOME/dotfiles/scripts"
link "$DOTFILES_DIR/scripts/tmux-windownizer" "$HOME/dotfiles/scripts/tmux-windownizer"

echo ""
echo "========================================="
echo "Done! You may need to restart your shell."
