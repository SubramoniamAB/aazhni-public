#!/bin/sh
# Build aazhni-pi.img: Raspberry Pi OS Lite + Aazhni + kiosk browser, ready to flash.
#
#   Linux PC (Debian/Ubuntu, internet once)
#     ├─ pi-gen (official Raspberry Pi OS builder)
#     │    stage0..stage2  = Raspberry Pi OS Lite
#     │    stage-aazhni    = binary + service + chromium kiosk + Noto fonts
#     └─ deploy/aazhni-pi.img  →  Raspberry Pi Imager › Use custom
#
# Usage (from the release folder): sudo sh scripts/make-pi-image.sh
# Needs: git, docker (or pi-gen's own dependencies), ~10 GB disk, 30-60 min.
set -e
HERE=$(cd "$(dirname "$0")/.." && pwd)
WORK=${WORK:-$HERE/pi-build}
ARCH=${ARCH:-arm64}          # arm64 for Pi 3/4/5 64-bit; armhf for 32-bit
BIN=aazhni-linux-arm64
[ "$ARCH" = "armhf" ] && BIN=aazhni-linux-armv7

[ -f "$HERE/$BIN" ] || { echo "Missing $HERE/$BIN"; exit 1; }
mkdir -p "$WORK"
cd "$WORK"

# 1. Get pi-gen (arm64 branch for 64-bit images)
if [ ! -d pi-gen ]; then
  BRANCH=master
  [ "$ARCH" = "arm64" ] && BRANCH=arm64
  git clone --depth 1 --branch "$BRANCH" https://github.com/RPi-Distro/pi-gen.git
fi
cd pi-gen

# 2. Our extra stage: copy the app in and reuse the kiosk installer on first boot
STAGE=stage-aazhni
rm -rf "$STAGE" && mkdir -p "$STAGE/00-aazhni/files"
cp "$HERE/$BIN" "$STAGE/00-aazhni/files/"
cp "$HERE/scripts/pi-kiosk-setup.sh" "$STAGE/00-aazhni/files/"
cp stage2/prerun.sh "$STAGE/prerun.sh" 2>/dev/null || printf '#!/bin/bash -e\nif [ ! -d "${ROOTFS_DIR}" ]; then copy_previous; fi\n' > "$STAGE/prerun.sh"
chmod +x "$STAGE/prerun.sh"
cat > "$STAGE/00-aazhni/00-packages" <<PKG
chromium-browser
fonts-noto-core
fonts-noto-ui-core
labwc
PKG
cat > "$STAGE/00-aazhni/01-run.sh" <<'RUN'
#!/bin/bash -e
install -d "${ROOTFS_DIR}/opt/aazhni-setup"
install -m 755 files/* "${ROOTFS_DIR}/opt/aazhni-setup/"
on_chroot <<CHROOT
cd /opt/aazhni-setup && IN_IMAGE_BUILD=1 SUDO_USER=pi sh pi-kiosk-setup.sh
CHROOT
RUN
chmod +x "$STAGE/00-aazhni/01-run.sh"
touch stage2/SKIP_IMAGES stage2/SKIP_NOOBS 2>/dev/null || true
touch "$STAGE/EXPORT_IMAGE"

# 3. Image settings: user pi, desktop autologin, Indian locale and time
cat > config <<CFG
IMG_NAME=aazhni-pi
TARGET_HOSTNAME=aazhni
FIRST_USER_NAME=pi
DISABLE_FIRST_BOOT_USER_RENAME=1
LOCALE_DEFAULT=en_IN.UTF-8
TIMEZONE_DEFAULT=Asia/Kolkata
KEYBOARD_KEYMAP=us
ENABLE_SSH=0
STAGE_LIST="stage0 stage1 stage2 $STAGE"
CFG
echo "Set a password for user pi in the config (FIRST_USER_PASS) before sharing the image."

# 4. Build (docker keeps the host clean)
if command -v docker >/dev/null 2>&1; then
  ./build-docker.sh
else
  ./build.sh
fi
ls -1 deploy/*.img* 2>/dev/null && echo "Flash the image with Raspberry Pi Imager › Use custom."
