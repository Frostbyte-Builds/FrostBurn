# FrostBurn

Firmware and a 3D-printable case for **FrostBurn**, a cyber pet and control
panel for the HellzGate C5 wardriving rig, running on the "Cheap Yellow
Display" (ESP32-2432S028R). An unofficial companion for the HellzGate by Hellz.

![FrostBurn case](case/render/assembly-front.png)

## The pet

![The pet screen during a run](pet/pet-screen.png)

The pet levels up on every new device the gate finds, and its mood follows
the rig: excited when the airwaves are busy, sick when a node goes down,
hungry when the card fills up, sleepy when nothing's running.

**Six styles**, picked in settings. The warden is the default:

![The six pet styles: warden, gate, classic, flame, pixel and bat](pet/pet-styles-warden.png)

**The warden and the gate** freeze over while things are calm and catch fire
as new devices pour in. Hold the pet for a quick ice-to-fire demo:

![The warden going from ice to fire and back](pet/warden-ice-to-fire.gif)

**Nine moods**:

![The nine moods: offline, sleepy, recovering, sick, hungry, lost, bored, happy and excited](pet/warden-moods.png)

**It reacts to the drive**: a "!" for the first find after a dry spell, a
double take at a burst, a flinch when a node drops and relief when it's back.
It streaks along on the highway, fidgets at red lights and dozes when you
park. It remembers its records (best run, fastest finds, longest run) and
chats a little, with no line twice in a row.

**It catches what the gate finds.** During a run, every new device drifts in
and the warden catches it, in one of fifteen ways it switches between every
8 to 12 minutes (or the plain "!" reaction): zapping it with its antenna and
eating it, slurping it in, slicing it with its scythe, skewering a stack on
its antenna, pulling it into the dark of its hood, keeping spirits in a
lantern, a frost web, a summoning circle, a shadow hand, a crystal ball,
little portals, a bubbling cauldron, icicles on its antenna (moths round a
flame when it's on fire), a spellbook of runes, or an hourglass that shatters
when it's full. Wi-Fi finds are green, Bluetooth blue and 5 GHz white. On a
quiet road it takes its time and chews; in a busy town it goes wild.

![Four of the ways it catches: zap and eat, skewer, lantern and portals](pet/warden-catching.gif)

![Cauldron, icicles, spellbook and hourglass](pet/warden-catching-more.gif)

When the gate drops out, it waves its antenna around looking for it, then
sighs.

**It has a life of its own** when the gate is off: awake by day, asleep at
night, dreaming of past drives in a thought bubble. The warden fills the time
with hobbies, from ice fishing for signals to building a snowman, skating,
stargazing and a campfire. Each can end a few ways, with rare moments like a
golden fish or a wish on a shooting star, and its favourite comes up more.
Tap it mid-hobby and it drops what it's doing to look at you.

![The warden's hobbies](pet/warden-hobbies.gif)

**The warden grows** as it levels up: runes, a staff band, horns, a longer
antenna and an orbiting mote.

![The warden at levels 1, 10, 20, 35, 50 and 75](pet/warden-growing.png)

**Themes**: terminal (green), frost, ember and void, in settings. The warden
matches: ember wears the HellzGate's black and red and keeps it smouldering,
void gives it a purple cloak.

![The four themes](pet/themes-ember-red.png)

CYDs come with different screen panels. If colours look washed out or tinted,
try the other looks in **settings → screen colours**.

## Collection and challenges

![Weekly challenges, badge tracks, the collection and the HUD](pet/collection.png)

The pet keeps a collection of everything the gate has seen: open, hidden and
WEP networks, WPA3, 5 GHz, Bluetooth, the loudest and faintest signals, and
the funniest network names.

**Badges never run out.** There are 27 badge tracks, and each one keeps
levelling up with a new goal every time (1, 2, 5, 10, 20, 50... times its
start), with medals going from bronze through gold to ice, fire, void and
beyond.

**Three challenges every week**, fresh each Monday, like "find 25 open
networks" or "catch 10 signal-fish". They give XP, with a bonus for all
three, and get a little harder while you keep a streak going.

## With HellzGate firmware 0.9.8

![Sightings, gate logs, channel coverage and the HellzGate settings](pet/gate-screens.png)

- **Sightings**: a radar of what the gate is hearing, the newest finds next
  to it, and a ticker in the pet's speech bubble (and on the HUD) for open
  networks, WEP relics and funny names. The pet comments on the best ones.
  **Streamer mode** hides network names on screen.
- **Gate logs**: the runs saved on the gate. Tap one to copy it to the
  CYD's SD card over Wi-Fi, no card swapping. Each finished run is copied
  automatically, and when your home Wi-Fi is in range the pet uploads its
  haul to WiGLE, WDGWars and Wardrift by itself. Both can be turned off.
  Copies run at up to about 40 KB a second, depending on the gate's firmware;
  the stop button ends one early.
- **Name your runs**: tap START to name the next run, or hold a run in gate
  logs to rename it. Names are kept on the CYD and used for its copies.
- **Channel coverage**: where the nodes listen on 2.4 and 5 GHz, what they
  found on each channel, and any long gaps. **Save CSV** puts the gate's
  `channel-stats.csv` on the CYD's card, in `/channels`.
- **HellzGate settings**: recording mode (wardriving, which trims repeats,
  or full survey, which keeps every sighting), Wi-Fi or Wi-Fi + Bluetooth,
  auto-start at power-on, the fan, node firmware updates and the gate's
  version (with 1.0, the gate's hotspot name and password too).
- **Pause**: tap the run button to pause or resume; hold it to stop.
- Warnings when the gate's card is full or fails, and nodes that need an
  update.

These are new in FrostBurn 1.1. If something doesn't work with your gate,
please open an issue.

## New in 1.7

With HellzGate firmware 1.0 from 2026-12-27 or later, on the gate and the
nodes. With older firmware these stay hidden.

- **Node temperatures**: each node's chip temperature on its tile and page,
  amber from 60 °C and red from 75 °C. The pet gives a heads-up from 75 °C and
  a red alarm from 85 °C, on the HUD too. °C or °F in
  **menu → settings → temperature**.
- **Automatic fan**, off until you turn it on: the fan comes on when a node
  reaches 60, 65, 70 or 75 °C, and goes off once they're all 8 °C cooler.
  **Hold** the fan button on the pet screen to switch automatic on or off;
  **tap** it to switch the fan by hand. Pick the temperature in
  **menu → hellzgate → automatic fan**.

With any HellzGate firmware that has the feature:

- **Copy progress**: copying a run from the gate shows a bar, the percentage,
  the speed and about how long is left.
- **Share page in pages of 50**: logs are listed newest first, with nothing
  left out. Channel reports have their own page, linked at the top.
- **Fixed: the newest logs could go missing.** With over 64 logs on the card,
  the newest weren't listed or uploaded, and over 80 channel reports hid the
  newest too. Uploads now work from the newest 64 logs.
- **Fixed: downloads from the share page could stall** when the CYD ran short
  of memory.
- **Fixed**: node numbers and names, and the note about nodes that need an
  update.

**Good to know:** HellzGate builds from 2026-12-27 on save a wardriving run's
channel report only when the run is started with that option. FrostBurn doesn't
ask for it yet, so runs started from the CYD won't have one on the gate's card.
Full survey runs still do, or use **Save CSV** on the channels page before you
stop.

## New in 1.6, with HellzGate 1.0

These need HellzGate firmware 1.0. With older gate firmware they stay hidden.

- **Hotspot name and password**: change the gate's hotspot in
  **menu → hellzgate → hotspot name / password** while the gate is linked.
  The CYD saves it on the gate too and follows it when you power-cycle the
  gate, and goes back to the old one if the change never happens. If the gate
  was renamed elsewhere, type the name there with the gate unlinked to change
  only what the CYD looks for (blank name = the default).
- **Node names and scan bands**: in **menu → nodes**, tap a node, then
  **name & band** to name it ("roof", "front left") or set it to auto,
  2.4 GHz or 5 GHz. Saved on the gate, between runs, with the node up.
- **Keep the nodes on**: after stop, the gate may keep the run open while it
  saves what the nodes still hold. The CYD shows **SAVING** until it says
  **all saved: safe to power off**. If the gate won't close the run, it says
  why (a node missing, or the card) so you can fix it and stop again.
- **Report not saved**: if the gate can't save a run's report on its card,
  the pet, panel and HUD warn you and, with auto-copy logs on, the CYD copies
  that run's log to its own card straight away, then says when it's safe.
- **Nodes with older firmware**: nodes behind the gate's firmware are marked
  **old firmware**, and **update N nodes** opens the node update. The pet
  mentions it once, between runs.

These work with any HellzGate firmware:

- **Not recording alarm**: after about 20 s of driving over 10 mph with the
  gate linked and no run going, a full-screen reminder comes up. Hold to start
  a run, or tap **not now** to keep it quiet until the car has been still for
  5 minutes. It needs a GPS fix.
- **HUD finds-a-minute gauge**: the line under the counts fills outwards from
  a boxed number, icy to burning, full at 200 a minute.
- **HUD ice to fire**: frost in the corners when it's quiet; flames, embers
  and a glowing graph when it's busy. The border keeps showing health, and
  any warning switches the effect off.
- **Fewer uploads**: with **safe + thin** log cleaning, several cleaned parts
  go up together, so a big drive takes far fewer uploads. Progress from older
  versions carries on.

## New in 1.5

Four more ways for the warden to catch what the gate finds, for fifteen in
all. These work with any HellzGate firmware.

- **Cauldron**: finds splash into a bubbling pot at its feet; it stirs and
  takes a sip. It boils over in busy areas.
- **Icicles and moths**: while it's icy, finds freeze onto its antenna as
  icicles, and it snaps them off and crunches them. On fire, they circle a
  flame on the antenna tip like moths.
- **Spellbook**: each find becomes a random rune on the page. When six are
  written, the book snaps shut.
- **Hourglass**: finds run down as sand. When it's full, the glass shatters
  and the warden eats the sand.

## New in 1.4

These work with any HellzGate firmware.

- **The warden catches what the gate finds**: eleven catching animations
  (see [The pet](#the-pet)), switching every 8 to 12 minutes during a run,
  with a quiet version and a busy one. The plain "!" reaction is still in
  the mix.
- **A search and a sigh** when the gate disconnects.
- **Channel reports match the right run log**: on the share page, the
  gate's channel reports are now matched to their run log by run number, so
  a run whose log has a custom name still lines up.

## New in 1.3, with HellzGate 9.9.9 Beta

These need the HellzGate 9.9.9 Beta firmware (Master 0.9.8-upload.5) from the
HellzGate web flasher. With older gate firmware they stay hidden, and tapping
a run copies it as before.

- **Gate uploads**: tap a run in gate logs and pick **WDGWars**, **WiGLE**
  or **Wardrift**, or **send to all** to send it to each in turn. The gate
  uploads over your home Wi-Fi by itself, with no copying to the CYD first.
  Save the home Wi-Fi and your keys once on the gate's own page
  (**Settings → Upload destinations**); the CYD never sees them. The gate
  leaves its hotspot while it uploads, and the CYD reconnects and shows the
  result. A run whose result is unknown is never resent from the CYD: check
  the service's history and resend from the gate's page.
- **Scan limit**: how many Wi-Fi results the nodes keep per channel scan
  (96, 128, 192, 256 or all), in the HellzGate settings, while a run is going.
- **The gate's channel reports**: when a run stops, the gate saves a channel
  report on its own card. With the gate's card in the CYD, the share page
  (**settings → Share card over Wi-Fi**) lists them in a table with when each
  was saved, whether it's the final one or a checkpoint, and the run log it
  goes with. They download as `HellzGate_Channel_Scan_<date and time>.csv`.

The menu now has two pages of tiles: swipe, or tap the dots.

## Firmware

In [`firmware/`](firmware) (and the [latest release](../../releases/latest)),
for the two-USB ESP32-2432S028R:

| File | For | Flash at |
|---|---|---|
| `FrostBurn-update.bin` | a CYD already running FrostBurn: keeps the pet's level, Wi-Fi, keys and calibration | `0x10000` |
| `FrostBurn-full.bin` | a new CYD: **erases everything on it** | `0x0` |

```bash
esptool.py --chip esp32 --port PORT write_flash 0x10000 FrostBurn-update.bin
```

```bash
esptool.py --chip esp32 --port PORT write_flash 0x0 FrostBurn-full.bin
```

Replace `PORT` with the CYD's serial port (`COM3` on Windows,
`/dev/cu.wchusbserial…` on a Mac). `SHA256SUMS.txt` has the checksums. On
first boot, tap the centre of each cross to calibrate the touchscreen.

It needs a HellzGate C5 with its hotspot on (stock `hellzgate` / `hellzgate`).
Runs, fan and stats work from gate firmware 0.8.1; the Wi-Fi/BLE switch, node
details and node updates need 0.8.4 or later; sightings, gate logs, channel
coverage, pause, recording mode and auto-start need 0.9.8; gate uploads, the
scan limit and the gate's channel reports need 9.9.9 Beta (Master
0.9.8-upload.5); the hotspot setting, node names and bands, the saving and
report warnings and the older-firmware note need 1.0; node temperatures and the
automatic fan need the 1.0 build from 2026-12-27 or later.

An SD card in the CYD (FAT32) is needed for uploads and for copying runs off
the gate.

## Case

[![FrostBurn case turntable: the boot animation, then the case turning and lifting out of its stand](case/render/frostburn-turntable.gif)](case/render/frostburn-turntable.mp4)

*Click for the full-quality video.*

The gate as a portal between pillars of ice and fire, on a stone stand. The
OpenSCAD source, STL files, print notes and assembly steps are in
[`case/`](case/README.md). Print the fit test first.

## License

The FrostBurn firmware and case design are © Frostbyte-Builds, licensed under
[Creative Commons Attribution 4.0](LICENSE) (CC BY 4.0). You can share, print,
remix and build on them, even commercially, as long as you credit the
original. For example:

> Based on FrostBurn by Frostbyte-Builds
> (https://github.com/Frostbyte-Builds/FrostBurn), CC BY 4.0

Put that where people will see it: your README, project page or listing.
Say if you changed anything.

The firmware includes open-source libraries under their own licenses; see
[`firmware/THIRD-PARTY.md`](firmware/THIRD-PARTY.md).
