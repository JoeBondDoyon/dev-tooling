#!/bin/bash
# Compiles the StayAwake menu bar app and installs it as a .app bundle.
# Usage: ./build.sh [destination-app-path]  (default: ~/Applications/StayAwake.app)
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
APP_DIR="${1:-$HOME/Applications/StayAwake.app}"

if ! command -v swiftc &> /dev/null; then
  echo "swiftc not found. Install Xcode Command Line Tools: xcode-select --install" >&2
  exit 1
fi

mkdir -p "$APP_DIR/Contents/MacOS"
cp "$SCRIPT_DIR/Info.plist" "$APP_DIR/Contents/Info.plist"
swiftc -O "$SCRIPT_DIR/main.swift" -o "$APP_DIR/Contents/MacOS/StayAwake"
chmod +x "$APP_DIR/Contents/MacOS/StayAwake"

echo "Built $APP_DIR"
echo "Launch with: open \"$APP_DIR\""
