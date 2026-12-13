// FrostBurn case: a Hellzgate for the CYD (ESP32-2432S028R) on its own.
// Case design 3, "pillars and braziers": the screen is the portal, framed by
// two carved pillars under a lintel and keystone, an ice brazier on the left
// pillar and a fire brazier on the right. The gate stands on stone steps.
//
// Parts (set `part`, or use the `make` script to export them all):
//   "shell"    the gate front, printed face down (front on the bed)
//   "back"     back plate, printed outer face down
//   "stand"    the stone steps, printed on its bottom
//   "fit_test" a thin slice of the shell around the board, to check the
//              screen window, holes, USB and SD before the full print
//   "assembly" everything in place, for looking at
//
// Coordinates while modelling: X right, Y up, as you look at the screen;
// Z toward you. Z = 0 is the case's back face. The board's centre is X=Y=0.
//
// Hardware: 4 x M3 heat-set inserts (M3 x 5.7 x 4.6 mm, 4.0 mm hole) in the
// shell, 4 x M3 x 16 mm socket or button head screws through the back plate.

part = "assembly";
$fn = 48;

/* ---------------- the CYD (maker's drawing: 86 x 50, holes 78 x 42) ------ */
pcb_w = 86;   pcb_h = 50;   pcb_t = 1.6;
hole_dx = 39; hole_dy = 21; hole_d = 3.2;
lcd_w = 69.4;                         // the LCD module, centred on the board
aa_w = 57.6;  aa_h = 43.2;            // active (lit) area
lcd_stack = 4.8;                      // LCD + touch + tape: board front to glass front. CHECK with the fit test
back_clear = 9;                       // room behind the board for the ESP32 module and connectors
// connectors, as you look at the screen (USB on the right, SD on the bottom)
usb_y = -2;     usb_w = 13; usb_hgt = 9;  // tunnel for the USB-C plug's overmould, measured off a photo of
                                          // the two-USB board: just below the middle of the right edge
sd_x  = 5.6;    sd_w = 15;  sd_hgt = 5;
// easier access: the plug goes into an alcove in the pillar's side, so it only
// has to pass through the last few mm of wall; the card sits in a finger recess
alc_w = 22;  alc_hgt = 15;  alc_wall = 4.5;   // alcove size; wall left between it and the board
sd_rec_w = 22; sd_rec_hgt = 13; sd_rec_d = 2; // recess round the SD slot in the bottom face

/* ---------------- case -------------------------------------------------- */
clr = 0.5;                            // around the board
wall = 3;
bezel = 3;                            // front face thickness = how deep the portal sits
back_t = 3;
win_m = 1.2;                          // window margin past the active area
win_dx = 0; win_dy = 0;               // nudge the window if the lit area is off-centre
win_r = 1.5;
rabbet = 1.2;                         // ledge the back plate sits in
fit = 0.2;                            // back plate clearance in the rabbet

ins_d = 4.0;  ins_l = 5.7;            // heat-set insert hole
boss_d = 7.5;
screw_d = 3.4; head_d = 6.2; head_cb = 1.5;

cav_w = pcb_w + 2 * clr;  cav_h = pcb_h + 2 * clr;
body_w = cav_w + 2 * wall; body_h = cav_h + 2 * wall;
z_pcb_back = back_t + back_clear;
z_pcb_front = z_pcb_back + pcb_t;
z_glass = z_pcb_front + lcd_stack;
depth = z_glass + bezel;              // overall depth of the gate
win_w = aa_w + 2 * win_m;  win_h = aa_h + 2 * win_m;

// facade outline
pil_in = body_w / 2;                  // pillars sit against the body's sides
pil_w = 14;
pil_out = pil_in + pil_w;
cap_over = 1.5;                       // capital and plinth overhang the shaft
y_bot = -body_h / 2;                  // the case's bottom
y_top = body_h / 2;
y_cap0 = y_top + 2;  y_cap1 = y_cap0 + 6;
lintel_top = y_cap1;
front_relief = 8;                     // lintel, keystone and braziers only go this deep

engrave = 0.8;
font_title = "Orbitron:style=Black";
font_small = "Share Tech Mono";
use <../tools/splashfont/Orbitron.ttf>
use <../tools/splashfont/ShareTechMono.ttf>

/* ---------------- helpers ----------------------------------------------- */
module rrect(w, h, r) { offset(r) offset(-r) square([w, h], center = true); }
module seg(a, b, w) { hull() { translate(a) circle(d = w, $fn = 12); translate(b) circle(d = w, $fn = 12); } }
module lines(pts, w) { for (i = [0 : len(pts) - 2]) seg(pts[i], pts[i + 1], w); }

// runes, in a 6 x 9 box centred on the origin
module rune(k, w = 1.1) {
  if (k == 0) { lines([[-2, -4.5], [-2, 4.5]], w); lines([[-2, 1.5], [2.5, 4]], w); lines([[-2, -1], [2.5, 1.5]], w); }       // fehu
  if (k == 1) { lines([[0, -4.5], [0, 4.5]], w); lines([[-2.6, 4.5], [0, 1.5], [2.6, 4.5]], w); }                           // algiz
  if (k == 2) { lines([[-2.5, -4.5], [2.5, 1], [0, 4.5], [-2.5, 1], [2.5, -4.5]], w); }                                      // othala
  if (k == 3) { lines([[-2.2, -4.5], [-2.2, 4.5]], w); lines([[2.2, -4.5], [2.2, 4.5]], w); lines([[-2.2, 2], [2.2, -1]], w); } // hagalaz
  if (k == 4) { lines([[0, -4.5], [0, 4.5]], w); lines([[0, 4.5], [2.6, 2]], w); lines([[0, 3.5], [-2.6, 1]], w); }         // ansuz-ish
}

module snowflake(r, w = 0.9) {
  for (a = [0 : 60 : 179]) rotate(a) lines([[-r, 0], [r, 0]], w);
  for (a = [0 : 60 : 359]) rotate(a) { lines([[r * 0.55, 0], [r * 0.8, r * 0.22]], w); lines([[r * 0.55, 0], [r * 0.8, -r * 0.22]], w); }
}

/* ---------------- the facade (2D, front view) --------------------------- */
// shaft of one pillar, x from pil_in outward (right side; mirrored for left)
module pillar2d() {
  translate([pil_in, y_bot]) square([pil_w, y_cap0 - y_bot]);
  translate([pil_in - cap_over, y_cap0]) square([pil_w + 2 * cap_over, y_cap1 - y_cap0]);   // capital
  translate([pil_in - cap_over, y_bot]) square([pil_w + 2 * cap_over, 7]);                   // plinth
}
module body2d() { translate([-body_w / 2, y_bot]) square([body_w, body_h]); }
module lintel2d() {
  translate([-pil_in, y_top]) square([2 * pil_in, lintel_top - y_top]);
  // keystone, wider at the top
  polygon([[-6, lintel_top - 6], [6, lintel_top - 6], [8, lintel_top + 6], [-8, lintel_top + 6]]);
}
bz_cx = pil_in + pil_w / 2;           // brazier centre x (right pillar)
module bowl2d() {
  translate([0, y_cap1]) {
    translate([-2, 0]) square([4, 2.5]);                                 // stem
    polygon([[-4.5, 2.5], [4.5, 2.5], [8.5, 8], [-8.5, 8]]);              // bowl
  }
}
module fire2d() {                     // flames, right brazier
  translate([0, y_cap1 + 8])
    polygon([[-7, 0], [7, 0], [6, 4], [4.5, 8], [5, 13], [2.2, 8.5], [1.5, 12], [0.5, 18], [-1.5, 11],
             [-2.5, 14], [-4, 8], [-5.5, 10.5], [-6.5, 5]]);
}
module ice2d() {                      // ice crystal shards, left brazier
  translate([0, y_cap1 + 8]) {
    polygon([[-2.2, 0], [2.2, 0], [2.2, 12], [0, 17], [-2.2, 12]]);                                     // centre shard
    rotate(22)  polygon([[-1.8, -0.5], [1.8, -0.5], [1.8, 8], [0, 11.5], [-1.8, 8]]);
    rotate(-22) polygon([[-1.8, -0.5], [1.8, -0.5], [1.8, 8], [0, 11.5], [-1.8, 8]]);
    translate([-6, 0]) polygon([[0, 0], [3, 0], [1.5, 5]]);
    translate([3, 0])  polygon([[0, 0], [3, 0], [1.5, 5]]);
  }
}
module facade_full2d() { body2d(); pillar2d(); mirror([1, 0]) pillar2d(); }
module facade_relief2d() {
  lintel2d();
  translate([bz_cx, 0]) { bowl2d(); fire2d(); }
  translate([-bz_cx, 0]) { bowl2d(); ice2d(); }
}

/* ---------------- front engraving (2D) ---------------------------------- */
module window2d() { translate([win_dx, win_dy]) rrect(win_w, win_h, win_r); }
module front_art2d() {
  // portal frame lines round the window
  translate([win_dx, win_dy]) difference() { rrect(win_w + 6, win_h + 4.4, 3); rrect(win_w + 4.4, win_h + 2.8, 2.5); }
  // title on the lintel
  translate([0, (y_top + lintel_top) / 2 - 0.2])
    text("FROSTBURN", size = 4.6, font = font_title, halign = "center", valign = "center", spacing = 1.08);
  translate([0, lintel_top + 0.8]) snowflake(2.6);                        // keystone
  for (s = [-1, 1]) {
    // two flutes and a column of runes on each pillar
    px = s * (pil_in + pil_w / 2);
    for (f = [-1, 1]) translate([px + f * 4.6, y_bot + 8]) square([1.4, y_cap0 - y_bot - 11]);
    for (i = [0 : 3]) translate([px, y_bot + 14 + i * 13]) rune(s < 0 ? i : 4 - i);
    // pillar capitals: a groove
    translate([px - pil_w / 2 - cap_over + 1.5, y_cap0 + 2.4]) square([pil_w + 2 * cap_over - 3, 1.1]);
  }
}

/* ---------------- shell -------------------------------------------------- */
// extrude a shape to height h with a 45 degree bevel round its front edge
bevel = 1.2;
module bevelled(h) {
  linear_extrude(h - bevel) children();
  n = 4;
  for (i = [0 : n - 1]) translate([0, 0, h - bevel + i * bevel / n]) linear_extrude(bevel / n + 0.01) offset(delta = -(i + 1) * bevel / n) children();
}
module boss_positions() { for (sx = [-1, 1], sy = [-1, 1]) translate([sx * hole_dx, sy * hole_dy]) children(); }

module shell() {
  difference() {
    union() {
      bevelled(depth) facade_full2d();
      translate([0, 0, depth - front_relief]) bevelled(front_relief) facade_relief2d();
    }
    // the cavity for the board
    translate([0, 0, -1]) linear_extrude(z_glass + 1) rrect(cav_w, cav_h, 1);
    // rabbet for the back plate
    translate([0, 0, -1]) linear_extrude(back_t + 1) rrect(cav_w + 2 * rabbet, cav_h + 2 * rabbet, 1.5);
    // the window, with a 45 degree chamfer on the front
    translate([0, 0, z_glass - 1]) linear_extrude(bezel + 2) window2d();
    translate([0, 0, depth - 1.5]) hull() {
      linear_extrude(0.01) window2d();
      translate([0, 0, 1.51]) linear_extrude(0.01) offset(1.5) window2d();
    }
    // engraving on the front
    translate([0, 0, depth - engrave]) linear_extrude(engrave + 1) front_art2d();
    // USB: a short tunnel through the wall, then an alcove out through the pillar
    // with a flared mouth
    usb_z = z_pcb_back - 1.7;
    alc_x = cav_w / 2 + alc_wall;
    translate([cav_w / 2 - 1, usb_y, usb_z]) rotate([0, 90, 0]) linear_extrude(alc_wall + 2) rrect(usb_hgt, usb_w, 2);
    translate([alc_x, usb_y, usb_z]) rotate([0, 90, 0]) linear_extrude(pil_out + 5 - alc_x) rrect(alc_hgt, alc_w, 3);
    translate([pil_out - 2, usb_y, usb_z]) rotate([0, 90, 0]) hull() {
      linear_extrude(0.01) rrect(alc_hgt, alc_w, 3);
      translate([0, 0, 2.01]) linear_extrude(0.01) rrect(alc_hgt + 4, alc_w + 4, 4);
    }
    // SD: the slot, inside a finger recess in the bottom face with a bevelled edge
    sd_z = z_pcb_back - 1;
    translate([sd_x, y_bot - 1, sd_z]) rotate([-90, 0, 0]) linear_extrude(wall + 2) rrect(sd_w, sd_hgt, 1.5);
    translate([sd_x, y_bot - 1, sd_z]) rotate([-90, 0, 0]) linear_extrude(sd_rec_d + 1) rrect(sd_rec_w, sd_rec_hgt, 4);
    translate([sd_x, y_bot + 0.01, sd_z]) rotate([90, 0, 0]) hull() {
      linear_extrude(0.01) rrect(sd_rec_w, sd_rec_hgt, 4);
      translate([0, 0, 1.01]) linear_extrude(0.01) rrect(sd_rec_w + 2, sd_rec_hgt + 2, 5);
    }
  }
  // bosses with heat-set inserts, from the inside of the bezel to the board's front
  difference() {
    boss_positions() translate([0, 0, z_pcb_front]) cylinder(d = boss_d, h = z_glass - z_pcb_front + 0.01);
    boss_positions() translate([0, 0, z_pcb_front - 0.01]) cylinder(d = ins_d, h = ins_l + 0.5);
  }
}

/* ---------------- back plate --------------------------------------------- */
module back_plate() {
  pw = cav_w + 2 * rabbet - 2 * fit;  ph = cav_h + 2 * rabbet - 2 * fit;
  difference() {
    union() {
      linear_extrude(back_t) rrect(pw, ph, 1.5 - fit);
      // spacers that press the board against the bosses
      boss_positions() cylinder(d = 6.4, h = z_pcb_back);
    }
    boss_positions() {
      translate([0, 0, -1]) cylinder(d = screw_d, h = z_pcb_back + 2);
      translate([0, 0, -1]) cylinder(d = head_d, h = head_cb + 1);
    }
    // vents in a gate-bar pattern
    for (i = [-3 : 3]) translate([i * 9, 0, -1]) linear_extrude(back_t + 2) rrect(3, 26, 1.4);
    // label
    translate([0, -ph / 2 + 6, -0.01]) mirror([1, 0, 0]) linear_extrude(0.6)
      text("FROSTBURN  by Frostbyte", size = 3.2, font = font_small, halign = "center", valign = "center");
  }
}

/* ---------------- stand (stone steps) ------------------------------------ */
tilt = 10;                            // the gate leans back this much
step_h = 7;
// width, front edge, back edge (Y) of each tier, bottom to top; the lower tiers
// run on behind the gate too, so pressing the touchscreen can't tip it back
steps = [[156, -66, 26], [144, -50, 13], [134, -36, 0]];
pocket_y = -20;                       // where the gate stands
pocket = 4;
foot_w = 2 * (pil_out + cap_over);    // the gate's footprint
module stand() {
  difference() {
    union() for (i = [0 : 2]) translate([-steps[i][0] / 2, steps[i][1], i * step_h])
      cube([steps[i][0], steps[i][2] - steps[i][1], step_h + 0.01]);
    // under the SD slot, open to the back: swap the card with the gate in place
    translate([sd_x - 13, pocket_y - 6, 2]) cube([26, 80, 40]);
    // pocket the gate sits in, tilted back
    translate([0, pocket_y, 3 * step_h]) rotate([-tilt, 0, 0])
      translate([-(foot_w + 0.8) / 2, -(depth + 0.8) / 2, -pocket]) cube([foot_w + 0.8, depth + 0.8, pocket + 20]);
    // engraving on the risers
    translate([0, steps[1][1] + engrave, step_h + step_h / 2]) rotate([90, 0, 0])
      linear_extrude(engrave + 1) text("by Frostbyte", size = 4, font = font_small, halign = "center", valign = "center");
    for (s = [-1, 1]) translate([s * 50, steps[0][1] + engrave, step_h / 2]) rotate([90, 0, 0])
      linear_extrude(engrave + 1) snowflake(2.6);
    // stone joints on the treads
    for (i = [0 : 2]) for (x = [-60 : 20 : 60]) translate([x + (i % 2) * 10, steps[i][1] - 1, (i + 1) * step_h - 0.6])
      cube([0.8, (i < 2 ? steps[i + 1][1] : steps[i][2]) - steps[i][1] + 1, 1]);
  }
}

/* ---------------- fit test ----------------------------------------------- */
// The shell's body (no pillars, lintel or braziers) from the front back to 5 mm
// behind the board: drop the board in face down and check the window, the
// bosses, the USB tunnel and the SD slot before the full print.
module fit_test() {
  // just the body, plus the right pillar so the USB alcove shows
  intersection() {
    shell();
    translate([-body_w / 2 - 0.01, y_bot - 1, z_pcb_back - 5]) cube([body_w / 2 + pil_out + 1, body_h + 2, 50]);
  }
}

/* ---------------- a stand-in board for the assembly view ----------------- */
module cyd() {
  color("gold") translate([0, 0, z_pcb_back]) linear_extrude(pcb_t) difference() {
    rrect(pcb_w, pcb_h, 1.6);
    for (sx = [-1, 1], sy = [-1, 1]) translate([sx * hole_dx, sy * hole_dy]) circle(d = hole_d);
  }
  color([0.08, 0.08, 0.1]) translate([-lcd_w / 2, -pcb_h / 2, z_pcb_front]) cube([lcd_w, pcb_h, lcd_stack]);
  color([0.1, 0.35, 0.6]) translate([-aa_w / 2, -aa_h / 2, z_glass - 0.05]) cube([aa_w, aa_h, 0.1]);
  // USB-C plug
  color([0.1, 0.1, 0.1]) translate([pcb_w / 2 + 2, usb_y, z_pcb_back - 1.7]) rotate([0, 90, 0]) linear_extrude(26) rrect(7, 12, 2.5);
}

/* ---------------- placing parts --------------------------------------- */
module print_shell() { translate([0, 0, depth]) rotate([0, 180, 0]) shell(); }       // front on the bed
module print_back()  { back_plate(); }
module print_fit()   { translate([0, 0, depth]) rotate([0, 180, 0]) fit_test(); }

module assembly() {
  // the gate in the stand
  translate([0, pocket_y, 3 * step_h - pocket]) rotate([-tilt, 0, 0])
    translate([0, depth / 2, 0]) rotate([90, 0, 0]) translate([0, -y_bot, 0]) {
      color([0.42, 0.44, 0.48]) shell();
      color([0.3, 0.3, 0.34]) back_plate();
      cyd();
    }
  color([0.36, 0.37, 0.4]) stand();
}

if (part == "shell") print_shell();
else if (part == "back") print_back();
else if (part == "stand") stand();
else if (part == "fit_test") print_fit();
else assembly();
