// spool-wall-mount — see design.md for requirements.
// Wall arm for one filament spool riding on two 608 bearings, plus a separate PTFE tube guide.
// Print as many as needed and hang them side by side.
//
// Coordinates (= print orientation): z = 0 is the wall face / bed, +z points out from the wall,
// +y is up on the wall. The arm grows straight up off the bed.
include <../../lib/common.scad>

/* [Part] */
part = "all"; // [all, holder, pin, guide, fit]

/* [Spool] */
spool_d       = 200;   // flange diameter
spool_w_max   = 75;    // widest spool to fit between plate and lip
hub_d_min     = 50;    // smallest hub hole the arm must pass through

/* [Bearings: 608] */
brg_d   = 22;
brg_t   = 7;
brg_bore = 8;
brg_proud = 8;         // how far the bearings stand above the arm top
pin_d   = 7.85;        // printed axle; 608 bore is 8.0
pin_seat = 6;          // axle length seated in the arm on each side of the bearing

/* [Arm] */
arm_w   = 30;
arm_h   = 24;
arm_chamfer = 6;     // bottom edges, so the hub clears the arm + lip when loading
lip_h   = 12;          // lip height above the arm top; must exceed brg_proud
lip_t   = 5;

/* [Plate] */
plate_t = 6;
plate_w = 44;
above   = 40;          // plate above the arm top (upper keyhole)

/* [PTFE guide] */
ptfe_od = 4.2;         // 4 mm OD tube, snug
guide_base_t = 5;

/* [Hidden] */
brg_gap   = 1;                                   // slot clearance around the bearing
arm_len   = spool_w_max + 6 + lip_h + lip_t;     // room for the spool, ramp and lip
brg_z     = [plate_t + 12, plate_t + spool_w_max - 10];
axle_y    = brg_proud - brg_d / 2;               // axle centre relative to arm top (y = 0)
hub_cy    = brg_proud - hub_d_min / 2;           // centre of the smallest hub when seated
key_lo    = -arm_h - 22;                          // lower keyhole, under the arm
plate_bot = key_lo - 18;
guide_z   = plate_t + spool_w_max / 2;           // tube sits under the middle of the spool

// Seated: the arm cross-section must sit inside the smallest hub.
function r_from(c, x, y) = sqrt(x * x + (y - c) * (y - c));
assert(max(r_from(hub_cy, arm_w / 2, 0), r_from(hub_cy, arm_w / 2 - arm_chamfer, -arm_h)) < hub_d_min / 2 - 1,
       "arm would rub the hub: raise brg_proud or narrow the arm");
// Loading: the hub has to pass over the arm plus lip.
lip_c = (lip_h - arm_h) / 2;
assert(max(r_from(lip_c, arm_w / 2, lip_h), r_from(lip_c, arm_w / 2 - arm_chamfer, -arm_h)) < hub_d_min / 2 - 0.5,
       "hub cannot pass over the lip: lower lip_h or arm_h");
assert(lip_h > brg_proud + 2, "lip must stand above the bearings to stop the spool");

// Arm cross-section (x, y) with chamfered bottom edges; y = 0 is the arm top.
module arm_profile(top = 0) {
    polygon([[-arm_w / 2, top], [arm_w / 2, top], [arm_w / 2, -arm_h + arm_chamfer],
             [arm_w / 2 - arm_chamfer, -arm_h], [-arm_w / 2 + arm_chamfer, -arm_h],
             [-arm_w / 2, -arm_h + arm_chamfer]]);
}

module bearing_cut(z) {
    slot_bot = axle_y - brg_d / 2 - brg_gap;
    slot_top = brg_proud + 2;
    // bearing slot, open at the top
    translate([-(brg_d / 2 + brg_gap), slot_bot, z - (brg_t + brg_gap) / 2])
        cube([brg_d + 2 * brg_gap, slot_top - slot_bot, brg_t + brg_gap]);
    // axle grooves, open at the top: the pin drops in and the spool's weight holds it down
    hull() {
        translate([0, axle_y, z]) cylinder(d = pin_d + 2 * CLEARANCE_LOOSE, h = brg_t + 2 * pin_seat, center = true);
        translate([0, slot_top, z]) cube([pin_d + 2 * CLEARANCE_LOOSE, EPS, brg_t + 2 * pin_seat], center = true);
    }
}

module holder() {
    lip_z = plate_t + arm_len - lip_t;
    difference() {
        union() {
            // wall plate
            translate([-plate_w / 2, plate_bot, 0])
                rounded_box([plate_w, above - plate_bot, plate_t], r = 4, center = false);
            // arm
            translate([0, 0, plate_t - EPS]) linear_extrude(lip_z - lip_h + EPS) arm_profile();
            // lip at the tip; 45° ramp so it prints without support
            hull() {
                translate([0, 0, lip_z - lip_h]) linear_extrude(EPS) arm_profile();
                translate([0, 0, lip_z]) linear_extrude(lip_t) arm_profile(lip_h);
            }
        }
        for (z = brg_z) bearing_cut(z);
        // keyholes above and below the arm
        for (y = [above - 14, key_lo]) translate([0, y, 0]) keyhole(plate_t);
    }
}

// Separate PTFE tube guide, screwed to the wall below the spool (two countersunk screws).
// The tube runs vertically through the fin, guide_z out from the wall.
module guide() {
    base_w = 20;
    base_l = 46;
    difference() {
        union() {
            rounded_box([base_w, base_l, guide_base_t], r = 3);
            hull() {
                translate([-5, -6, 0]) cube([10, 12, guide_base_t]);
                translate([-5, -6, guide_z - 6]) cube([10, 12, 12]);
            }
        }
        translate([0, 0, guide_z]) rotate([90, 0, 0]) cylinder(d = ptfe_od, h = 20, center = true);
        for (y = [-1, 1]) translate([0, y * (base_l / 2 - 7), 0]) countersunk_hole(4, guide_base_t);
    }
}

module pin() {
    cylinder(d = pin_d, h = brg_t + 2 * pin_seat - 1);
}

// Spool envelope (smallest hub) for checking clearances: render with part = "fit".
module spool_ghost() {
    translate([0, hub_cy, plate_t + 1]) difference() {
        cylinder(d = spool_d, h = spool_w_max);
        translate([0, 0, -1]) cylinder(d = hub_d_min, h = spool_w_max + 2);
    }
}

if (part == "holder") holder();
else if (part == "pin") pin();
else if (part == "guide") guide();
else if (part == "fit") {
    holder(); %spool_ghost();
    for (z = brg_z) translate([0, axle_y, z]) {
        color("silver") difference() {
            cylinder(d = brg_d, h = brg_t, center = true);
            cylinder(d = brg_bore, h = brg_t + 1, center = true);
        }
        color("orange") cylinder(d = pin_d, h = brg_t + 2 * pin_seat - 1, center = true);
    }
}
else if (part == "all") {
    holder();
    for (i = [0, 1]) translate([plate_w / 2 + 12, 20 + i * 15, 0]) pin();
    translate([-plate_w / 2 - 22, 0, 0]) guide();
}
