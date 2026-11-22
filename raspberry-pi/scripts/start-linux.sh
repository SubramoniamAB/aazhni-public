#!/bin/sh
# Aazhni portable for Linux PCs. Data stays in ./data beside the app.
# Run from a terminal to be asked for a port if the usual one is busy;
# without a terminal Aazhni moves to a free port by itself.
cd "$(dirname "$0")/.."
case "$(uname -m)" in
  aarch64|arm64) BIN=aazhni-linux-arm64 ;;
  armv7l) BIN=aazhni-linux-armv7 ;;
  *) BIN=aazhni-linux-amd64 ;;
esac
chmod +x "$BIN"
exec ./"$BIN" -data data -open kiosk
