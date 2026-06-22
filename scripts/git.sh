#!/bin/bash

echo "🔧 CONFIGURANDO GIT"

# Detectar valores existentes
NAME=$(git config --global user.name)
EMAIL=$(git config --global user.email)

if [ -z "$NAME" ]; then
  read -p "Nombre Git: " NAME
fi

if [ -z "$EMAIL" ]; then
  read -p "Email Git: " EMAIL
fi

git config --global user.name "$NAME"
git config --global user.email "$EMAIL"

git config --global init.defaultBranch main

git config --global alias.st status
git config --global alias.co checkout
git config --global alias.br branch
git config --global alias.cm commit

echo "✔ Git configurado -> $NAME <$EMAIL>"