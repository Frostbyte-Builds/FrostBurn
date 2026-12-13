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
details and node updates need 0.8.4 or later.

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
