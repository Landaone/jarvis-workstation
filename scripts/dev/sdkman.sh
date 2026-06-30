#!/bin/bash
set -e

echo "📦 Checking SDKMAN..."

if [ ! -d "$HOME/.sdkman" ]; then
  curl -s "https://get.sdkman.io" | bash
fi

export SDKMAN_DIR="$HOME/.sdkman"
source "$SDKMAN_DIR/bin/sdkman-init.sh"

echo "✔ SDKMAN ready"