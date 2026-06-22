#!/bin/bash

set -e

echo "🚀 JARVIS BOOTSTRAP (SAFE MODE)"

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
DOTFILES_DIR="$HOME/tu-repo/dotfiles"  # ⚠️ ajusta esto

# -----------------------------------------
# HELPERS
# -----------------------------------------

link_file() {
  SRC=$1
  DEST=$2

  if [ ! -f "$SRC" ]; then
    echo "⚠️ No existe: $SRC"
    return
  fi

  if [ -L "$DEST" ]; then
    echo "✔ Link ya existe: $DEST"
    return
  fi

  if [ -f "$DEST" ]; then
    echo "🧹 Backup de $DEST → ${DEST}.backup"
    mv "$DEST" "${DEST}.backup"
  fi

  ln -s "$SRC" "$DEST"
  echo "🔗 Linked: $DEST → $SRC"
}

# -----------------------------------------
# 1. GIT
# -----------------------------------------

echo "🔧 Ejecutando git setup..."
bash "$BASE_DIR/git.sh"

# -----------------------------------------
# 2. TERMINAL
# -----------------------------------------

echo "⚙️ Ejecutando terminal setup..."
bash "$BASE_DIR/terminal.sh"

# -----------------------------------------
# 3. DOTFILES
# -----------------------------------------

echo "🔗 Configurando dotfiles..."

link_file "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
link_file "$DOTFILES_DIR/zsh/.p10k.zsh" "$HOME/.p10k.zsh"

if [ -f "$DOTFILES_DIR/git/gitmessage" ]; then
  git config --global commit.template "$DOTFILES_DIR/git/gitmessage"
  echo "✔ gitmessage configurado"
fi

# -----------------------------------------
# FINAL
# -----------------------------------------

echo "✅ BOOTSTRAP COMPLETADO SIN ERRORES"
