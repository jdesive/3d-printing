// Tolerance test — finds the clearance this printer needs for hand-assembled fits.
// Print both parts, then try each peg in each hole. The smallest clearance that
// slides in by hand -> CLEARANCE_SNUG; one that rotates freely -> CLEARANCE_LOOSE.
include <../../lib/common.scad>

/* [Test] */
peg_d      = 10;     // nominal diameter of pegs and holes
steps      = 6;      // number of clearance steps
step_size  = 0.1;    // clearance increment per side
plate_h    = 4;
peg_h      = 8;
pitch      = peg_d + 6;

/* [Hidden] */
label_depth = 0.6;

function clearance(i) = i * step_size;

module label(txt) {
    linear_extrude(label_depth + EPS)
        text(txt, size = 3, halign = "center", valign = "center");
}

module hole_plate() {
    difference() {
        rounded_box([steps * pitch, pitch + 6, plate_h], r = 2);
        for (i = [0 : steps - 1]) {
            x = (i - (steps - 1) / 2) * pitch;
            translate([x, 3, 0]) {
                hole(peg_d, plate_h, clearance(i));
                bottom_chamfer(peg_d + 2 * (HOLE_COMP + clearance(i)));
            }
            translate([x, -pitch / 2, plate_h - label_depth])
                label(str(clearance(i)));
        }
    }
}

module peg_bar() {
    rounded_box([steps * pitch, 10, 2], r = 2);
    for (i = [0 : steps - 1])
        translate([(i - (steps - 1) / 2) * pitch, 0, 0])
            cylinder(d = peg_d, h = 2 + peg_h);
}

hole_plate();
translate([0, -(pitch + 6) / 2 - 10, 0]) peg_bar();
