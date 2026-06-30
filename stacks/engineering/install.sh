#!/usr/bin/env bash
set -e

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "🤖 CONFIGURANDO ENGINEERING STACK"

bash "$BASE_DIR/assistants.sh"
bash "$BASE_DIR/knowledge.sh"

echo "✔ Engineering stack listo"
