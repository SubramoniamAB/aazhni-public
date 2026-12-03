# How updates work

<img src="docs/brand/aazhni-mark.png" width="96" alt="Aazhni"> **❤️ Our home. Our lives. One place.**

Aazhni runs fully offline, so updates are optional. They bring two kinds of files:

| What | File | When you need it |
|---|---|---|
| **Holiday / festival pack** | `*.json`, a few KB | A state publishes next year's holiday list; a festival date needs correcting |
| **App binary** | `aazhni-<os>-<cpu>`, about 8 MB | A new Aazhni version |

Nothing downloads unless the device is **connected** and **Offline mode is off**. Every download is checked against the SHA-256 in the manifest before it is used.

```
                 ┌──────────────── update address (any web server) ───────────────┐
                 │  manifest.json   packs/holidays-2027.json   bin/aazhni-linux-arm64 │
                 └────────────────────────────────────────────────────────────────┘
                            ▲ 1. read manifest      ▲ 2. download + check sha256
                            │                       │
  Settings › Updates ──► aazhni ─────────────────────┘
                            │ 3. packs → data/packs/pack-<version>.json  (live at once)
                            │ 4. binary → aazhni.new beside the program
                            ▼
                     Restart to finish ──► aazhni.new replaces aazhni, old kept as aazhni.old

  No network:  USB stick ──► Settings › Updates › Install update file from USB ──► step 3
```

## Holiday data without any update

Aazhni does not stop working when the year changes:

1. **Checked dates.** 2026 and 2027 festival dates are built in (2027 checked against the Government of India 2027 holiday list and published state dates).
2. **Rules.** Each moving festival has a rule: a tithi in a lunar month (Deepavali = Ashwin Amavasya, evening), a nakshatra in a solar month (Onam = Thiruvonam in Chingam), a solar month day (Vishu = Medam 1), Easter, or the Hijri calendar. Aazhni computes these for any year.
3. **State lists move forward.** Each 2026 holiday row knows how it moves: fixed civil date (Kerala Piravi, 1 Nov), tied to a festival (Thiruvonam), or by rule. Rows a state sets freely each year (e.g. Chapchar Kut) wait for the new list.

Rules can be a day off where a state follows local practice or a tithi changes near sunrise. When a state publishes its official list, an update pack replaces the computed rows for that state and year.

## 1. Online update (device has internet)

1. Settings › **Updates**.
2. **Update address**: the web folder that holds `manifest.json`, e.g. `https://example.com/aazhni`. Tap **Save**.
3. **Check now** shows what is available. **Update now** downloads and installs.
4. Packs are live at once: the calendar and holidays refresh.
5. If a new app version came down, tap **Restart to finish**. On a Pi the service restarts it; on a PC Aazhni starts itself again. Rebooting does the same.

**Update automatically › When connected** checks once a day while the device is online, and installs packs and the new binary. A new binary takes effect at the next restart or reboot.

The status cards show the app version, holiday data version and installed packs, whether the update address can be reached, and the last check time.

## 2. Offline update with a USB stick (holiday packs)

1. On any computer, copy the pack file (e.g. `holidays-2027.json`) to a USB stick.
2. Plug it into the Aazhni device (or use a phone on the same Wi-Fi).
3. Settings › Updates › **Install update file from USB** › pick the file.
4. Aazhni checks that it is an Aazhni pack, saves it in `data/packs/` and refreshes the calendar.

A file that isn't a valid pack is refused with "not an Aazhni update pack".

## 3. Offline app update (new binary by hand)

1. Stop Aazhni (close it on a PC; `sudo systemctl stop aazhni` on a Pi).
2. Replace the binary: on a PC, the `aazhni-…` file in your folder; on a Pi, `/opt/aazhni/aazhni` (`sudo cp aazhni-linux-arm64 /opt/aazhni/aazhni`).
3. Start it again. Your `data/` folder is untouched.

---

## Making your own update server

Any static web host works: a NAS, a home PC (`python3 -m http.server`), GitHub Pages, S3. The folder looks like this:

```
aazhni-updates/
├── manifest.json
├── packs/
│   └── holidays-2027.json
└── bin/
    ├── aazhni-linux-arm64
    ├── aazhni-linux-armv7
    ├── aazhni-linux-amd64
    ├── aazhni-windows-amd64.exe
    ├── aazhni-darwin-arm64
    ├── aazhni-darwin-amd64
    └── aazhni-android-arm64
```

Make it with one command from a release folder. The script collects the binaries from the release's OS folders (`windows/`, `macos/`, `linux/`, `raspberry-pi/`, `android/`):

```sh
sh aazhni-1.0.3/update-tools/make-update.sh aazhni-1.0.3 aazhni-updates 1.0.3 holidays-2027.json
```

The script copies the binaries and packs and writes `manifest.json` with each file's SHA-256. Upload the whole `aazhni-updates` folder, then set its URL as the update address on each device.

### manifest.json

```json
{
  "version": "1.0.3",
  "notes": "2027 state holiday lists; fixes",
  "packs": [
    { "name": "holidays-2027.json", "version": "2027.1", "url": "packs/holidays-2027.json", "sha256": "…" }
  ],
  "binaries": {
    "linux-arm64":   { "name": "aazhni-linux-arm64",       "version": "1.0.3", "url": "bin/aazhni-linux-arm64",       "sha256": "…" },
    "linux-arm":     { "name": "aazhni-linux-armv7",       "version": "1.0.3", "url": "bin/aazhni-linux-armv7",       "sha256": "…" },
    "linux-amd64":   { "name": "aazhni-linux-amd64",       "version": "1.0.3", "url": "bin/aazhni-linux-amd64",       "sha256": "…" },
    "windows-amd64": { "name": "aazhni-windows-amd64.exe", "version": "1.0.3", "url": "bin/aazhni-windows-amd64.exe", "sha256": "…" },
    "darwin-arm64":  { "name": "aazhni-darwin-arm64",      "version": "1.0.3", "url": "bin/aazhni-darwin-arm64",      "sha256": "…" },
    "darwin-amd64":  { "name": "aazhni-darwin-amd64",      "version": "1.0.3", "url": "bin/aazhni-darwin-amd64",      "sha256": "…" },
    "android-arm64": { "name": "aazhni-android-arm64",     "version": "1.0.3", "url": "bin/aazhni-android-arm64",     "sha256": "…" }
  }
}
```

- `version` is the app version. A binary downloads only when it is **newer** than the running one, compared number by number (0.10.0 is newer than 0.9.0). Pre-0.3.0 installs (named Jiggie) update to Aazhni the same way.
- `binaries` keys are the device type Aazhni reports (Settings › Updates and About show it): `linux-arm64`, `linux-arm` (32-bit Pi), `linux-amd64`, `windows-amd64`, `darwin-arm64`, `darwin-amd64`, `android-arm64`. Leave out the ones you don't ship.
- `url` can be relative to the manifest or a full `https://` address.
- Every pack in `packs` is installed each time; installing the same pack version again just overwrites it.
- `sha256` is required. A file with no checksum, or one that doesn't match, is refused.

### Pack file format

```json
{
  "version": "2027.1",
  "year": 2027,
  "holidays": [
    { "state": "KL", "date": "2027-01-02", "name": "Mannam Jayanthi" },
    { "state": "KL", "date": "2027-09-12", "name": "Thiruvonam" }
  ],
  "festivals": [
    { "id": "kl_onam", "group": "KL", "name": "Thiruvonam", "label": "12 Sep", "md": "09-12", "mood": "celebrate",
      "local": "ഓണാശംസകൾ", "greeting": "Happy Onam", "sub": "Pookalam, sadhya and Maveli’s visit",
      "rule": "nak 4 21", "dates": { "2026": "08-26", "2027": "09-12" } }
  ]
}
```

A full example is in `docs/examples/holidays-2027-kl.json`.

| Field | Meaning |
|---|---|
| `version` | Pack version, shown as "Holiday data". Required. Saved as `pack-<version>.json`; a newer pack with the same version replaces it. |
| `year` | The year the holiday rows are for. |
| `holidays` | Official rows: `state` code (KL, TN, MH… as in Settings), ISO `date`, `name`. **All** rows for a state and year are replaced by the pack's rows, so include the state's whole list. |
| `festivals` | Festival entries, matched by `id`; a matching entry is replaced whole, so copy the full entry and change what you need. New ids add new festivals. |
| `dates` | Checked dates per year (`"MM-DD"`); these win over the rule. |
| `rule` | How to compute the date in other years (below). |

### Festival rules

| Rule | Meaning | Example |
|---|---|---|
| `lunar M T H` | Amanta lunar month `M` (0 Chaitra … 11 Phalguna), tithi `T` (1–15 Shukla, 16–30 Krishna; 15 Purnima, 30 Amavasya) prevailing at hour `H` | Deepavali `lunar 6 30 18` |
| `solar S D` | Sidereal sun sign `S` (0 Mesha … 11 Meena); `D` = 0 the sankranti day, 1… day of the solar month | Vishu `solar 0 1` |
| `nak S N [H]` | First day in solar month `S` with nakshatra `N` (0 Ashwini … 26 Revati) at hour `H` (default 6) | Onam `nak 4 21` |
| `easter K` | Easter Sunday + `K` days | Good Friday `easter -2` |
| `hijri M D` | Islamic month `M`, day `D` (tabular; sighting can move it a day) | Id-ul-Fitr `hijri 10 1` |
| `after ID K` | Another festival's date + `K` days | Bhogi `after ap_sankranti -1` |

### Where packs live

`data/packs/` on PCs, `/var/lib/aazhni/packs/` on a Pi. Packs apply in file-name order after the built-in catalog. To undo a pack, stop Aazhni, delete the file, and start again.

## Downloads and links

| What | Link |
|---|---|
| Termux on F-Droid (tablet updates) | https://f-droid.org/packages/com.termux/ |
| Termux on GitHub | https://github.com/termux/termux-app/releases |
| F-Droid | https://f-droid.org/ |
| Raspberry Pi Imager (reflashing a Pi) | https://www.raspberrypi.com/software/ |
| Python (for `python3 -m http.server` as a home update server) | https://www.python.org/downloads/ |
| Go (only to build new versions from source) | https://go.dev/dl/ |

Full list: [INSTALL.md › Downloads and links](INSTALL.md#downloads-and-links).

## Troubleshooting

| Message | Meaning |
|---|---|
| Offline mode | Offline mode is on; turn it off in Settings › Features on / off. |
| No update source set | Enter and save the update address. |
| not connected to a network | The update address can't be reached from this device. |
| download: http 404 | A file named in the manifest isn't on the server at that path. |
| download checksum mismatch | The file changed after the manifest was made: run `make-update.sh` again. |
| manifest has no checksum for this file | Fill in `sha256` (make-update.sh does it). |
| not an Aazhni update pack | The JSON has no `version`, or no `holidays` and no `festivals`. |
| Pi set up before 0.3.0 (when the app was called Jiggie) | An online update keeps working: the new program replaces `/opt/jiggie/jiggie` and keeps `/var/lib/jiggie`. To move to the new names and the port-aware kiosk: `sudo systemctl disable --now jiggie`, `sudo cp -r /var/lib/jiggie /var/lib/aazhni`, then run `pi-kiosk-setup.sh` from 0.3.0. |
| App update doesn't apply on a Pi | Run `pi-kiosk-setup.sh` from 0.2.1 or later once, so the service user owns `/opt/aazhni`. |

## Changes in 1.0.3

- **Startup & display fix**: a fresh install now opens as a normal **Window**, not Kiosk; Kiosk only when selected in Settings › Startup & display. This fixes Aazhni starting full screen (kiosk) on TV, Pi, Linux, Windows and macOS with no easy way back. The saved choice is kept across updates.
- The saved mode now applies on the Android tablet: `start-android.sh` no longer forces `-open window`. On Android the browser has no kiosk switch, so kiosk there means the browser’s Add to Home screen.
- Pi kiosk launcher follows the saved choice (window when nothing is saved).

## Changes in 1.0.2

- Settings › Startup & display (`startMode`, `autoStart`): an update keeps the saved choice; new installs default to kiosk. Check the green fonts chips after updating a Pi.

## Changes in 1.0.0

- **Gold, silver and currency ticker**: a scrolling LED strip on Home (English only) with gold 24K / 22K, silver and chosen currencies in rupees, with the change since the last reading. Bottom (above the bottom bar) or top; units, currencies and speed in Settings › Gold, silver & currency ticker. Needs internet (api.gold-api.com, open.er-api.com); offline it keeps the last rates marked NOT LATEST.
- **Traffic screen**: clear ↻ refresh button and the car on the route keeps moving after a refresh.
- **Keep screen on**: ☀ button on Home and a switch in Settings › Screen saver.
- **Home header**: the family symbol no longer overlaps the second time zone and the buttons.
