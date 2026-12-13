# FrostBurn case

Case design 3, "pillars and braziers": a Hellzgate for the CYD
(ESP32-2432S028R) on its own. The screen is the portal, framed by two carved
pillars under a lintel with "FROSTBURN" and a keystone. There's an ice brazier
on the left pillar and a fire brazier on the right. The gate leans back 10° in
a set of stone steps. It's about 124 × 91 × 21 mm, and 156 × 92 mm on the steps.

Source: `frostburn_case.scad` (OpenSCAD). Renders are in `render/`.

## Print first: the fit test

`stl/frostburn-fit_test.stl` is just the gate's body: the front, the walls and
the screw bosses, without the pillars, lintel or braziers. Drop the CYD in
face down and check:

1. **Screen window:** the lit area fills the window with only a thin black
   border. If it's off-centre, set `win_dx` / `win_dy`.
2. **Board depth:** the board rests on the four bosses with the glass just
   touching the inside of the front. If the glass hits first, raise
   `lcd_stack`; if there's a gap, lower it.
3. **USB:** a USB-C plug goes into the alcove in the right pillar's side and
   through the last 4.5 mm of wall to the socket. The tunnel is set from a photo of the two-USB board (the USB-C sits
   just below the middle of the right edge); nudge `usb_y` if it's off.
4. **SD:** the card goes in and out through the slot in the bottom, and its
   end sits in the finger recess so you can push it to release it.

The maker's drawing gives the board outline and holes (86 × 50 mm, holes
78 × 42 mm apart). The LCD stack height and the connector positions are
estimates, which is what the fit test is for.

## Parts

| Part | File | Print |
|---|---|---|
| Gate front | `stl/frostburn-shell.stl` | Face down, as exported. No supports needed: the USB alcove and SD recess bridge at most 22 mm. |
| Back plate | `stl/frostburn-back.stl` | Outer face down, as exported. |
| Steps | `stl/frostburn-stand.stl` | On its bottom, as exported. |

## Hardware

- 4 × M3 heat-set inserts (M3 × 5.7 × 4.6 mm, 4.0 mm hole), pressed into the
  bosses inside the gate front
- 4 × M3 × 16 mm socket or button head screws

## Assembly

1. Press the inserts into the four bosses.
2. Lay the CYD face down in the gate front, its holes over the bosses, with the
   USB toward the tunnel in the right pillar.
3. Put the back plate in. Its four spacers press the board onto the bosses.
4. Screw through the back plate and the board into the inserts.
5. Stand the gate in the steps. It just sits in the pocket. A channel through
   the back of the steps runs under the SD slot, so you can swap the card from
   behind without lifting the gate out.

The CYD's RGB LED (the boot's braziers) is behind the back plate. Only a
little glow shows through the vents.

## Changing it

Every size is a named variable at the top of `frostburn_case.scad`. To
export a part:

```
openscad -D 'part="shell"' -o stl/frostburn-shell.stl frostburn_case.scad
```

`part` can be `shell`, `back`, `stand`, `fit_test` or `assembly`. Fonts are
Orbitron and Share Tech Mono (SIL OFL), from `../tools/splashfont/`.
