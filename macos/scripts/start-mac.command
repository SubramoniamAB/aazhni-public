#!/bin/sh
# Aazhni portable for macOS. Data stays in ./data beside the app.
# This Terminal window is Aazhni: keep it open. If the port is busy,
# Aazhni asks for another one here, then opens the screen.
cd "$(dirname "$0")/.."
BIN=aazhni-darwin-arm64
[ "$(uname -m)" = "x86_64" ] && BIN=aazhni-darwin-amd64
chmod +x "$BIN"
xattr -d com.apple.quarantine "$BIN" 2>/dev/null
exec ./"$BIN" -data data -open kiosk
