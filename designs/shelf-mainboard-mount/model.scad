// shelf-mainboard-mount — see design.md for requirements.
// Mount for the Creality 4.2.7 mainboard under the printer shelf, plus a quick hole-check
// template. Hole positions measured with calipers on a 4.2.2 (same layout).
//
// Coordinates (= print orientation): board origin at its bottom-left corner, seen from the
// component side with the stepper connectors along the top edge and the green power terminals
// bottom-left. The plate lies on the bed (z = 0 is the face against the shelf); standoffs grow up.
include <../../lib/common.scad>

/* [Part] */
part = "mount"; // [mount, template, fan_duct, spacers]

/* [Board] */
board_l = 102;         // Creality spec 102 × 70; width measured 70.47
board_w = 70.47;
// Hole centres from the left / bottom edge (calipers, 2026-12-13)
holes = [
    [20.00, 67.0],     // A: top, between X and Y connectors
    [82.46, 67.0],     // B: top, right of E connector
    [ 2.46, 31.5],     // C: left edge, above the fuse
    [34.38, 29.0],     // D: middle, left of the logo
    [97.50,  2.5],     // E: bottom-right corner
];

/* [Mount] */
plate_t    = 3;
standoff_d = 7;
standoff_h = 6;        // clears the through-hole solder joints on the underside
m3_pilot   = 2.6;      // self-tapping M3; 4.0 for heat-set inserts
tab_l      = 14;       // wood-screw tabs past the left and right ends
wood_screw_d = 4.5;
slot       = 3;        // ± slot travel on the wood-screw holes

/* [Driver fan duct] */
// Driver row (heatsinks) estimated from the photo: x 7–76, y 47–57. The duct hangs from
// holes A and B on spacers and spreads a 40 mm fan across all four drivers.
heatsink_h = 6;        // heatsink height above the PCB (estimate; 9 mm spacers dry-fit OK 2026-12-14)
duct_open  = [[4, 44], [79, 58]];   // outlet rectangle under the driver row (x, y)
duct_h     = 14;       // outlet → fan face
duct_wall  = 1.6;
fan        = 40;       // 4010 stock case fan, 32 mm hole spacing
fan_holes  = 32;
arm_w      = 7;
spacer_d   = 6.5;

/* [Template] */
tmpl_t  = 0.6;
pin_d   = 2.8;         // drops into the board's M3 holes if the position is right
pin_h   = 3;

module window() {
    // material-saving cut-out, keeping a solid ring round every standoff
    difference() {
        translate([8, 8]) offset(3) offset(-3) square([board_l - 16, board_w - 16]);
        for (h = holes) translate(h) circle(d = standoff_d + 8);
        // rib tying the mid-board standoff (D) back to the left edge of the plate
        translate([0, holes[3][1] - 4]) square([holes[3][0], 8]);
    }
}

module mount() {
    difference() {
        translate([-tab_l, 0, 0]) rounded_box([board_l + 2 * tab_l, board_w, plate_t], r = 4, center = false);
        translate([0, 0, -EPS]) linear_extrude(plate_t + 2 * EPS) window();
        for (x = [-tab_l / 2, board_l + tab_l / 2], y = [board_w / 4, 3 * board_w / 4])
            hull() for (dy = [-slot, slot]) translate([x, y + dy, -EPS])
                cylinder(d = wood_screw_d, h = plate_t + 2 * EPS);
    }
    for (h = holes) translate([h[0], h[1], plate_t - EPS])
        difference() {
            cylinder(d = standoff_d, h = standoff_h + EPS);
            cylinder(d = m3_pilot, h = standoff_h + 1);
        }
}

// Thin board-sized plate with a pin at each hole: if the spare board drops onto all five
// pins, the positions are right.
module template() {
    linear_extrude(tmpl_t) {
        // board outline
        difference() {
            square([board_l, board_w]);
            translate([3, 3]) square([board_l - 6, board_w - 6]);
        }
        for (h = holes) translate(h) circle(d = 8);
        translate([0, holes[3][1] - 2]) square([holes[3][0], 4]);   // reach the mid-board pin
    }
    for (h = holes) translate([h[0], h[1], tmpl_t - EPS]) cylinder(d = pin_d, h = pin_h);
}

// ---- Driver fan duct -------------------------------------------------------
// Print coordinates: outlet face on the bed (z = 0, faces the PCB in use), fan flange on top.
// In use it hangs heatsink_h + 3 mm below the PCB on two spacers over holes A and B.
spacer_h  = heatsink_h + 3;
// Fan centred under the driver row in x, but shifted toward the board centre in y so it stays
// clear of the motor plugs along the top edge (y > 66).
fan_c     = [(duct_open[0][0] + duct_open[1][0]) / 2, 44];
assert(fan_c[1] + fan / 2 < 66, "fan would sit under the motor connectors");

module duct_shell(grow) {
    hull() {
        translate([duct_open[0][0] - grow, duct_open[0][1] - grow, 0])
            cube([duct_open[1][0] - duct_open[0][0] + 2 * grow, duct_open[1][1] - duct_open[0][1] + 2 * grow, EPS]);
        translate([fan_c[0] - fan / 2 - grow + duct_wall, fan_c[1] - fan / 2 - grow + duct_wall, duct_h])
            cube([fan + 2 * grow - 2 * duct_wall, fan + 2 * grow - 2 * duct_wall, EPS]);
    }
}

module fan_duct() {
    difference() {
        union() {
            duct_shell(duct_wall);
            // fan flange
            translate([fan_c[0] - fan / 2, fan_c[1] - fan / 2, duct_h]) cube([fan, fan, 2.4]);
            // arms out to holes A and B
            for (h = [holes[0], holes[1]]) {
                hull() {
                    translate([h[0], h[1], 0]) cylinder(d = arm_w + 2, h = 3);
                    translate([h[0] - arm_w / 2, duct_open[1][1], 0]) cube([arm_w, EPS, 3]);
                }
            }
        }
        // air path
        translate([0, 0, -EPS]) duct_shell(0);
        translate([fan_c[0], fan_c[1], duct_h - EPS]) cylinder(d = fan - 2, h = 3);
        for (dx = [-1, 1], dy = [-1, 1])
            translate([fan_c[0] + dx * fan_holes / 2, fan_c[1] + dy * fan_holes / 2, duct_h - 1])
                cylinder(d = 3.4, h = 5);
        // board screws through the arms
        for (h = [holes[0], holes[1]]) translate([h[0], h[1], -EPS]) cylinder(d = 3.4, h = 4);
    }
}

// Spacer between the duct arm and the PCB (print 2).
module spacer() {
    difference() {
        cylinder(d = spacer_d, h = spacer_h);
        translate([0, 0, -EPS]) cylinder(d = 3.4, h = spacer_h + 2 * EPS);
    }
}

if (part == "template") template();
else if (part == "spacers") for (i = [0, 1]) translate([i * 12, 0, 0]) spacer();
else if (part == "fan_duct") {
    fan_duct();
    for (i = [0, 1]) translate([board_l + 10, 20 + i * 12, 0]) spacer();
}
else mount();
