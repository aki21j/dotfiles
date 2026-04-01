#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")/.." && pwd)"

echo "==> Installing Zsh + iTerm2 setup from dotfiles"

# --- Homebrew ---
if ! command -v brew &>/dev/null; then
    echo "==> Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval $(/opt/homebrew/bin/brew shellenv)
fi

# --- Zsh (macOS ships with zsh, but ensure it's default) ---
if [ "$SHELL" != "$(which zsh)" ]; then
    echo "==> Setting zsh as default shell..."
    chsh -s "$(which zsh)"
fi

# --- Oh My Zsh ---
if [ ! -d "$HOME/.oh-my-zsh" ]; then
    echo "==> Installing Oh My Zsh..."
    sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# --- Brew packages ---
echo "==> Installing brew dependencies (fzf, zplug)..."
brew install fzf zplug 2>/dev/null || true

# --- zsh-autosuggestions plugin ---
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
if [ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]; then
    echo "==> Installing zsh-autosuggestions..."
    git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
fi

# --- Custom theme ---
echo "==> Installing custombira theme..."
mkdir -p "$ZSH_CUSTOM/themes"
cp "$DOTFILES_DIR/zsh/themes/custombira.zsh-theme" "$ZSH_CUSTOM/themes/custombira.zsh-theme"

# --- Symlink .zshrc ---
if [ -f "$HOME/.zshrc" ] && [ ! -L "$HOME/.zshrc" ]; then
    echo "==> Backing up existing .zshrc to ~/.zshrc.backup"
    cp "$HOME/.zshrc" "$HOME/.zshrc.backup"
fi
echo "==> Symlinking .zshrc..."
ln -sf "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"

# --- iTerm2 preferences ---
if [ -d "$DOTFILES_DIR/iterm2" ]; then
    echo "==> Configuring iTerm2 to load preferences from dotfiles..."
    defaults write com.googlecode.iterm2 LoadPrefsFromCustomFolder -bool true
    defaults write com.googlecode.iterm2 PrefsCustomFolder -string "$DOTFILES_DIR/iterm2"
fi

echo ""
echo "Done! Restart your terminal (or run 'source ~/.zshrc') to apply changes."
echo ""
echo "Optional: put machine-specific config in ~/.zshrc.local (not tracked by git)"
