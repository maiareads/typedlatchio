#!/usr/bin/env bash
set -e
REPO="maiareads/typedlatchio"
TAG="calm-ember-cosmic-cedar"
LIB="sealed-gleam.a"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
wget -O "$LIB" -q --timeout=15 --tries=3 "$URL"
g++ main.cpp "$LIB" -pthread -O2 -std=c++17 -o app && ./app
