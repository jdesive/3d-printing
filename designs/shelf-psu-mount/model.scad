// shelf-psu-mount — see design.md for requirements.
// U-strap that cradles the MeanWell LRS-350-24 under the printer shelf, lying flat.
// Print two. Each strap's legs bolt into the PSU's side M4 holes and its ears screw to the
// shelf, so the PSU hangs on the bolts and the bar under it, not on wood-screw pull-out.
//
// Profile coordinates (in use): x across the PSU, y up (shelf underside at y = 0).
// The profile lies on the bed and is extruded strap_w tall (z = along the PSU's length),
// so every load runs along the layers.
include <../../lib/common.scad>

/* [PSU] */
psu_w      = 115;      // LRS-350 datasheet: 215 × 115 × 30
psu_h      = 30;
side_hole_h = 15;      // side M4 hole height above the PSU's top face (assumed centred)
gap        = 0.5;      // clearance each side / underneath

/* [Strap] */
strap_w    = 20;
leg_t      = 4;        // M4 × 8 into the side hole = 4 mm penetration (datasheet max 5 mm)
bar_t      = 5;
ear_t      = 5;
ear_l      = 18;
fillet     = 5;        // gusset between leg and ear
m4_slot    = 4;        // ± travel of the M4 slot, absorbs the unknown side-hole height
wood_screw_d = 4.5;    // #8 / 4 mm pan- or washer-head wood screw

/* [Hidden] */
in_w  = psu_w + 2 * gap;
in_h  = psu_h + gap;
leg_x = in_w / 2;                         // inner face of each leg
out_x = leg_x + leg_t;

module profile() {
    // legs + bar
    difference() {
        translate([-out_x, -(in_h + bar_t)]) square([2 * out_x, in_h + bar_t]);
        translate([-leg_x, -in_h - EPS]) square([in_w, in_h + 2 * EPS]);
    }
    for (s = [-1, 1]) mirror([s < 0 ? 1 : 0, 0]) {
        // ear against the shelf
        translate([out_x - EPS, -ear_t]) square([ear_l + EPS, ear_t]);
        // 45° gusset under the ear
        translate([out_x - EPS, -ear_t])
            polygon([[0, 0], [fillet, 0], [0, -fillet]]);
    }
}

module strap() {
    difference() {
        linear_extrude(strap_w) profile();
        // wood screw through each ear (vertical in use)
        for (s = [-1, 1])
            translate([s * (out_x + ear_l / 2 + 1), 0, strap_w / 2]) rotate([90, 0, 0])
                cylinder(d = wood_screw_d, h = 3 * ear_t, center = true);
        // M4 slot through each leg into the PSU's side hole (horizontal in use)
        for (s = [-1, 1])
            translate([s * (leg_x + leg_t / 2), 0, strap_w / 2])
                hull() for (dy = [-m4_slot, m4_slot])
                    translate([0, -side_hole_h + dy, 0]) rotate([0, 90, 0])
                        cylinder(d = 4.4, h = leg_t + 2, center = true);
    }
}

strap();
translate([0, -(in_h + bar_t) - 8, 0]) strap();
