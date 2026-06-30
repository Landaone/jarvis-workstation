#!/usr/bin/env bash
set -e

BASE_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "🧰 CONFIGURANDO DEVELOPMENT STACK"

bash "$BASE_DIR/sdkman.sh"
bash "$BASE_DIR/java.sh"
bash "$BASE_DIR/node.sh"
bash "$BASE_DIR/python.sh"
bash "$BASE_DIR/ide.sh"

echo "✔ Development stack listo"
