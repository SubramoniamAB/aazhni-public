# Aazhni on a Samsung Galaxy Tab (S7 FE and other Android tablets)

<img src="docs/brand/aazhni-mark.png" width="96" alt="Aazhni"> **❤️ Our home. Our lives. One place.**

A Galaxy Tab S7 FE suits Aazhni well. It has a 64-bit ARM processor, so `aazhni-android-arm64` runs on it. In landscape the browser sees the 12.4" screen as 1280×800, the layout Aazhni's main screens were drawn for. It shipped with Android 11 and updates to Android 14. The steps below also work on other Android 8+ tablets with an ARM 64-bit processor.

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
| Aazhni release (this folder) | `aazhni-android-arm64`, `scripts/start-android.sh` |

There are two ways to use the tablet:

| | Option 1: Aazhni on the tablet | Option 2: tablet as the screen only |
|---|---|---|
| What runs where | Aazhni runs inside Termux on the tablet | Aazhni runs on a Raspberry Pi or PC; the tablet shows it |
| Extra hardware | None | A Pi or PC on the same Wi-Fi |
| Alarms and 6 AM surprises | Only while Android keeps Termux running | Kept by the Pi or PC; they sound on whichever screen is open |
| Setup time | About 20 minutes | About 5 minutes on the tablet |
| Best for | Trying it, or a tablet that stays on charge | A permanent wall or kitchen screen |

---

## Option 1: Aazhni on the tablet (Termux)

```
 Tablet
 ┌─────────────────────────────────────────────┐
 │  Termux ── aazhni-android-arm64 (port 8461) │
 │                    ▲                        │
 │  Chrome / home-screen icon ── localhost     │
 └─────────────────────────────────────────────┘
```

### Step 1: install Termux

Termux is a free Linux terminal app. Use **one** source below. The Play Store version is outdated and does not work with Aazhni's scripts. If any Termux is already installed, uninstall it first; builds from different sources can't be mixed.

**A. From F-Droid (recommended; also offers the Termux:Boot add-on for auto-start)**

1. On the tablet, open Chrome and go to **[f-droid.org](https://f-droid.org/)**. Tap **Download F-Droid** (or open the file directly: [f-droid.org/F-Droid.apk](https://f-droid.org/F-Droid.apk)).
2. Open the downloaded `F-Droid.apk` (Chrome's download bar, or the My Files app › Downloads).
3. Samsung shows "For your security, your phone is not allowed to install unknown apps from this source". Tap **Settings**, switch on **Allow from this source** for Chrome, go back and tap **Install**.
4. Open F-Droid and wait about a minute while it updates its app list (progress shows at the top).
5. Tap the search icon, type **Termux**, open **Termux** and tap **Install** ([Termux on F-Droid](https://f-droid.org/packages/com.termux/)). Allow F-Droid to install apps when asked, the same way as in step 3.
6. Optional, for auto-start (Step 6): also install **Termux:Boot** from F-Droid ([Termux:Boot on F-Droid](https://f-droid.org/packages/com.termux.boot/)).

**B. From Termux's GitHub page**

1. In Chrome go to **[github.com/termux/termux-app/releases](https://github.com/termux/termux-app/releases)** and open the latest release. Termux:Boot is at [github.com/termux/termux-boot/releases](https://github.com/termux/termux-boot/releases).
2. Under **Assets**, download the APK whose name ends in **`arm64-v8a.apk`**. Some release names begin with the version number; that's fine.
3. Open it and allow installing from Chrome, as in A-3.

### Step 2: first run of Termux

Open Termux and type:

```sh
pkg update && pkg upgrade        # answer Y to any questions; takes a few minutes
termux-setup-storage             # tap Allow; creates ~/storage/downloads
```

`termux-setup-storage` is required: it creates `~/storage/downloads`, which Step 3 copies from. Check it worked with `ls ~/storage/downloads`. If no Allow prompt appears, open Android Settings › Apps › Termux › Permissions › **Files and media** › Allow, then run `termux-setup-storage` again.

### Step 3: copy Aazhni to the tablet

From the `android` folder of the release (or `aazhni-1.0.2-android.zip`), you need two files:

- `aazhni-android-arm64`
- `scripts/start-android.sh`

Put both in the tablet's **Download** folder, using any of these:

- **USB cable:** connect the tablet to a PC and allow file transfer on the tablet. Copy the two files into `Tablet › Download`.
- **Google Drive / OneDrive:** upload from the PC, then download on the tablet.
- **USB-C pen drive:** copy with the My Files app.

Then in Termux. Termux can't run programs straight from the Download folder, so this copies them into Termux's own space first:

```sh
mkdir -p ~/aazhni/scripts
cp ~/storage/downloads/aazhni-android-arm64 ~/aazhni/
cp ~/storage/downloads/start-android.sh ~/aazhni/scripts/
chmod +x ~/aazhni/aazhni-android-arm64
```

### Step 4: start Aazhni

```sh
cd ~/aazhni && sh scripts/start-android.sh
```

- Aazhni starts on port **8461** and opens the browser at `http://localhost:8461`. The setup wizard appears on first run. For the home address, tap the address box and type a few letters of your area or the pincode, then pick the suggestion, or tap **Use my location** (allow Location for Chrome when asked).
- Android always opens in a normal browser window; Settings › Startup & display (Window / Kiosk) does not apply here. For full screen use Chrome menu › Add to Home screen. To start at boot, use Termux:Boot (Step 6); the Start-with-device switch only shows these steps on Android.
- If something else uses 8461, Termux asks for another port. Press Enter to let Aazhni pick a free one.
- Your data lives in `~/aazhni/data` inside Termux. Uninstalling Termux deletes it, so back it up first (Step 7).
- To start Aazhni again later, open Termux and run the command again. Step 6 makes it start by itself.

### Step 5: make it a dedicated screen

1. **Full screen:** in Chrome, open the ⋮ menu › **Add to Home screen** › **Install** (or Add). Open Aazhni from that icon; it runs without the address bar.
2. **Landscape:** swipe down the quick panel and turn off **Portrait** (auto-rotate on), then hold the tablet in landscape.
3. **Keep the screen on Aazhni:** Settings › Security and privacy › More security settings › **Pin windows** › on. Open Aazhni, tap the Recents button, tap the Aazhni icon at the top of its card › **Pin this app**. To unpin, hold Back and Recents together.
4. **Screen timeout:** Settings › Display › Screen timeout › **10 minutes**, the longest. For an always-on screen, Settings › Developer options › **Stay awake** keeps it on while charging (enable Developer options as in Step 6b). Aazhni's screen saver starts with one touch on **Saver** in the bottom bar, or by itself if you switch that on in Settings › Screen saver.

### Internet hosts

Aazhni reaches these online hosts when the tablet is connected: `api.gold-api.com` and `open.er-api.com` for the gold, silver and currency ticker (plus the weather, map and update hosts). Offline, the ticker keeps the last rates marked NOT LATEST.

### Keep the screen on

Switch on **Keep screen on while Aazhni is open**: tap the ☀ button next to Medicines on Home, or Settings › Screen saver. The tablet then does not sleep while Aazhni is open in Chrome. Allow it in Chrome if asked. It works in Chrome on Android, Windows, macOS and Linux; if the browser does not support it, Aazhni says so. Aazhni's own screen saver still works.

### Step 6: keep Aazhni running

Android closes background apps to save battery. Without these settings, alarms and the 6 AM festival surprises stop when the screen is off.

**a. Samsung battery settings**

- Settings › Battery › **Background usage limits** › **Never sleeping apps** › **+** › add **Termux** (and Termux:Boot, if installed).
- Settings › Apps › **Termux** › Battery › **Unrestricted**.
- `start-android.sh` also takes a wake lock: Termux's notification shows "wake lock held".

**b. Allow Termux's child processes (Android 12 and later)**

Android 12+ may stop programs that Termux starts, even with the settings above. Check Settings › About tablet › Software information › **Android version**.

First enable Developer options: Settings › About tablet › Software information › tap **Build number** 7 times, then enter your PIN.

- **Android 14 (One UI 6):** Settings › **Developer options** › turn on **Disable child process restrictions**.
- **Android 12 or 13:** there is no switch; run these two commands once from a PC with [Android platform tools](https://developer.android.com/tools/releases/platform-tools) (`adb`) and the tablet connected by USB (Developer options › **USB debugging** on):

  ```sh
  adb shell "/system/bin/device_config set_sync_disabled_for_tests persistent"
  adb shell "/system/bin/device_config put activity_manager max_phantom_processes 2147483647"
  ```

- **Android 11:** nothing needed.

**c. Start automatically after a restart (optional, needs Termux:Boot)**

1. Open **Termux:Boot** once, so Android registers it.
2. In Termux:

   ```sh
   mkdir -p ~/.termux/boot
   cat > ~/.termux/boot/start-aazhni <<'EOF'
   #!/data/data/com.termux/files/usr/bin/sh
   termux-wake-lock
   cd ~/aazhni && exec ./aazhni-android-arm64 -data data
   EOF
   chmod +x ~/.termux/boot/start-aazhni
   ```

3. Restart the tablet. Aazhni starts in the background. Tap the Aazhni home-screen icon to open the screen.

### Step 7: back up and update

- **Back up:** in Termux, `cp -r ~/aazhni/data ~/storage/downloads/aazhni-backup` then copy that folder to a PC. To restore, copy it back to `~/aazhni/data`.
- **Holiday updates without internet:** Settings › Updates › **Install update file from USB**, and pick the `.json` pack from Downloads.
- **Online updates:** Settings › Updates, as on any device (see [UPDATE.md](UPDATE.md)).
- **New app version by hand:** stop Aazhni (swipe Termux away, or press Ctrl+C in Termux), copy the new `aazhni-android-arm64` over the old one as in Step 3, start again. Data is kept.

---

## Option 2: tablet as the screen only

```
 Raspberry Pi / PC  (aazhni, port 8461) ──── home Wi-Fi ──── Galaxy Tab (Chrome)
```

1. Install Aazhni on a Raspberry Pi or PC ([INSTALL.md](INSTALL.md)). Note its address: on a Pi the setup script prints it, e.g. `http://192.168.1.20:8461`.
2. On the tablet, open Chrome at that address, e.g. `http://192.168.1.20:8461`.
3. Chrome ⋮ menu › **Add to Home screen**. Open Aazhni from the icon for a full screen.
4. Pin it and set the screen timeout as in Option 1, Step 5.
5. Give the Pi or PC a fixed address in your Wi-Fi router (DHCP reservation), so the tablet's icon keeps working.

Nothing runs on the tablet, so Android can't close it. Alarm sounds play on the screen that shows Aazhni, so keep the tablet awake (Step 5.4) or also connect a screen and speaker to the Pi.

---

## Troubleshooting

| Problem | Fix |
|---|---|
| "App not installed" for Termux | Another Termux build is installed: uninstall all Termux apps, then install from one source only. |
| `pkg update` fails or hangs | Check Wi-Fi; run `termux-change-repo`, choose a mirror, then `pkg update` again. |
| `Permission denied` running Aazhni | Run it from `~/aazhni`, not from Downloads; then `chmod +x ~/aazhni/aazhni-android-arm64`. |
| `~/storage/downloads` not found | Run `termux-setup-storage` again and tap Allow. |
| Browser doesn't open | Open Chrome at `http://localhost:8461` yourself (or the port Termux printed). |
| Aazhni stops after a while | Step 6a and 6b; on Android 12–13 the `adb` commands are needed. |
| Port changed | Settings › Device & port shows it; update the home-screen icon by opening the new address and adding it again. |
| Weather says it can't reach the internet, though Chrome works | Fixed in 0.3.4: Android has no `/etc/resolv.conf`, so versions up to 0.3.3 couldn't look up any web address from Termux. Copy the new `aazhni-android-arm64` over the old one (Step 7) and start again. Aazhni now uses Termux's DNS settings, or Google / Cloudflare public DNS. |
| Use my location does nothing | Android quick settings › Location on; when Chrome asks, Allow. It works when Aazhni runs on the tablet (localhost), not when the tablet shows a Pi's screen over Wi-Fi. |
| Fonts show boxes | Rare on Samsung; update Chrome from the Play Store. |
