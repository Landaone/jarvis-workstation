#!/bin/bash

set -e

echo "🚀 JARVIS WORKSTATION BOOTSTRAP v2.2"
echo "===================================="

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"

# -----------------------------------------
# GLOBAL PATH FIX (CRÍTICO)
# -----------------------------------------
export PATH="$HOME/.local/bin:$PATH"

# -----------------------------------------
# HELPER
# -----------------------------------------
run() {
  local file="$1"
  local path="$BASE_DIR/$file"

  if [ -f "$path" ]; then
    echo ""
    echo "▶ Running $file"
    echo "------------------------------------"
    bash "$path"
  else
    echo "⚠️ Missing: $file"
  fi
}

# -----------------------------------------
# 1. CORE TOOLS
# -----------------------------------------
run "terminal.sh"
run "git.sh"

# -----------------------------------------
# 2. JVM STACK
# -----------------------------------------
run "dev/sdkman.sh"
run "dev/java.sh"

# -----------------------------------------
# 3. NODE STACK
# -----------------------------------------
run "dev/node.sh"

# -----------------------------------------
# 4. PYTHON STACK
# -----------------------------------------
run "dev/python.sh"

# -----------------------------------------
# 5. IDEs
# -----------------------------------------
run "dev/ide.sh"

# -----------------------------------------
# 6. DOTFILES
# -----------------------------------------
echo ""
echo "🔗 Dotfiles..."

DOTFILES_DIR="${DOTFILES_DIR:-$HOME/jarvis-workstation/dotfiles}"

link_file() {
  SRC=$1
  DEST=$2

  if [ ! -f "$SRC" ]; then
    echo "⚠️ Missing: $SRC"
    return
  fi

  if [ -e "$DEST" ] && [ ! -L "$DEST" ]; then
    echo "🧹 Backup: $DEST"
    mv "$DEST" "${DEST}.backup"
  fi

  ln -sf "$SRC" "$DEST"
  echo "✔ Linked: $DEST"
}

link_file "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
link_file "$DOTFILES_DIR/zsh/.p10k.zsh" "$HOME/.p10k.zsh"

if [ -f "$DOTFILES_DIR/git/gitmessage" ]; then
  git config --global commit.template "$DOTFILES_DIR/git/gitmessage"
fi

# -----------------------------------------
# FINAL
# -----------------------------------------
echo ""
echo "===================================="
echo "✅ BOOTSTRAP v2.2 COMPLETE"
echo "===================================="

echo ""
echo "🧠 Installed stacks:"
echo "  - Java (SDKMAN)"
echo "  - Node (NVM)"
echo "  - Python (pyenv + pipx)"
echo ""