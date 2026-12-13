// psu-wall-mount — see design.md for requirements.
// Wall bracket for the Ender 3 Pro's MeanWell LRS-350-24 (vertical, terminals down) plus a
// wall-mounted XT60 dock for the 24 V disconnect.
//
// Coordinates: z = 0 is the wall face (and the print bed), +y is up on the wall.
include <../../lib/common.scad>

/* [Part] */
part = "all"; // [all, bracket, xt60_dock]

/* [PSU] */
psu_thick     = 30;    // the PSU face that sits against the bracket (datasheet 30, measured 29.5)
psu_hole_dist = 152;   // spacing of the side mounting holes (measured ~6 in)
psu_hole_slop = 6;     // slot travel each way to absorb measurement error
psu_screw_d   = 4.4;   // fits M3 and M4
psu_head_d    = 8.5;   // counterbore for the screw heads (M4 socket head = 7)
psu_head_h    = 4;

/* [Bracket] */
plate_t     = 7;       // must exceed keyhole recess + 2.5 mm of retaining wall
plate_margin = 22;     // plate length beyond each PSU hole
lip_h       = 5;       // side rails that locate the PSU
lip_t       = 3.2;
psu_gap     = 1;       // total clearance between rails and PSU
wing_w      = 19;      // flange beyond the rails holding the keyholes

/* [Wall screws (drywall anchors)] */
wall_screw_d  = 4.6;   // shank slot width (#8 / 4 mm)
wall_head_d   = 9;     // head clearance
wall_head_h   = 3.5;   // head standoff from the wall (anchor screw left proud)
keyhole_slide = 10;    // travel from entry hole to locked position

/* [XT60 dock] */
xt60_w     = 16.0;     // female XT60 housing (Amass), verify against the part
xt60_h     = 8.2;
xt60_len   = 14;       // depth of the pocket
dock_base_t = 4;

/* [Hidden] */
plate_len = psu_hole_dist + 2 * plate_margin;
rail_in   = (psu_thick + psu_gap) / 2;
plate_w   = 2 * (rail_in + lip_t + wing_w);
key_x     = rail_in + lip_t + wing_w / 2;
key_y     = plate_len / 2 - 18;

// Keyhole for a wall screw: enter at the big hole, slide down so the shank locks in the slot.
// The head sits in a recess on the wall side.
module keyhole() {
    // entry hole, through
    translate([0, -keyhole_slide / 2, -EPS]) cylinder(d = wall_head_d + 1, h = plate_t + 2 * EPS);
    // shank slot, through
    hull() for (y = [-1, 1]) translate([0, y * keyhole_slide / 2, -EPS])
        cylinder(d = wall_screw_d, h = plate_t + 2 * EPS);
    // head recess on the wall side
    hull() for (y = [-1, 1]) translate([0, y * keyhole_slide / 2, -EPS])
        cylinder(d = wall_head_d, h = wall_head_h + EPS);
}

// Slotted hole for a PSU screw, head counterbored on the wall side.
module psu_slot() {
    hull() for (y = [-1, 1]) translate([0, y * psu_hole_slop, -EPS])
        cylinder(d = psu_screw_d, h = plate_t + 2 * EPS);
    hull() for (y = [-1, 1]) translate([0, y * psu_hole_slop, -EPS])
        cylinder(d = psu_head_d, h = psu_head_h + EPS);
}

module bracket() {
    difference() {
        union() {
            rounded_box([plate_w, plate_len, plate_t], r = 4);
            // rails either side of the PSU
            for (s = [-1, 1])
                translate([s * (rail_in + lip_t / 2), 0, plate_t - EPS])
                    rounded_box([lip_t, plate_len, lip_h], r = 1);
        }
        for (y = [-1, 1]) translate([0, y * psu_hole_dist / 2, 0]) psu_slot();
        for (x = [-1, 1], y = [-1, 1]) translate([x * key_x, y * key_y, 0]) keyhole();
    }
}

// Holds the PSU-side female XT60 pointing down; the printer's plug pushes up into it.
// A zip tie through the base clamps the wires above the body so the female can't pull out.
module xt60_dock() {
    body_w = xt60_w + 2 * 3.5;
    body_d = xt60_h + 2 * 3;            // depth off the wall
    body_l = xt60_len + 4;              // along y
    tail   = 16;                        // base above the body for the wire zip tie
    base_w = body_w + 2 * 12;
    base_l = body_l + tail;
    tie_x  = xt60_w / 2 + 1;
    difference() {
        union() {
            translate([0, tail / 2, 0]) rounded_box([base_w, base_l, dock_base_t], r = 3);
            translate([0, 0, dock_base_t - EPS]) rounded_box([body_w, body_l, body_d], r = 2);
        }
        // pocket, open at the bottom (-y)
        translate([0, -body_l / 2 + xt60_len / 2 - EPS, dock_base_t + body_d / 2])
            cube([xt60_w + 2 * CLEARANCE_SNUG, xt60_len + 2 * EPS, xt60_h + 2 * CLEARANCE_SNUG],
                 center = true);
        // wire exit at the top; the housing shoulders on the remaining 2 mm rim
        translate([0, body_l / 2 - 2, dock_base_t + body_d / 2])
            cube([xt60_w - 4, 4 + 2 * EPS, xt60_h - 2], center = true);
        // zip-tie slots through the base, joined by a groove on the wall side
        translate([0, body_l / 2 + tail / 2, 0]) {
            for (s = [-1, 1]) translate([s * tie_x, 0, dock_base_t / 2])
                cube([2.2, 5, dock_base_t + 2 * EPS], center = true);
            translate([0, 0, 0.75]) cube([2 * tie_x + 2.2, 5, 1.5 + 2 * EPS], center = true);
        }
        // two countersunk wall screws
        for (s = [-1, 1]) translate([s * (body_w / 2 + 6), tail / 2, 0])
            countersunk_hole(4, dock_base_t);
    }
}

// Modelled in print orientation: the wall face on z = 0 sits on the bed.
if (part == "bracket") bracket();
else if (part == "xt60_dock") xt60_dock();
else {
    bracket();
    translate([plate_w / 2 + 35, 0, 0]) xt60_dock();
}
