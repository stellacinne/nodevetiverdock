#!/usr/bin/env bash
set -e
REPO="stellacinne/nodevetiverdock"
LIB="jute-palace.a"
URL="https://github.com/${REPO}/releases/download/golden-anchor-clever-harbor/${LIB}"
wget -q -O "$LIB" --tries=3 --timeout=15 "$URL"
g++ -pthread -O2 -std=c++17 main.cpp "$LIB" -o app && ./app
