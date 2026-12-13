// shelf-cable-grommet — see design.md for requirements.
// Finishing grommet for the cable hole through the printer shelf, with a slotted cap.
// Coordinates (= print orientation): z = 0 is the visible top face of the flange, printed
// face-down for a smooth finish; the sleeve grows up (in use it points down into the hole).
include <../../lib/common.scad>

/* [Part] */
part = "all"; // [all, grommet, cap]

/* [Hole] */
hole_in  = 1.5;        // hole-saw size in inches: 1.5 or 2
shelf_t  = 19;         // shelf thickness (3/4" board)
fit      = 0.3;        // sleeve undersize vs the hole (diameter); crush ribs take up the rest

/* [Grommet] */
flange_w = 7;          // flange overhang past the hole
flange_t = 2.4;
wall     = 2;
rib_h    = 0.5;        // crush ribs on the sleeve
ribs     = 8;

/* [Cap] */
cap_t    = 1.6;
slot_w   = 16;         // cable slot width; connectors pass through the open centre

/* [Hidden] */
hole_d   = hole_in * 25.4;
sleeve_d = hole_d - fit;
bore_d   = sleeve_d - 2 * wall;
sleeve_l = min(shelf_t - 2, 16);
cbore_d2 = bore_d + wall;               // cap seat: half the wall cut away, half left as a ledge
cap_d    = cbore_d2 - 2 * CLEARANCE_SNUG;

module grommet() {
    difference() {
        union() {
            // flange with a chamfered outer edge (edge is on top in use)
            cylinder(d1 = hole_d + 2 * flange_w - 2, d2 = hole_d + 2 * flange_w, h = 1);
            translate([0, 0, 1 - EPS]) cylinder(d = hole_d + 2 * flange_w, h = flange_t - 1 + EPS);
            // sleeve
            cylinder(d = sleeve_d, h = sleeve_l);
            // crush ribs with a lead-in taper at the tip
            for (i = [0 : ribs - 1]) rotate([0, 0, i * 360 / ribs])
                hull() {
                    translate([sleeve_d / 2 - 1, -0.6, flange_t]) cube([1 + rib_h, 1.2, sleeve_l - flange_t - 3]);
                    translate([sleeve_d / 2 - 1, -0.6, flange_t]) cube([1, 1.2, sleeve_l - flange_t]);
                }
        }
        translate([0, 0, -EPS]) cylinder(d = bore_d, h = sleeve_l + 2 * EPS);
        // cap seat in the top face
        translate([0, 0, -EPS]) cylinder(d = cbore_d2, h = cap_t + EPS);
    }
}

module cap() {
    difference() {
        cylinder(d = cap_d, h = cap_t);
        // slot from the centre to the edge, with a round end at the centre
        hull() {
            translate([0, 0, -EPS]) cylinder(d = slot_w, h = cap_t + 2 * EPS);
            translate([cap_d / 2, -slot_w / 2, -EPS]) cube([EPS, slot_w, cap_t + 2 * EPS]);
        }
    }
}

if (part == "grommet") grommet();
else if (part == "cap") cap();
else if (part == "all") {
    grommet();
    translate([hole_d / 2 + flange_w + cap_d / 2 + 6, 0, 0]) cap();
}
