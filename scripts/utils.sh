#!/bin/bash

log() {
  echo "[JARVIS] $1"
}

exists() {
  command -v "$1" >/dev/null 2>&1
}