#!/bin/sh
# Aazhni portable for macOS. Data stays in ./data beside the app.
# This Terminal window is Aazhni: keep it open. If the port is busy,
# Aazhni asks for another one here, then opens the screen.
cd "$(dirname "$0")/.."
BIN=aazhni-darwin-arm64
[ "$(uname -m)" = "x86_64" ] && BIN=aazhni-darwin-amd64
chmod +x "$BIN"
xattr -d com.apple.quarantine "$BIN" 2>/dev/null
# The screen opens as saved in Settings (Startup & display).
# --kiosk or --window overrides it for this run.
MODE=
case "$1" in
  --kiosk) MODE="-open kiosk" ;;
  --window) MODE="-open window" ;;
esac
exec ./"$BIN" -data data $MODE
