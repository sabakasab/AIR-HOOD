// Outdoor square wall flange with duct stub
include <common.scad>;

module outdoor_flange() {
    difference() {
        union() {
            square_plate(flange_side, flange_t, flange_hole_d, flange_hole_span);

            // Short stub for pipe / louvers registration
            translate([0, 0, flange_t])
                duct_tube(duct_od, duct_id, 10);

            // Alignment lip for louvers block
            translate([0, 0, flange_t + 8])
                difference() {
                    cylinder(d = duct_od - 0.6, h = 4);
                    translate([0, 0, -0.1])
                        cylinder(d = duct_id + 0.4, h = 4.2);
                }
        }

        // Blind well (no through-hole) — black paint target
        translate([0, 0, -0.1])
            cylinder(d = duct_id - 2, h = flange_t + 0.2);

        // Snap pockets for louvers module
        snap_ring_pockets(r = duct_od / 2 - duct_wall - snap_t - 0.5, z = flange_t + 2);
    }

    // False depth cone (masks flashlight)
    translate([0, 0, flange_t])
        difference() {
            cylinder(d = duct_id - 1.5, h = 4);
            translate([0, 0, 1])
                cylinder(d1 = duct_id - 6, d2 = duct_id - 16, h = 3.1);
        }
}

outdoor_flange();
