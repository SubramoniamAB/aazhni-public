#!/bin/sh
# Make an update folder to put on any web server (or a USB stick for packs).
#
#   sh make-update.sh <release dir> <out dir> <app version> [pack.json ...]
#
#   out/manifest.json        what Aazhni reads first
#   out/bin/aazhni-<os>-<cpu> app binaries, one per device type
#   out/packs/*.json         holiday / festival packs
#
# Upload the whole out folder; set Settings › Updates › address to its URL.
set -e
REL=$1; OUT=$2; VER=$3
[ -n "$VER" ] || { echo "usage: $0 <release dir> <out dir> <app version> [pack.json ...]"; exit 1; }
shift 3
mkdir -p "$OUT/bin" "$OUT/packs"

sum() {
  if command -v sha256sum >/dev/null 2>&1; then sha256sum "$1" | cut -d' ' -f1; else shasum -a 256 "$1" | cut -d' ' -f1; fi
}

# Binary file name -> Aazhni platform key (GOOS-GOARCH)
platform() {
  case "$1" in
    aazhni-linux-armv7) echo linux-arm ;;
    aazhni-windows-amd64.exe) echo windows-amd64 ;;
    aazhni-*) echo "${1#aazhni-}" ;;
  esac
}

# Binaries sit in the release's OS folders (windows/, linux/, …); the same
# file can be in two folders (linux/ and raspberry-pi/), so take each once
BINS=""
for f in $(find "$REL" -type f -name 'aazhni-*-*' ! -name '*.zip' | sort); do
  n=$(basename "$f")
  [ -f "$OUT/bin/$n" ] && continue
  cp "$f" "$OUT/bin/$n"
  BINS="$BINS${BINS:+,}
    \"$(platform "$n")\": { \"name\": \"$n\", \"version\": \"$VER\", \"url\": \"bin/$n\", \"sha256\": \"$(sum "$f")\" }"
done

PACKS=""
for p in "$@"; do
  n=$(basename "$p")
  cp "$p" "$OUT/packs/$n"
  pv=$(sed -n 's/.*"version"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$p" | head -1)
  PACKS="$PACKS${PACKS:+,}
    { \"name\": \"$n\", \"version\": \"$pv\", \"url\": \"packs/$n\", \"sha256\": \"$(sum "$p")\" }"
done

cat > "$OUT/manifest.json" <<JSON
{
  "version": "$VER",
  "notes": "Aazhni $VER",
  "packs": [$PACKS
  ],
  "binaries": {$BINS
  }
}
JSON
echo "Wrote $OUT/manifest.json"
