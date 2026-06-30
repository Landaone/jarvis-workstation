#!/bin/bash

set -e

echo "🐍 Python stack setup (Jarvis)"

# -----------------------------------------
# 1. pyenv install
# -----------------------------------------
if ! command -v pyenv >/dev/null 2>&1; then
  echo "[INFO] Installing pyenv..."
  curl https://pyenv.run | bash
fi

export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"

# IMPORTANT for macOS shells
eval "$(pyenv init --path)"
eval "$(pyenv init -)"

# -----------------------------------------
# 2. install Python versions
# -----------------------------------------
echo "[INFO] Installing Python versions..."

pyenv install -s 3.11.9
pyenv install -s 3.12.7

pyenv global 3.11.9

# -----------------------------------------
# 3. pip upgrade (safe)
# -----------------------------------------
echo "[INFO] Upgrading pip..."

python -m pip install --upgrade pip

# -----------------------------------------
# 4. pipx (correct way)
# -----------------------------------------
echo "[INFO] Installing pipx..."

if ! command -v pipx >/dev/null 2>&1; then
  python -m pip install --user pipx
  python -m pipx ensurepath
fi

echo "✔ Python stack ready"

python --version
pipx --version