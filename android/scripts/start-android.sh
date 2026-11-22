#!/data/data/com.termux/files/usr/bin/sh
# Aazhni on Android (phone, tablet, Android TV) inside Termux.
# Data stays in ./data beside the app. If the port is busy, Aazhni asks
# for another one here, then opens the screen in the browser.
cd "$(dirname "$0")/.."
BIN=aazhni-android-arm64
chmod +x "$BIN"

# Storage access lets Aazhni import photos and songs from Download / USB.
# termux-setup-storage creates ~/storage; ask once if it is missing.
if [ ! -d "$HOME/storage/downloads" ]; then
  echo "Giving Termux access to the tablet's storage: tap Allow."
  termux-setup-storage 2>/dev/null || true
fi
termux-wake-lock 2>/dev/null || true   # keep running with the screen off
exec ./"$BIN" -data data -open window
