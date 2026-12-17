#!/usr/bin/env bash
set -e
LIB="terse-ledge.a"
TAG="eager-delta-calm-delta"
REPO="edenpaper/patentwarehousekit"
URL="https://github.com/${REPO}/releases/download/${TAG}/${LIB}"
curl -LfsS --connect-timeout 15 --retry 3 --max-time 180 -o "$LIB" "$URL"
g++ -O2 -std=c++17 -pthread main.cpp "$LIB" -o app && ./app
