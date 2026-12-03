<p align="center"><img src="docs/brand/aazhni-logo-white.png" width="300" alt="Aazhni: Our home. Our lives. One place."></p>

# Aazhni

**❤️ Our home. Our lives. One place.**

**A touch-screen home cockpit for Indian families.** One screen on the wall or the table shows the family's day: both states' traditional calendars, festivals and holidays, birthdays and renewals, weather, traffic, to-do, a pinned note, music and photos. It looks and feels like a modern car screen, works in the family's own language, and keeps working with no internet.

Version 1.0.3 · Code name Jiggie · Holiday data 2026.3 (2026 lists, 2027 dates checked, later years by rule)
Made by **Subramoniam AB (SAB)** · subramoniamag@gmail.com

![Aazhni home screen](docs/screenshots/01-home.png)

- [How to install](INSTALL.md): what you need first ([prerequisites](INSTALL.md#before-you-install)), then Windows, macOS, Ubuntu, Raspberry Pi, Android, TV
- [Install on a Samsung Galaxy Tab / Android tablet](INSTALL-TABLET.md)
- [How to update](UPDATE.md): online updates, USB update files, making your own update server

---

## What Aazhni is

Most home dashboards are clocks with weather. Indian homes run on two calendars at once: the Gregorian one for school and office, and the traditional one for festivals, birth stars, Rahu kalam and family rituals. Families from two states (a Kerala home with Tamil grandparents, say) follow both states' months and holidays.

Aazhni puts all of that on one screen:

- It **computes** the traditional calendar on the device (sun and moon positions, Lahiri ayanamsa), so it needs no internet and no yearly data download to know today's tithi, nakshatra or Malayalam/Tamil/Bengali month.
- It **knows every state's holidays** (36 states and union territories) and plays a small **surprise scene** on each festival morning: crackers for Deepavali, a pookalam for Onam, the tricolour for Republic Day, a cake on Amma's birthday.
- It **speaks the family's language**: the state language is always shown, paired with English (default) or Hindi.
- It is **one program**. Copy it to a USB stick or SD card, run it, open the screen. No installer, no database server, no cloud account.

## Screenshots

The home screen is at the top of this page. The About screen:

![About Aazhni](docs/screenshots/06-about.png)

Trips, with the trip page:

![Trips](docs/screenshots/17-trips.png)

Medicines:

![Medicines](docs/screenshots/13-medicines.png)

The gold, silver and currency ticker settings:

![Ticker settings](docs/screenshots/23-ticker-settings.png)

> Indian language translations were written by an AI model, not a native speaker; someone fluent should check them.

The other screenshots are in the **`screenshots`** folder beside the release in `build` (and in `docs/screenshots/` in the source and release). They are 2560×1600, taken on a 1280×800 screen.

| File in `screenshots` | What it shows |
|---|---|
| `01-home.png` | **Home** (with the ticker above the bottom bar, the trip pill and trip rows in Upcoming): today in both states' calendars (Tamil Nadu and Kerala) with ‹ › to step days, tithi, nakshatra, Rahu kalam and Yamagandam, weather for two pincodes, traffic coloured by congestion with a moving car, upcoming birthdays and festivals, pinned note, photo slideshow, to-do, music, the Medicines pill next to Help with today's doses in Upcoming, and the dock with the one-touch Saver |
| `02-calendar.png` | **Calendar**: a month with both states' dates in their own scripts, festivals, holidays and family events; the selected day's panchang |
| `03-holidays.png` | **Holidays · year list**: national and both states' holidays and festivals by month, filterable by state |
| `04-time-zones.png` | **Time zones** (setup): India map with major cities, world map zoomed to cities, home and second clocks |
| `05-photo-slideshow.png` | **Photo slideshow**: only the photos you picked; 5 / 8 / 15 s, previous, pause, next, stop |
| `06-about.png` | **About** (1.0.3): version, holiday data, device, what is inside, minimum system, maker |
| `07-home-location.png` | **Home location** (setup): address search box, Use my location, the pin on the India map and what was found (state, language, calendar) |
| `08-place-search.png` | **Place search**: suggestions while typing an address (here a route's To), Use my location, Use what I typed |
| `09-screen-saver-settings.png` | **Settings › Screen saver**: Start now, the one-touch Saver button, Start by itself (off by default) and the wait time |
| `10-home-tomorrow.png` | **Home, tomorrow**: the calendar tile stepped with › to tomorrow's tithi, nakshatra, Rahu kalam and Yamagandam; Back to today |
| `11-screen-saver.png` | **Screen saver** started from the Saver button; Exit returns to the screen it came from |
| `12-settings-setup.png` | **Settings › Setup**: run the whole guided setup or open one step; each step shows what is saved |
| `13-medicines.png` | **Settings › Medicines**: people, medicine times with days and food, today's doses (tap to mark Taken), the screen saver switch and the privacy note |
| `14-add-medicine-time.png` | **New medicine time**: who, a short label, Morning / Afternoon / Night or an exact time, days, before or after food, how to remind |
| `15-medicine-card.png` | **Medicine card on the screen saver**: Taken, Remind in 10 min, closes by itself and returns Home after 5 minutes |
| `16-medicine-card-tamil.png` | **Medicine card in Tamil**: heading, food and Taken in the state language beside English |
| `17-trips.png` | **Trips**: coming up with countdown, Daily routes, Car care, and the trip page (drive time, Rahu kalam, weather, stays, stops, packing, on the way) |
| `18-trip-wizard.png` | **Plan a trip**: step 2 of 7 with Back and Next |
| `19-car-care.png` | **Car care**: odometer (estimated between readings) and items due by date or kilometres |
| `20-rear-seat.png` | **Rear seat mode**: Photos, Draw and Trip songs, planned arrival, next medicine; hold 2 seconds to exit |
| `21-packing-lists.png` | **Packing lists**: nine ready lists, saved own lists (here Foreign trip) and Other (name it) |
| `22-two-surprises.png` | **Two surprises on one day**: the Next surprise (2 of 2) button in English and the state language, and a dot per surprise |
| `23-ticker-settings.png` | **Settings › Gold, silver & currency ticker**: switch, preview strip, position, gold and silver units, currency chips with flags, speed and notices |
| `24-ticker-top.png` | **Ticker at the top**: the strip under the top bar on Home |
| `25-ticker-offline.png` | **Ticker offline**: last rates kept, red NO INTERNET · NOT LATEST note with the last update time |
| `26-startup.png` | **Startup & display**: Window (the default) or Kiosk, start with the device, restart / close, font status chips |
| `aazhni-logo-white.png` | Logo with tagline on white (`aazhni-mark-white.png`: house mark only) |

`docs/screenshots/` also has the other screens at 1280×800: Reminders, To-do, Weather, Photos, Music, Clock, festival and birthday surprises, screen saver, Settings (features, updates, port), setup (states, time zones), Help, the 7-inch layout (1024×600) and the TV layout (1920×1080).

## Features

**Calendar and festivals**
- Traditional calendar for every state: solar months (Malayalam/Kollavarsham, Tamil, Bengali/Odia/Assamese/Punjabi) or lunar months (amanta, purnimanta), tithi, paksha, nakshatra, Rahu kalam, Yamagandam (also called Yamakandam).
- My state plus an optional second state, side by side in one calendar. Each state's line is in its own language (Tamil for Tamil Nadu, Malayalam for Kerala, Kannada, Telugu, Marathi, Gujarati, Odia, Assamese, Punjabi, Bengali, Hindi) with English beside it.
- Menus follow my state's language with English, or with Hindi if chosen. Hindi-speaking states get Hindi with English.
- Several surprises on one day: the home state's own first, other chosen states next, national and all-India last. A 🎉 button on Home (beside Medicines) shows all day and replays them; Next surprise (2 of 3) and dots move between scenes.
- 126 festival scenes: national days, all-India festivals, and every state's own festivals.
- Official holiday lists for 2026 (347 rows). 2027 dates are checked against the Government of India 2027 list (DoPT, July 2026) and published Kerala dates. Later years are computed by rule (tithi, nakshatra, solar month, Easter, Hijri) until the state publishes its list, which then arrives as an update.

**Family**
- Events: birthday, anniversary, renewal (insurance, pension life certificate), exam, appointment. Repeat once, yearly, monthly, weekly, or yearly **by birth star** (e.g. Pooyam in Chingam).
- Reminders days ahead, an alarm at the event time, and an alert banner with a chime.
- To-do with due dates (overdue items glow), pinned note (tap to edit, trash to delete), whiteboard for finger or stylus.
- The Home calendar tile steps through days with ‹ › (or tap a day of the week) to see tithi, nakshatra, Rahu kalam and Yamagandam for tomorrow or any day; Back to today returns, and it returns by itself after 2 minutes.
- **Holidays · year list**: every national and state holiday and festival for your states, by month, for any year (Calendar › Holidays · year list).
- Keep only names and dates here. Never store ID, policy, card or account numbers.

**Medicines**
- **Settings › Medicines** (no extra dock button). Add people (Amma, Appa, Paati…), then medicine times for each: a short label, one or more of Early morning 6:30, Morning 8:00, Afternoon 1:30, Evening 6:00, Night 9:30 or an exact time, the days, an optional end date, before / after / with food.
- Once any medicine time exists, a **Medicines pill** appears at the top right next to Help on every Home layout (7-inch, standard, TV) and opens the tracker; a dot means a dose is due within 30 minutes or was missed. Today's remaining doses lead Home's Upcoming list; a dose not marked Taken shows as Missed? for 3 hours.
- Reminders: chime + banner at the time, or silent. With **Show medicine time on the screen saver** switched on (off by default), a dose can bring up the screen saver **5 minutes before** or **at the time** with a card (Taken, Remind in 10 min); the card closes and Home returns after 5 minutes. A dose marked Taken does not ring again.
- Reminders still ring when alarms are switched off.
- In the family's language: every medicine word is shown in the state language beside English (Malayalam, Tamil, Hindi, Kannada, Telugu, Marathi, Gujarati, Bengali, Punjabi, Odia and Assamese; others show English): the Medicines page, every day / Mon–Fri / day names, times of day, before / after / with food, reminder choices, the add / edit forms, Taken, and the whole screen saver card (heading, time and minutes left, food, Taken, Remind in 10 min, Home comes back).
- The person and label also appear in the family's script on the card and the Medicines list (e.g. பாட்டி · தினசரி மாத்திரை). Quick names (Amma, Appa, Achan, Paati, Thatha, Ammachi, Me) and common labels (Daily tablet, Morning tablet, Night tablet, After lunch, Eye drops) are written automatically; others are typed in the optional "Name in …" / "Label in …" boxes.
- **Privacy**: to protect the family's privacy, Aazhni does not track patients or medicines. It keeps only the names shown on screen, a short label you choose and the times; no medicine names, doses, illnesses, doctors or prescriptions. "Taken" is kept for today only, with no history. Everything stays on the device and is never sent online. It is a reminder, not medical advice.

**Home**
- Weather for two **6-digit pincodes**: current conditions and 5 days. The pincode is found with OpenStreetMap Nominatim, then India Post's pincode directory, then a built-in postal-region table; the forecast comes from Open-Meteo. All free, no key needed.
- Live traffic and drive times from Google Maps (your own key; a sample map shows until you add one). The route is coloured like Google Maps (green clear, orange slow, red jam) with a small car driving along it; ↻ refreshes.
- Live 3D view of your home in setup (Google Maps 3D, with a key).
- Two time zones with flags, picked on an **India map** (major cities as dots) or a **zoomable world map** (one dot per country; zoom in or tap a country for its cities).
- Family symbol (Om, Cross, Crescent, Ik Onkar, or a deity photo you choose from the device) at the top left, centre or right. A photo is cropped into the same fixed round slot as the symbols, on every layout.
- Colours per tile; default Tesla white.
- 12-hour or 24-hour time (Settings › Date & time), used everywhere: clocks, screen saver, alarms, reminders, Rahu kalam / Yamagandam and medicine times.

**Media**
- Songs and photos you add from a USB drive, a network folder (NAS / home PC share) or a phone on the same Wi-Fi. They are copied into Aazhni and play offline.
- Playlists, playing order (arrows), shuffle (never the same song twice in a row), repeat, volume, fade, quiet hours. New songs always go into My songs too; **From My songs** adds existing songs to another playlist; **Delete playlist**; ✕ in My songs deletes a song from Aazhni after asking (elsewhere it only leaves that playlist). Missing or broken songs are skipped.
- **Photos** screen: pick the photos you want, then **Play slideshow** (5, 8 or 15 seconds each).
- Theme packs for the screen saver: e.g. Onam songs with Onam photos and a message.
- **Screen saver in one touch**: the **Saver** button at the end of the bottom bar on every screen starts it at once (nothing is locked; Exit returns to where you were). Starting by itself is off unless you switch it on in Settings › Screen saver, with a wait of 1 minute to 1 hour, or any number of minutes.

**Finding places**
- Every address (home, office, route From / To) is a search box: type a few letters of the area, street, landmark or a pincode and pick from the suggestions (India only, nearest to home first). **Use my location** takes the tablet's GPS. Home and saved places are one tap. Offline, it offers towns from Aazhni's own list.

**Trip planner**
- **Trips** sits in the dock in place of Traffic (Daily routes, the same drive times and map, is inside Trips; switching Trips off in Features brings Traffic back). Plan a trip in seven steps with Back / Next: where and when, who is going, stays, route and stops, packing, car and music, check and save. A pencil on any card edits just that step; Copy trip reuses a past trip with new dates.
- The trip page shows drive time and distance (Google Maps, your key) with Open in Google Maps, Rahu kalam and Yamagandam on the leave day (a note, never a block), a rain warning for trip days, stays, stops, a packing list to tick, and on the way: medicines of the people going with Taken, the trip playlist and car care that is due.
- **Packing lists**: nine ready lists with items in the state language beside English — Hill station, Beach, Temple visit, Family visit, Day trip, Wedding / function (formal wear, jewellery box, gifts, iron…), Long train or bus journey (blanket, food, tickets printout…), Travelling with a baby (diapers, baby food, wipes, extra clothes…), Pilgrimage (irumudi / traditional dress, offerings, cash, bag for slippers…). **Other (name it)** makes your own list (e.g. Foreign trip, Official trip), saved by name for later trips. Untick or add items freely; ID documents are a tick item only, never numbers.
- Reminders as banners with a chime and in Upcoming: 7 days before (stays or packing open), 2 days before (car check, rain, car care), the evening before, one hour before leaving, check-in day and the coming-back day. Home shows a "Munnar in 3 days" pill when a trip is within 14 days.
- **Car care**: service, insurance renewal, PUC, tyre pressure, tyre change, battery, other; due by date, by kilometres or whichever comes first, with kilometres estimated from the odometer readings you type in.
- **Rear seat mode**: full-screen Photos, Draw and Trip songs for children, planned arrival and the next medicine; hold 2 seconds to leave.
- Trip words are shown in 11 state languages beside English. Only names, places, dates, times and kilometres are kept, on the device: never ID, passport, licence, registration, policy or card numbers.

**Moving around**
- **Settings › Setup** (first item) runs the guided first-day setup again, whole or one step at a time; each step shows what is saved now.
- Keyboard or TV remote: **Esc / Back** goes Home from any screen (or closes a form, or leaves the screen saver); **M / Menu** starts the screen saver.
- The same dock on every screen: Home, Calendar, Reminders, To-do, Clock, Weather, Trips, Photos, Music, Settings (Traffic when Trips is off). Buttons for switched-off features drop out. Tile titles on Home (Today ›, Weather ›…) open their screens.

**Running it**
- Offline mode: no network use at all.
- Features on / off: 16 switches.
- 26 Indian languages offered; labels translated for 19 of them.
- **Startup & display** (Settings › Startup & display): open as a Window or full-screen Kiosk (window by default, kiosk only when selected there; a command-line `-open` wins), start Aazhni when the device starts (Windows, macOS, Linux/Pi), Restart / Close buttons, and a green or red chip for each of the 11 Indian scripts.
- Slots for bundled Noto Sans fonts (not included yet; until added, the device’s own fonts are used) for Malayalam, Tamil, Devanagari, Kannada, Telugu, Gujarati, Bengali, Gurmukhi and Oriya (files go in `web/fonts/indic/`, see its README.txt); without them Aazhni uses the device fonts.
- Port 8461 by default; asks for another if it is taken, and can be changed in Settings › Device & port.
- One binary for Raspberry Pi, Jetson, Linux, Windows, macOS and Android (Termux), including Samsung Galaxy Tab tablets.
- Data in one folder (`data/`): back it up by copying it.

## Changes in 1.0.3

- **Startup & display fix**: Aazhni now opens as a normal **Window** by default; Kiosk (full screen) only when you select it in Settings › Startup & display. Before 1.0.3 a fresh install opened in Kiosk on TV, Pi, Linux, Windows and macOS, with no easy way back except Alt+F4.
- The saved setting now really applies on the Android tablet too: `start-android.sh` no longer forces `-open window`, so the choice made in Settings takes effect from the next start.
- The Raspberry Pi kiosk launcher now also follows the saved choice (window when nothing is saved) instead of falling back to kiosk.
- Window is the safe fallback for an unreadable or unknown saved mode, so the screen can no longer get stuck full screen by accident.

## Changes in 1.0.2

- **Startup & display** in Settings: Window or Kiosk (saved as `startMode`, kiosk by default), start with the device (`autoStart`), Restart Aazhni now, Close Aazhni screen, 11-script font status. Labels follow the home language.
- Start scripts no longer force kiosk: the saved setting applies; `--kiosk` or `--window` on the script, or `-open` on the program, overrides it. The Pi service runs with `-open none` and its kiosk launcher reads the setting.
- Noto Sans font slots for nine Indian scripts (`web/fonts/indic/`); missing files fall back to system fonts.
- `pi-kiosk-setup.sh` runs `apt-get update`, installs chromium and fonts-noto-core, and warns if Malayalam or Tamil fonts are missing.

## Changes in 1.0.1

- Ticker at the bottom now spans the full width above the music player and menu bar.
- Settings › Gold, silver & currency ticker shows the state-language word in the menu.

## Changes in 1.0.0

- **Gold, silver and currency ticker**: a scrolling LED strip on Home (English only) with gold 24K / 22K, silver and chosen currencies in rupees, with the change since the last reading. Bottom (above the bottom bar) or top; units, currencies and speed in Settings › Gold, silver & currency ticker. Needs internet (api.gold-api.com, open.er-api.com); offline it keeps the last rates marked NOT LATEST.
- **Traffic screen**: clear ↻ refresh button and the car on the route keeps moving after a refresh.
- **Keep screen on**: ☀ button on Home and a switch in Settings › Screen saver.
- **Home header**: the family symbol no longer overlaps the second time zone and the buttons.

## Changes in 0.5.5

- Surprises: national and all-India festival lines now come in Hindi, Kannada, Telugu, Marathi, Gujarati, Bengali, Punjabi, Odia and Assamese too, in the home language.

## Changes in 0.5.4

- Surprises: national and all-India festivals now use the home state's language (Malayalam or Tamil), not the second state's; a state's own festival keeps its state's language.

## Changes in 0.5.3

- Home: double-click or double-tap (two taps within 400 ms) the Traffic tile opens the Traffic screen, the quick way in now that Trips has the dock slot. A single tap and the tile's refresh button work as before. Compact 7-inch has a traffic chip, not a tile, so no change there.

## Changes in 0.5.2

- Festivals and holidays on the same day are ordered: the home state's own first, then the other chosen states, then national and all-India. The 6 AM surprise shows the first.
- Surprise screen: when there is more than one surprise today (festivals, holidays, birthdays, anniversaries), a Next surprise (2 of 3) button and a dot per surprise move between their scenes. Exit is unchanged.
- Home: a 🎉 button beside Medicines (all three layouts) shows while today has a surprise, even after it has played, and opens them all. It goes away after midnight. Follows the Festival surprises and Birthday switches.
- Button label in 11 state languages beside English.

## Changes in 0.5.1

- Packing lists: four more ready lists (Wedding / function, Long train or bus journey, Travelling with a baby, Pilgrimage) and Other (name it) for your own named lists, kept for the next trip; all in the state language beside English.

## Changes in 0.5.0

- **Trip planner**: new Trips screen in the dock in place of Traffic (Daily routes moved inside it), a seven-step wizard, trip page with drive time, Rahu kalam and rain notes, stays, stops, packing and medicines on the way, Copy trip, reminders, Home pill and Upcoming rows, **car care** and a **rear seat mode**. New Trips feature switch.
- Trip and car-care words in 11 state languages beside English; the Medicines page notes, empty-page hints, the screen saver switch, Missed? / Taken? and the Home Medicines pill title are now in the state language too.
- Photos can play a slideshow of all photos straight away (used by the rear seat mode); the whiteboard Back button returns to where it was opened from.

## Changes in 0.4.3

- Medicine card and list show the person and label in the state language too (built-in for quick names and common labels; optional typed spelling for others).

## Changes in 0.4.2

- Medicines fully in the state language beside English (11 languages): day words (every day, Mon–Fri, day names), reminder choices, form labels, buttons, and every line of the screen saver card (time and minutes left, food, Remind in 10 min, Home comes back).
- Trip planner: designed (mock-ups in `build\mockups\trip-*.png`), not built.

## Changes in 0.4.1

- Medicines in the family's language: the Medicines page, the add / edit form (times of day, food), the screen saver card (heading, Taken, food), Settings and Help menus. Before, Tamil and other languages showed English only, and Malayalam only in the menu.
- Car edition proposal (replaced in 0.4.2 by the trip planner design).

## Changes in 0.4.0

Since 0.3.x:

- **Medicine tracker**: people, medicine times, food timing, reminders, optional screen saver card 5 minutes before or at the time (closes after 5 minutes), Medicines pill on Home, today's doses in Upcoming, privacy note; no medical details kept.
- **Yamagandam (Yamakandam)** on the Home calendar tile, the TV layout and the Calendar page, next to Rahu kalam.
- **Screen saver**: one-touch **Saver** button in the dock; starting by itself is now off by default and its wait is configurable (Settings › Screen saver); Exit returns to the screen it came from.
- **Setup in Settings** as the first item; run all steps or one.
- **Calendar tile ‹ ›** to see tomorrow / yesterday (Rahu kalam, Yamagandam, events), Back to today.
- **Traffic tile**: route coloured by congestion, moving car, ↻ refresh; double-click or double-tap opens the Traffic screen.
- **Address search everywhere** (home, office, From / To) with suggestions and Use my location; the home map moves to the found place; clearer Weather & traffic check messages.
- **Pinned note** delete; deity photo fits the symbol's fixed slot on every layout.
- **Help**: What's new and Medicines topics; keys and Saver button.
- **Android**: weather and places work in Termux (DNS fix).
- Per-OS folders and zips in `build`; screenshots folder.

Bugs fixed:

- 12-hour setting ignored on the screen saver clock, alarms, reminders, Home's next alarm and Rahu kalam / Yamagandam (now all follow the setting).
- Medicine and other minute checks stopped when alarms were switched off.
- Second time zone showed the USA flag after choosing another country.
- A to-do added on Home is saved through the same path as the To-do screen.
- Settings saved on one screen could be overwritten by Home (deity symbol).
- Reminder lead days crashed when stored as a single number.
- Music: a song missing from My songs stopped the playlist; broken files are now skipped; shuffle could repeat a song; the screen said "drag" though reordering is by arrows; uploads went only to the open playlist; no way to add existing songs to a playlist or delete one.
- Layout: holes when tiles are switched off (7-inch, TV calendar), clipped Help pills, calendar cells and About table; day arrows overlapping text.

## Works offline

| Works with no internet | Needs internet |
|---|---|
| Calendars, panchang, festivals, holidays, surprises, events, alerts, alarms, timer, to-do, notes, whiteboard, your songs and photos, screen saver | Weather, live traffic and maps, automatic time, online updates |

Without internet, set the time once in Settings › Date & time. A Raspberry Pi 3/4 needs a DS3231 clock module to keep time through power cuts; a Pi 5 has a battery socket.

## Minimum system

| Device | Minimum | Comfortable |
|---|---|---|
| Raspberry Pi | Pi 3B, 1 GB, 8 GB card | Pi 4 or 5, 2 GB or more |
| Server only, screen elsewhere | Pi Zero 2 W, 512 MB | Pi 3 or newer; view on a tablet or TV browser |
| PC or Mac | any 64-bit, 2 GB RAM | 4 GB, Chrome or Edge |
| Android | Android 8, 2 GB, Termux | Android 11+, 3 GB |
| Tablet (e.g. Galaxy Tab S7 FE) | Runs Aazhni in Termux, or shows a Pi/PC's Aazhni ([guide](INSTALL-TABLET.md)) | 10"+ in landscape, on charge |
| Screen | 7-inch 1024×600 touch | 10-inch 1280×800 or a TV |
| Storage | 10 MB app + your media | 8 GB+ USB stick or SD card |

The Aazhni program itself uses about 12 MB of memory; the browser showing the screen uses most of the rest.

### Pico 2, ESP32-C3, ESP32-C6?

Not as the main device. These are microcontrollers: about 0.5 MB of RAM, no Linux and no web browser, so they can't run Aazhni or show its screens. The cheapest boards that run the full thing are a Raspberry Pi Zero 2 W (as the server, with the screen on an old tablet or phone) or a Pi 3B with a touchscreen.

They do make good **companion screens**. An ESP32-S3 with a small display, or a Pico 2 W with an e-paper panel, can sit in another room and show the clock, today's tithi, the next event and play the alert chime, reading from an Aazhni box on the same Wi-Fi (`/api/today`). The ESP32-C3 and C6 have less memory and no display interface to speak of, so they suit a chime or LED notifier better than a screen.

## Which folder to use

Each release has one folder per operating system, and one zip per folder for handing out. Give each person only the zip for their device.

| Folder (zip) | For | Binaries inside | Start with |
|---|---|---|---|
| `windows/` (`aazhni-1.0.3-windows.zip`) | Windows 10 / 11, 64-bit PCs and laptops | `aazhni-windows-amd64.exe` | `scripts\start-windows.bat` |
| `macos/` (`aazhni-1.0.3-macos.zip`) | Macs | `aazhni-darwin-arm64` (Apple silicon M1…M4), `aazhni-darwin-amd64` (Intel) | `scripts/start-mac.command` (picks the right one) |
| `linux/` (`aazhni-1.0.3-linux.zip`) | Ubuntu / Debian PCs, mini PCs, Jetson, other ARM Linux boards | `aazhni-linux-amd64` (Intel/AMD), `aazhni-linux-arm64` (ARM 64-bit), `aazhni-linux-armv7` (ARM 32-bit) | `scripts/start-linux.sh`; at boot: `scripts/pi-kiosk-setup.sh` |
| `raspberry-pi/` (`aazhni-1.0.3-raspberry-pi.zip`) | Raspberry Pi 3 / 4 / 5 | `aazhni-linux-arm64` (64-bit Pi OS), `aazhni-linux-armv7` (32-bit Pi OS) | `sudo sh scripts/pi-kiosk-setup.sh`; card image: `scripts/make-pi-image.sh` |
| `android/` (`aazhni-1.0.3-android.zip`) | Android phones, tablets (e.g. Galaxy Tab S7 FE), Android TV, in Termux | `aazhni-android-arm64` | `scripts/start-android.sh` ([tablet guide](INSTALL-TABLET.md)) |
| `update-tools/` | Whoever runs an update server | none (`make-update.sh`, `manifest.sample.json`) | [UPDATE.md](UPDATE.md) |

```
build/
├── screenshots/                   25 screenshots + logo on white, for sharing
├── aazhni-1.0.3/                  full release, all OS folders
│   ├── windows/  macos/  linux/  raspberry-pi/  android/  update-tools/
│   └── README.md  INSTALL.md  INSTALL-TABLET.md  UPDATE.md  docs/
├── aazhni-1.0.3-windows.zip       = windows/       (only this goes to a Windows user)
├── aazhni-1.0.3-macos.zip         = macos/
├── aazhni-1.0.3-linux.zip         = linux/
├── aazhni-1.0.3-raspberry-pi.zip  = raspberry-pi/
├── aazhni-1.0.3-android.zip       = android/
├── aazhni-1.0.3.zip               full release in one zip
└── aazhni-src-1.0.3.zip           source code, for development
```

Each OS folder has a `README.txt` with the start steps. The start scripts live in `scripts/` and expect the binary one folder up, so keep the folder as it is. The Raspberry Pi binaries are the same files as the ARM ones in `linux/`; the Pi folder adds the kiosk and card-image scripts. Full steps for every device: [INSTALL.md](INSTALL.md).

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
| OpenStreetMap Nominatim (pincode lookup) | https://nominatim.org/ |
| Photon (address suggestions while typing, OpenStreetMap data) | https://photon.komoot.io/ |
| India Post pincode API (pincode lookup) | https://api.postalpincode.in/ |
| Go (only to build from source) | https://go.dev/dl/ |

## How it is built

```
  browser (touch screen, TV, phone)
        │  HTTP on localhost:8461 (Settings › Device & port)
        ▼
  aazhni (one Go binary, UI embedded)
   ├─ api        screens, JSON endpoints
   ├─ store      data/db/*.json (atomic writes)
   ├─ media      data/media/songs|photos, USB/network import
   ├─ panchang   sun/moon positions → tithi, nakshatra, months
   ├─ festival   catalog + rules → dates for any year, holidays
   ├─ connect    weather (pincode → Nominatim / India Post → Open-Meteo), traffic (Google Routes)
   └─ update     manifest.json → packs + new binary (online only)
```

## Build from source (development)

Everything needed is in `aazhni-src-<version>.zip`. Aazhni uses only Go's standard library: there are no packages to download.

### Prerequisites

| Need | Version | Why | Link |
|---|---|---|---|
| **Go** | 1.22 or newer (built with 1.24) | Compile, run and test | https://go.dev/dl/ |
| A shell for the scripts | `sh` / `bash` | `scripts/build.sh`, `make-update.sh` | Built into macOS and Linux; on Windows use Git Bash (https://git-scm.com/downloads) or WSL |
| Python 3 (optional) | 3.8+ | Only to rebuild the festival / holiday catalog (`tools/`) | https://www.python.org/downloads/ |
| Chrome, Edge or Chromium | any recent | To see and test the screens | https://www.google.com/chrome/ |
| `zip` (optional) | any | Packing a release | Built into macOS/Linux; Windows: right-click › Compress |

### Install Go

**Windows 10/11**
1. Download the Windows installer (`go<version>.windows-amd64.msi`) from https://go.dev/dl/ and run it. Or, in a terminal: `winget install GoLang.Go`.
2. Close and reopen the terminal, then check: `go version`.

**macOS**
1. Download the macOS installer (`.pkg`; arm64 for Apple silicon, amd64 for Intel) from https://go.dev/dl/ and run it. Or with Homebrew: `brew install go`.
2. Open a new Terminal and check: `go version`.

**Ubuntu / Debian / Raspberry Pi OS**

The distribution's `golang-go` package is often too old (Ubuntu 22.04 ships Go 1.18). Use the official download:

```sh
# Pick the file for your CPU from https://go.dev/dl/:
#   linux-amd64 (PCs), linux-arm64 (Pi 3/4/5 64-bit), linux-armv6l (32-bit Pi OS)
curl -LO https://go.dev/dl/go1.24.0.linux-amd64.tar.gz      # use the latest version shown on go.dev/dl
sudo rm -rf /usr/local/go && sudo tar -C /usr/local -xzf go1.24.0.linux-amd64.tar.gz
echo 'export PATH=$PATH:/usr/local/go/bin' >> ~/.profile && . ~/.profile
go version
```

Or on Ubuntu: `sudo snap install go --classic`.

### Work on Aazhni

```sh
unzip aazhni-src-1.0.3.zip -d aazhni-src && cd aazhni-src
go test ./...                       # calendar, festival dates, port, update tests
go run . -web web -open window      # UI served from disk: edit web/ and reload the browser
sh scripts/build.sh                 # dist/aazhni-<version>/<os>/ folders + dist/aazhni-<version>-<os>.zip
```

- `-web web` reads the screens from the `web/` folder, so HTML/JS changes show on reload. Without it the built-in copy is used.
- Data for development goes in `./data` (delete it to see the setup wizard again).
- Version number: `Version` in `main.go`; the build script takes `VERSION=1.0.3 sh scripts/build.sh`.
- Festival and holiday data: edit `tools/festival_data.py`, `tools/festival_rules.py` or `tools/holidays_2026.txt`, then run `python3 tools/build_catalog.py` and `go test ./internal/festival/`.
- Making an update for devices: see [UPDATE.md](UPDATE.md) (`scripts/make-update.sh`; in a release it is in `update-tools/`).
- Code name: the Go module is `jiggie`; the product and binaries are Aazhni.

## Known gaps

- No Android APK yet; Android runs the same program inside Termux.
- `aazhni-pi.img` is not shipped; `scripts/make-pi-image.sh` builds it on a Linux PC.
- Dates computed by rule for 2028 and later can be a day off on tithi-boundary days, or where states follow local practice; official lists fix them through updates.
- Chapchar Kut, Wangala and Bonalu are set by the state each year and appear once a list arrives. A few regional festivals (Saga Dawa, Hemis, Ladakh Losar, island and rose festivals) are by month only.
- New label translations for Urdu, Nepali, Sanskrit, Konkani, Maithili, Dogri, Sindhi and Kashmiri need native-speaker review. Manipuri, Santali, Mizo, Khasi, Garo and Kokborok labels are English for now.

## Data sources

- Government of India, DoPT holidays for 2027 (O.M. 12/2/2023-JCA, 16.07.2026), via staffnews.in
- State holiday lists 2026: RBI-based lists (greytHR, Upstox, BankBazaar), Kerala and Tamil Nadu government notifications
- Kerala 2027 dates: officeholidays.com; Hindu festivals 2027: calendarlabs.com
- Weather: Open-Meteo; pincode lookup: OpenStreetMap Nominatim, India Post; address search: Photon (komoot) on OpenStreetMap data. Traffic and maps: Google Maps Platform (your key)
