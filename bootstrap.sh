#!/usr/bin/env bash

set -e

echo "🚀 JARVIS WORKSTATION BOOTSTRAP v3.0"
echo "===================================="

PROJECT_ROOT="$(cd "$(dirname "$0")" && pwd)"

export PATH="$HOME/.local/bin:$PATH"

run_stack() {
  local stack="$1"
  local script="$PROJECT_ROOT/stacks/$stack/install.sh"

  echo ""
  echo "▶ Running $stack stack"
  echo "------------------------------------"

  if [ -f "$script" ]; then
    bash "$script"
  else
    echo "⚠ Missing stack: $stack"
  fi
}

run_stack terminal
run_stack git
run_stack development
run_stack engineering

echo ""
echo "🔗 Configuring dotfiles..."

DOTFILES_DIR="${DOTFILES_DIR:-$PROJECT_ROOT/dotfiles}"

link_file() {
  local src="$1"
  local dest="$2"

  if [ ! -f "$src" ]; then
    echo "⚠ Missing: $src"
    return
  fi

  if [ -e "$dest" ] && [ ! -L "$dest" ]; then
    echo "🧹 Backup: $dest"
    mv "$dest" "${dest}.backup"
  fi

  ln -sf "$src" "$dest"
  echo "✔ Linked: $dest"
}

link_file "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
link_file "$DOTFILES_DIR/zsh/.p10k.zsh" "$HOME/.p10k.zsh"

if [ -f "$DOTFILES_DIR/git/gitmessage" ]; then
  git config --global commit.template "$DOTFILES_DIR/git/gitmessage"
fi

echo ""
echo "===================================="
echo "✅ BOOTSTRAP v3.0 COMPLETE"
echo "===================================="

echo ""
echo "Installed stacks:"
echo "  ✔ Terminal"
echo "  ✔ Git"
echo "  ✔ Development"
echo "  ✔ Engineering"
echo ""
