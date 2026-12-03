#!/bin/sh
# Aazhni on Raspberry Pi OS (Bookworm, 32- or 64-bit) or Jetson (Ubuntu).
# Installs the binary as a service and opens the screen at boot (window by
# default; Kiosk can be selected in Settings > Startup & display).
# Works offline once installed. Run from the folder holding the binaries:
#   sudo sh scripts/pi-kiosk-setup.sh
set -e

APP_DIR=/opt/aazhni
DATA_DIR=/var/lib/aazhni
KIOSK_USER=${SUDO_USER:-pi}

# Pick the binary for this CPU
case "$(uname -m)" in
  aarch64|arm64) BIN=aazhni-linux-arm64 ;;
  armv7l|armv6l) BIN=aazhni-linux-armv7 ;;
  x86_64) BIN=aazhni-linux-amd64 ;;
  *) echo "Unsupported CPU: $(uname -m)"; exit 1 ;;
esac

# Browser and fonts for every Indian script (skipped when offline and already present)
apt-get update 2>/dev/null || echo "apt-get update failed (offline?); using the package lists on disk."
apt-get install -y chromium fonts-noto-core 2>/dev/null || \
  apt-get install -y chromium-browser fonts-noto-core fonts-noto-ui-core 2>/dev/null || \
  echo "Could not install packages (offline?). Install chromium + fonts-noto-core later."

# Check the Malayalam and Tamil fonts really arrived
for LANG_CODE in ml ta; do
  if [ -z "$(fc-list :lang=$LANG_CODE 2>/dev/null)" ]; then
    echo "WARNING: no system font for :lang=$LANG_CODE. Aazhni still shows every language from its bundled fonts;"
    echo "         other apps on this Pi may not. Fix: sudo apt-get install fonts-noto-core"
  fi
done

mkdir -p "$APP_DIR" "$DATA_DIR"
cp "$BIN" "$APP_DIR/aazhni"
chmod +x "$APP_DIR/aazhni"
# The service user owns the app folder so in-app updates can swap the binary
chown -R "$KIOSK_USER" "$DATA_DIR" "$APP_DIR"

# Service: starts on boot, restarts on crash
cat > /etc/systemd/system/aazhni.service <<UNIT
[Unit]
Description=Aazhni home cockpit
After=network.target

[Service]
User=$KIOSK_USER
ExecStart=$APP_DIR/aazhni -data $DATA_DIR -open none
Restart=always

[Install]
WantedBy=multi-user.target
UNIT
systemctl daemon-reload
systemctl enable aazhni
# Inside an image build (chroot) there is no running systemd: start on first boot instead
if [ -z "$IN_IMAGE_BUILD" ]; then
  systemctl start aazhni
fi

# Kiosk browser at login (labwc on Bookworm, LXDE autostart on older images)
# Kiosk launcher: waits for Aazhni, reads the port it chose (Settings can
# change it), then opens the screen
BROWSER=$(command -v chromium-browser || command -v chromium || echo chromium)
cat > "$APP_DIR/kiosk.sh" <<KSH
#!/bin/sh
URL_FILE=$DATA_DIR/aazhni.url
i=0
while [ ! -s "\$URL_FILE" ] && [ \$i -lt 60 ]; do sleep 1; i=\$((i+1)); done
URL=\$(cat "\$URL_FILE" 2>/dev/null || echo http://localhost:8461)
# Settings > Startup & display decides kiosk or window (window if unreadable)
FLAG=
MODE=\$(wget -qO- "\$URL/api/startup" 2>/dev/null | grep -o '"mode":"[a-z]*"' | head -1)
[ "\$MODE" = '"mode":"kiosk"' ] && FLAG=--kiosk
exec $BROWSER \$FLAG --noerrdialogs --disable-infobars --check-for-update-interval=31536000 --app="\$URL"
KSH
chmod +x "$APP_DIR/kiosk.sh"
KIOSK="$APP_DIR/kiosk.sh"
HOME_DIR=$(getent passwd "$KIOSK_USER" | cut -d: -f6)
mkdir -p "$HOME_DIR/.config/labwc" "$HOME_DIR/.config/lxsession/LXDE-pi"
echo "$KIOSK &" > "$HOME_DIR/.config/labwc/autostart"
printf '@xset s off\n@xset -dpms\n@%s\n' "$KIOSK" > "$HOME_DIR/.config/lxsession/LXDE-pi/autostart"
chown -R "$KIOSK_USER" "$HOME_DIR/.config"

echo "Done. Reboot to start Aazhni: sudo reboot"
echo "It opens as a window; for full screen pick Kiosk in Settings > Startup & display, then reboot."
echo "Phones on the same Wi-Fi: http://$(hostname -I | cut -d' ' -f1):<port> (see $DATA_DIR/aazhni.url; default 8461)"
