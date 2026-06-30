#!/bin/bash

set -e

echo "🧠 IDE STACK SETUP (JARVIS)"

# -----------------------------------------
# 1. BREW CHECK
# -----------------------------------------
if ! command -v brew >/dev/null 2>&1; then
  echo "❌ Homebrew not installed. Install it first."
  exit 1
fi

# -----------------------------------------
# 2. VS CODE
# -----------------------------------------
echo "📦 Installing VSCode..."

if ! command -v code >/dev/null 2>&1; then
  brew install --cask visual-studio-code
else
  echo "✔ VSCode already installed"
fi

# enable CLI
if ! command -v code >/dev/null 2>&1; then
  echo "⚠️ VSCode CLI not available (run Cmd+Shift+P → Shell Command: Install 'code')"
fi

# -----------------------------------------
# 3. INTELLIJ IDEA
# -----------------------------------------
echo "📦 Installing IntelliJ IDEA..."

if ! brew list --cask intellij-idea >/dev/null 2>&1; then
  brew install --cask intellij-idea
else
  echo "✔ IntelliJ already installed"
fi

# -----------------------------------------
# 4. OPTIONAL TOOLING
# -----------------------------------------
echo "🧰 Installing IDE utilities..."

brew install --cask jetbrains-toolbox || true

# -----------------------------------------
# 5. VERIFICATION
# -----------------------------------------
echo ""
echo "===================================="
echo " IDE STACK READY"
echo "===================================="

echo "VSCode: $(command -v code || echo 'not found')"
echo "IntelliJ: installed via brew cask"