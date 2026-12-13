// shelf-pi-mount — see design.md for requirements.
// Plate that screws to the underside of the printer shelf and holds a Raspberry Pi 4B
// hanging below it on four standoffs. Components face the floor; the plate side of the
// Pi is its bare underside.
//
// Coordinates (= print orientation): plate on the bed (z = 0 is the face against the shelf),
// standoffs grow up (in use they point down). Pi board origin at its corner, x along 85 mm.
include <../../lib/common.scad>

/* [Raspberry Pi 4B] */
pi_l      = 85;
pi_w      = 56;
pi_holes  = [[3.5, 3.5], [61.5, 3.5], [3.5, 52.5], [61.5, 52.5]];   // M2.5, official drawing
m25_pilot = 2.2;       // self-tapping M2.5 into plastic (use 3.5 for heat-set inserts)

/* [Plate] */
plate_t   = 3;
standoff_d = 6;
standoff_h = 6;        // clearance for the Pi's underside (SD card, solder joints)
tab_l     = 14;        // screw tabs past the short ends
wood_screw_d = 4.5;
slot      = 3;         // ± slot travel on the wood-screw holes, to square the Pi up
window_margin = 9;     // solid rim around the vent cut-out

module plate() {
    difference() {
        translate([-tab_l, 0, 0]) rounded_box([pi_l + 2 * tab_l, pi_w, plate_t], r = 4, center = false);
        // vent / material-saving window under the Pi
        translate([window_margin, window_margin, -EPS])
            linear_extrude(plate_t + 2 * EPS)
                offset(3) offset(-3) square([pi_l - 2 * window_margin, pi_w - 2 * window_margin]);
        // slotted wood-screw holes in the tabs (slots run along y)
        for (x = [-tab_l / 2, pi_l + tab_l / 2], y = [pi_w / 4, 3 * pi_w / 4])
            hull() for (dy = [-slot, slot]) translate([x, y + dy, -EPS])
                cylinder(d = wood_screw_d, h = plate_t + 2 * EPS);
    }
    for (p = pi_holes) translate([p[0], p[1], plate_t - EPS])
        difference() {
            cylinder(d = standoff_d, h = standoff_h + EPS);
            cylinder(d = m25_pilot, h = standoff_h + 1);
        }
}

plate();
