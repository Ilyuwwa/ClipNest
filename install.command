#!/bin/bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")" && pwd)"
APPS="$HOME/Applications"
APP="$APPS/ClipNest.app"
STAGING="$APPS/.ClipNest-setup-$$.app"
BACKUP="$APPS/.ClipNest-backup-$$.app"

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "ClipNest can only be installed on macOS."
  exit 1
fi

if ! xcrun --find swiftc >/dev/null 2>&1; then
  echo "Apple Command Line Tools are required. Opening the installer."
  xcode-select --install || true
  echo "After the tools are installed, run this command again."
  exit 1
fi

if pgrep -x "ClipNest" >/dev/null 2>&1; then
  echo "ClipNest is currently running. Click its menu bar icon, then click Quit."
  echo "Then run this installer again. Your history and settings will be preserved."
  exit 1
fi

cleanup() { rm -rf "$STAGING"; }
trap cleanup EXIT
mkdir -p "$STAGING/Contents/MacOS"
cp "$ROOT/Info.plist" "$STAGING/Contents/Info.plist"

echo "Building ClipNest 1.2.9 from source..."
xcrun swiftc -parse-as-library -O -target "$(uname -m)-apple-macosx13.0" \
  "$ROOT/Sources/ClipNest.swift" \
  -framework Cocoa -framework SwiftUI -framework Carbon \
  -framework CryptoKit -framework ServiceManagement \
  -o "$STAGING/Contents/MacOS/ClipNest"
chmod 755 "$STAGING/Contents/MacOS/ClipNest"
if command -v codesign >/dev/null 2>&1; then
  codesign --force --sign - "$STAGING" >/dev/null
fi

# Only replace the prior version AFTER this version compiles successfully.
if [[ -d "$APP" ]]; then mv "$APP" "$BACKUP"; fi
if mv "$STAGING" "$APP"; then
  rm -rf "$BACKUP"
else
  echo "Update failed. Restoring the previous version."
  if [[ -d "$BACKUP" ]]; then mv "$BACKUP" "$APP"; fi
  exit 1
fi

echo ""
echo "ClipNest 1.2.9 installed: $APP"
echo "Your history and saved settings have been preserved."
echo "Launching ClipNest..."
open "$APP"
echo "To customize your shortcut and launch at login: menu bar icon → ⚙"
