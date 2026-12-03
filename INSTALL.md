# How to install Aazhni

<img src="docs/brand/aazhni-mark.png" width="96" alt="Aazhni"> **❤️ Our home. Our lives. One place.**

Aazhni is one program plus a `data` folder. Nothing is installed system-wide on Windows, macOS or Linux PCs: unzip, run, open the screen. On a Raspberry Pi a setup script makes it start full screen at power-on.

The release has one folder per operating system. Each folder is complete on its own: copy or zip just the one you need. The same folders also come as separate zips, `aazhni-1.0.3-<os>.zip`.

```
aazhni-1.0.3/
├── windows/                     Windows 10/11 (64-bit)
│   ├── aazhni-windows-amd64.exe
│   ├── scripts/start-windows.bat
│   └── README.txt
├── macos/                       macOS
│   ├── aazhni-darwin-arm64      Apple silicon (M1…M4)
│   ├── aazhni-darwin-amd64      Intel Mac
│   ├── scripts/start-mac.command
│   └── README.txt
├── linux/                       Ubuntu / Debian PCs, mini PCs, Jetson
│   ├── aazhni-linux-amd64       Intel / AMD 64-bit
│   ├── aazhni-linux-arm64       ARM 64-bit (Jetson, ARM boards)
│   ├── aazhni-linux-armv7       ARM 32-bit
│   ├── scripts/start-linux.sh   start + full screen
│   ├── scripts/pi-kiosk-setup.sh  service + kiosk at boot (any Debian-based Linux)
│   └── README.txt
├── raspberry-pi/                Raspberry Pi 3/4/5
│   ├── aazhni-linux-arm64       64-bit Raspberry Pi OS
│   ├── aazhni-linux-armv7       32-bit Raspberry Pi OS
│   ├── scripts/pi-kiosk-setup.sh  service + kiosk at boot
│   ├── scripts/make-pi-image.sh   build a ready-to-flash card image
│   ├── scripts/start-linux.sh     start without installing
│   └── README.txt
├── android/                     Android phones, tablets, Android TV (Termux)
│   ├── aazhni-android-arm64
│   ├── scripts/start-android.sh
│   ├── INSTALL-TABLET.md
│   └── README.txt
├── update-tools/                for whoever runs an update server (see UPDATE.md)
│   ├── make-update.sh
│   └── manifest.sample.json
├── README.md  INSTALL.md  INSTALL-TABLET.md  UPDATE.md
└── docs/                        screenshots, logo, example update pack
```

Each binary is about 8 MB. Keep the start script in `scripts/` beside the binary: the scripts look one folder up for it.


Once running, Aazhni listens on port **8461** (see [Port](#port) below). The start scripts open the screen by themselves; otherwise open `http://localhost:8461`. From a phone on the same Wi-Fi open `http://<device-ip>:8461` to add songs, photos, notes and events. The first start opens the **setup wizard**.

**First run.** The setup wizard opens. For the home address, tap the address box and type a few letters of your area, street, landmark or pincode, then tap the right suggestion; the pin drops on the map and sets your state, language and home clock. On a tablet, **Use my location** takes the GPS. Office and route addresses (From / To) use the same search. Suggestions need internet; offline, Aazhni offers towns from its own list. Then go through the steps; Weather & traffic has a **Check** button that tests the pincodes and your Maps key.

Your data goes in `data/` beside the program (`/var/lib/aazhni` on a Pi): `data/db/*.json`, `data/media/songs`, `data/media/photos`, `data/packs`. Copy that folder to back up or move to another device.

---

## Downloads and links

| What | Link |
|---|---|
| F-Droid (app store for open-source apps) | https://f-droid.org/ |
| F-Droid app, direct download | https://f-droid.org/F-Droid.apk |
| Termux on F-Droid | https://f-droid.org/packages/com.termux/ |
| Termux:Boot on F-Droid (auto-start add-on) | https://f-droid.org/packages/com.termux.boot/ |
| Termux on GitHub (APK downloads, pick `arm64-v8a`) | https://github.com/termux/termux-app/releases |
| Termux:Boot on GitHub | https://github.com/termux/termux-boot/releases |
| Termux help (wiki) | https://wiki.termux.com/ |
| Android platform tools (`adb`, for Android 12–13 only) | https://developer.android.com/tools/releases/platform-tools |
| Google Chrome for Android (Play Store) | https://play.google.com/store/apps/details?id=com.android.chrome |
| Raspberry Pi Imager and Raspberry Pi OS | https://www.raspberrypi.com/software/ |
| pi-gen (builds the ready-to-flash card image) | https://github.com/RPi-Distro/pi-gen |
| Google Chrome (Windows, macOS, Linux) | https://www.google.com/chrome/ |
| Noto fonts for Indian scripts | https://fonts.google.com/noto |
| Google Cloud console (Maps key) | https://console.cloud.google.com/ |
| Google Maps Platform, getting started | https://developers.google.com/maps/get-started |
| Open-Meteo (weather, no key) | https://open-meteo.com/ |
| Go (only to build from source) | https://go.dev/dl/ |

Tablet step-by-step: [INSTALL-TABLET.md](INSTALL-TABLET.md).

## Before you install

**Every device**

| Need | Why | Notes |
|---|---|---|
| The zip for your device, `aazhni-1.0.3-<os>.zip` (or the full `aazhni-1.0.3.zip`) | The program and scripts | Unzip with the built-in tool on Windows/macOS, or `unzip` on Linux |
| A Chromium-based browser: Chrome, Edge or Chromium | Shows the screens full screen | Firefox and Safari work in a normal window, without kiosk mode |
| About 60 MB free for the full release (10 MB with only your device's binary), plus your songs and photos | Program and `data/` folder | A USB stick or SD card is fine |
| A free TCP port | Aazhni's address | 8461 by default; Aazhni asks for another one or moves on if it is taken |
| Date and time set correctly | Calendar, alarms, festival surprises | Set by hand in Aazhni if the device is offline |

No Go, Python, database, Node or admin rights are needed to run Aazhni on a PC or Mac. Go is needed only to build it from source.

**Per device**

| Device | Before you start |
|---|---|
| Windows 10/11 (64-bit) | Edge is built in. Allow the SmartScreen and firewall prompts on first run. |
| macOS 11+ | Chrome recommended. Allow the app the first time (right-click › Open). |
| Ubuntu / Debian | `sudo apt install chromium-browser fonts-noto-core fonts-noto-ui-core` (or Chromium from snap). |
| Raspberry Pi 3/4/5 | Raspberry Pi OS Bookworm **with desktop** on an 8 GB+ card, a user with `sudo`, Raspberry Pi Imager on a PC. Internet once lets the setup script fetch Chromium and fonts; without it, they must already be on the card. |
| Pi card image (optional) | A Linux PC with internet once, `git`, Docker recommended, about 10 GB free. |
| TV | A Raspberry Pi 4/5 or mini PC with HDMI; HDMI-CEC on the TV for the remote. |
| Android 8+ | Termux from F-Droid; battery set to Unrestricted for Termux. |
| Samsung Galaxy Tab (e.g. S7 FE) | Same as Android; full steps in [INSTALL-TABLET.md](INSTALL-TABLET.md). Or use the tablet as the screen for a Pi or PC. |

**Optional**

| For | You need |
|---|---|
| Weather | Internet (no key) |
| Gold, silver and currency ticker | Internet, to reach `api.gold-api.com` and `open.er-api.com` (no key); offline it keeps the last rates |
| Traffic, live map, 3D home view | Internet and your own Google Maps Platform key with billing enabled (see the end of this guide) |
| Keeping time on a Pi through power cuts | Pi 5 RTC battery, or a DS3231 clock module for Pi 3/4 |
| Phones adding songs and photos | Phone and Aazhni on the same Wi-Fi |
| Online updates | Internet and an update address (see [UPDATE.md](UPDATE.md)) |

## Windows 10 / 11

1. Unzip `aazhni-1.0.3-windows.zip` (or copy the `windows` folder of the full release) to a folder or a USB stick, e.g. `D:\Aazhni`.
2. Double-click `scripts\start-windows.bat`.
   - A black **Aazhni** window opens (that is Aazhni running; minimise it, don't close it), then Edge opens the screen full screen. If the port is taken, that window asks for another one.
   - The first time, Windows SmartScreen may say "Windows protected your PC": choose **More info › Run anyway**. Windows Firewall may ask about network access: allow **Private networks** if phones should reach it; otherwise cancel.
3. Leave kiosk mode with **Alt+F4** (or Settings › Startup & display › Close Aazhni screen). To open in a normal window instead, choose Window there, or run `start-windows.bat --window`. Stop Aazhni by closing the Aazhni window.

Start at login (optional): press **Win+R**, type `shell:startup`, and put a shortcut to `start-windows.bat` there.

Manual start: `aazhni-windows-amd64.exe -data data` opens the screen as saved in Settings › Startup & display (window by default; kiosk only when selected there); add `-open window` or `-open kiosk` to override, or `-open none` to open nothing.

## macOS

1. Unzip `aazhni-1.0.3-macos.zip` (or copy the `macos` folder) to a folder, e.g. `~/Aazhni`.
2. Double-click `scripts/start-mac.command`.
   - If macOS says the file can't be opened: right-click it › **Open** › **Open**. The script removes the download quarantine flag from the Aazhni binary itself.
   - A Terminal window runs Aazhni (keep it open; it asks for a new port there if 8461 is taken), then Chrome opens full screen if installed, otherwise your default browser.
3. Leave full screen with **Cmd+Q** (Chrome) or **Ctrl+Cmd+F**.

Start at login (optional): System Settings › General › Login Items › **+** › choose `start-mac.command`.

## Ubuntu / Debian / other Linux PCs

```sh
unzip aazhni-1.0.3-linux.zip && cd aazhni-1.0.3-linux
sh scripts/start-linux.sh
```

The script picks the right binary (amd64, arm64 or armv7), starts Aazhni and opens Chromium or Chrome as saved in Settings › Startup & display (window by default; `--window` or `--kiosk` on the script overrides it), falling back to your default browser. Install a browser and the Indian fonts once if needed:

```sh
sudo apt install chromium-browser fonts-noto-core fonts-noto-ui-core   # or: sudo snap install chromium
```

To run as a service that starts at boot (any Debian-based mini PC), run `sudo sh scripts/pi-kiosk-setup.sh` from the same folder; see the Pi section below.

## Raspberry Pi 3 / 4 / 5 and Jetson

### Option A: Raspberry Pi OS + setup script (recommended)

1. On any PC, use **[Raspberry Pi Imager](https://www.raspberrypi.com/software/)** to write **Raspberry Pi OS (64-bit) with desktop** (Bookworm) to a microSD card or USB stick. In the Imager settings set the user name (e.g. `pi`), Wi-Fi (optional) and time zone **Asia/Kolkata**.
2. Copy the `raspberry-pi` folder (or unzip `aazhni-1.0.3-raspberry-pi.zip`) to the Pi (USB stick, or `scp`).
3. On the Pi, open a terminal in that folder and run:

   ```sh
   sudo sh scripts/pi-kiosk-setup.sh
   sudo reboot
   ```

   The script:
   - copies the binary to `/opt/aazhni/aazhni` and keeps data in `/var/lib/aazhni`
   - installs Chromium and Noto fonts for every Indian script (skipped if offline)
   - creates the `aazhni` systemd service (starts at boot, restarts on crash)
   - opens Chromium at login as saved in Settings › Startup & display, window by default (labwc on Bookworm, LXDE on older images); the service itself runs with `-open none`
   - runs `apt-get update`, installs chromium and fonts-noto-core, and warns if Malayalam or Tamil fonts are missing
   - gives the service user the app folder, so in-app updates can replace the binary
4. After the reboot the setup wizard appears full screen.

Useful commands: `systemctl status aazhni`, `sudo systemctl restart aazhni`, `journalctl -u aazhni -f`.

32-bit Raspberry Pi OS works too; the script picks `aazhni-linux-armv7`. Jetson (Ubuntu): same script, from the `linux` folder.

**Touchscreens.** The official DSI displays work with no setup. HDMI touchscreens need the USB touch cable as well. 7-inch 1024×600 panels get the compact layout automatically.

**Keeping time offline.** A Pi has no clock battery by default. Pi 5: fit the official RTC battery. Pi 3/4: add a DS3231 module (I²C) and enable it with `dtoverlay=i2c-rtc,ds3231` in `/boot/firmware/config.txt`. Or set the time in Settings › Date & time after each power cut.

### Option B: ready-to-flash image

On a Linux PC (Ubuntu or Debian) with internet once, about 10 GB free and 30–60 minutes:

```sh
sudo sh scripts/make-pi-image.sh          # from the raspberry-pi folder; 64-bit; ARCH=armhf for 32-bit
```

It uses **[pi-gen](https://github.com/RPi-Distro/pi-gen)** (the official Raspberry Pi OS builder) to make `pi-build/pi-gen/deploy/aazhni-pi.img` with Aazhni, Chromium, fonts and the kiosk already set up. Before sharing the image, set a password for user `pi` (`FIRST_USER_PASS` in the generated `config`). Flash it with Raspberry Pi Imager › **Use custom**.

## TV

A TV's own USB port can't run programs. Use a small box on HDMI:

- **Raspberry Pi 4/5 or a mini PC** + HDMI to the TV: install as above. At 1920×1080 Aazhni uses the TV layout. The TV remote works through **HDMI-CEC** on most TVs (arrow keys move between tiles, OK opens, Back returns, Menu starts the screen saver); a USB air mouse also works.
- **Android / Google TV**: see Android below.

## Android phone, tablet or Android TV (Termux)

Samsung Galaxy Tab and other tablets: step-by-step guide with F-Droid, Termux, kiosk and battery settings in [INSTALL-TABLET.md](INSTALL-TABLET.md).

1. Install **Termux** from [F-Droid](https://f-droid.org/packages/com.termux/) or [GitHub](https://github.com/termux/termux-app/releases) (the Play Store build is outdated).
2. Open Termux once and give it access to the tablet's storage. **Do not skip this**; without it `~/storage/downloads` does not exist and the copy below fails:

   ```sh
   pkg update && pkg upgrade        # answer Y; takes a few minutes
   termux-setup-storage             # tap Allow; creates ~/storage/downloads
   ```

   If no Allow prompt appears: Android Settings › Apps › Termux › Permissions › **Files and media** (or Storage) › Allow, then run `termux-setup-storage` again.
3. From the `android` folder (or `aazhni-1.0.3-android.zip`), put `aazhni-android-arm64` and `scripts/start-android.sh` in the device's **Download** folder (USB cable, Drive, or pen drive), then copy them into Termux and start:

   ```sh
   mkdir -p ~/aazhni/scripts
   cp ~/storage/downloads/aazhni-android-arm64 ~/aazhni/
   cp ~/storage/downloads/start-android.sh ~/aazhni/scripts/
   chmod +x ~/aazhni/aazhni-android-arm64
   cd ~/aazhni && sh scripts/start-android.sh
   ```

4. The browser opens Aazhni (`http://localhost:8461`). Use the browser menu › **Add to Home screen** for a full-screen icon.
5. Settings › Apps › Termux › Battery › **Unrestricted**, so alarms keep ringing with the screen off.

An old Android tablet also makes a good **screen for an Aazhni box elsewhere**: open `http://<pi-ip>:8461` and add it to the home screen.

## Phones on the same Wi-Fi

Any phone or laptop can open `http://<device-ip>:8461` to add songs and photos (they upload into Aazhni), edit the note and to-do, or add events. The Pi script prints the address at the end; on a PC, `ipconfig` (Windows) or `ip addr` (Linux) shows it.

## Port

Aazhni listens on **8461**. It is in a block IANA lists as unassigned (8458–8469), below the ports operating systems hand out for outgoing connections, and away from 8000, 8080 and 8888, which many other programs use.

```
start ─ port saved in Settings? ─ yes ─> use it
            │ no
            └─> 8461
  busy? ─ wait 5 s (a restarting copy may still hold it)
        ─ still busy, started from a window (Windows console, macOS Terminal, Linux terminal, Termux)
              → "Port 8461 is in use. Type another port…"   (Enter = pick a free one)
        ─ still busy, started as a service or by double-click with no window
              → next free of 8462…8469, else any free port
  the port in use is saved and written to data/aazhni.url
```

- **Change it later:** Settings › **Device & port** › type the port › **Save and restart**. Aazhni checks the port is free, restarts on it, and the screen follows. Phone bookmarks need the new port.
- **Fixed by the start command:** `-addr :9090` always wins, is never saved, and locks the Settings field. Use it for scripts or containers.
- **Raspberry Pi:** the kiosk reads `/var/lib/aazhni/aazhni.url` at login, so the screen opens on whatever port Aazhni chose.
- **Firewall:** allow the port on Private networks if phones should reach Aazhni.

## Google Maps key (optional)

Traffic, the live map and the 3D home view need your own Google Maps Platform key. Without one, a sample map and a hint are shown. Steps are in **Help › Google Maps API key**:

1. [console.cloud.google.com](https://console.cloud.google.com/) › new project **Aazhni** › add billing.
2. Enable **Routes API**, **Geocoding API**, **Map Tiles API**, **Maps JavaScript API**.
3. Keys & Credentials › Create API key › restrict it to those four APIs.
4. Paste it in Settings › Weather & traffic.

## Building from source

To change Aazhni or build it yourself, install Go 1.22 or newer (https://go.dev/dl/). Prerequisites, Go install steps for Windows, macOS, Ubuntu and Raspberry Pi, and the development commands are in [README.md › Build from source](README.md#build-from-source-development).

## Uninstall

- Windows / macOS / Linux PC: stop Aazhni and delete the folder (and `data/` with it).
- Raspberry Pi: `sudo systemctl disable --now aazhni && sudo rm -r /opt/aazhni /etc/systemd/system/aazhni.service`. Your data stays in `/var/lib/aazhni` until you delete it.

## Troubleshooting

| Problem | Fix |
|---|---|
| Weather or the ticker says "could not reach the internet" but the browser works | Aazhni itself goes online for weather, drive times and ticker rates. Office and some home networks need a proxy, which the browser knows but Aazhni does not. Add one line to the start script before Aazhni starts. Windows, in `scripts\start-windows.bat`: `set HTTPS_PROXY=http://proxy.example.com:8080`. macOS / Linux / Pi, in the start script or the service: `export HTTPS_PROXY=http://proxy.example.com:8080`. Ask your IT team for the proxy address. Settings › Weather & traffic shows the result after a restart. |
| Traffic: "Turn on Routes API", "key is limited to websites", "billing" | Google Cloud console › APIs & Services: enable **Routes API** (drive times) and **Maps JavaScript API** (map); Credentials › your key › Application restrictions **None** (Aazhni asks Google from the device for drive times); billing must be on (Google's free monthly credit covers a home screen). Setup › Weather & traffic › **Check** tests the key at once. |
| Traffic map stays a sample map after adding a key | Reload the screen once after saving a new key. If Google refuses the key the map says why. |
| Boxes instead of letters | English text uses the Inter font built into Aazhni. Indian scripts use Noto Sans fonts bundled in `web/fonts/indic/` when present, else the device's own fonts: built into Windows 10/11 (Nirmala UI), macOS, Android and ChromeOS. On Linux and the Pi install `fonts-noto-core` (`pi-kiosk-setup.sh` does this), then restart the browser. |
| Port in use | Aazhni asks for another port in its window, or moves to 8462–8469 by itself. Change it later in Settings › Device & port. |
| Phone can't reach the device | Same Wi-Fi? Allow the firewall prompt (Windows: Private network). |
| Wrong time offline | Settings › Date & time › set by hand; fit a clock module on a Pi. |
| No traffic | Check the key and that Routes API is enabled; Offline mode must be off. |
| Blank screen on a Pi after boot | `journalctl -u aazhni -f`; check `chromium-browser` is installed. |
