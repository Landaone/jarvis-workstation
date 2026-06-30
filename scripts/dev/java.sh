#!/bin/bash

set -e

export SDKMAN_DIR="$HOME/.sdkman"
source "$SDKMAN_DIR/bin/sdkman-init.sh"

echo "☕ Installing Java stack..."

sdk install java 11.0.31-amzn || true
sdk install java 17.0.19-amzn || true
sdk install java 21.0.11-amzn || true

sdk default java 11.0.31-amzn

echo "✔ Java ready (11 default, 17, 21)"