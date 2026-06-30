#!/usr/bin/env bash
set -e

echo "📚 CONFIGURANDO KNOWLEDGE TOOLS"

if command -v obsidian >/dev/null 2>&1; then
  echo "✔ Obsidian detectado"
else
  echo "ℹ Obsidian no detectado. Instalación opcional."
  echo "brew install --cask obsidian"
fi
