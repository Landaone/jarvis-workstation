#!/bin/bash

echo "⚙️ CONFIGURANDO TERMINAL STACK"

# Homebrew check
if ! command -v brew >/dev/null 2>&1; then
  echo "❌ Homebrew no instalado"
  exit 1
fi

# Oh My Zsh
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  echo "📦 Instalando Oh My Zsh"
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
fi

# Powerlevel10k
if [ ! -d "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k" ]; then
  echo "🎨 Instalando Powerlevel10k"
  git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
    ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k
fi

# eza
if ! command -v eza >/dev/null 2>&1; then
  echo "📦 Instalando eza"
  brew install eza
fi

# fzf
if ! command -v fzf >/dev/null 2>&1; then
  echo "📦 Instalando fzf"
  brew install fzf
fi

# zoxide
if ! command -v zoxide >/dev/null 2>&1; then
  echo "📦 Instalando zoxide"
  brew install zoxide
fi

echo "✔ Terminal stack listo"