#!/usr/bin/env bash
set -e

echo "🤖 CONFIGURANDO AI ASSISTANTS"

if command -v claude >/dev/null 2>&1; then
  echo "✔ Claude Code ya instalado: $(claude --version)"
else
  echo "ℹ Claude Code no instalado."
  echo "Instalación sugerida:"
  echo "curl -fsSL https://claude.ai/install.sh | bash"
fi
