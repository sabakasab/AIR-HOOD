// Outdoor square wall flange with duct stub and louver spigot
include <common.scad>

spigot_od = duct_id - 2 * fit_slide;
spigot_id = spigot_od - 2 * flange_socket_wall;
stub_id   = spigot_id + 0.4;   // bore steps outward toward the wall

module outdoor_flange() {
    difference() {
        union() {
            square_plate(flange_side, flange_t, flange_hole_d, flange_hole_span);

            // Stub
            translate([0, 0, flange_t - 0.5])
                duct_tube(duct_od, stub_id, flange_stub_h + 0.5);

            // Spigot: louvers slide over it and butt against the stub
            translate([0, 0, flange_t + flange_stub_h - 0.5])
                duct_tube(spigot_od, spigot_id, flange_socket_len + 0.5);

            // Screw pads on the spigot bore: full thread length for the louver screws
            for (a = outdoor_screw_angles)
                rotate([0, 0, a])
                    translate([spigot_id / 2 - flange_pad_t, -boss_w / 2, flange_t + flange_stub_h - 0.5])
                        cube([flange_pad_t + 0.6, boss_w, flange_socket_len + 0.5]);
        }

        // Blind conical well (black paint) — plate stays solid behind it
        translate([0, 0, flange_t - 2])
            cylinder(d1 = duct_id - 16, d2 = stub_id - 0.2, h = 2.1);

        // Through-pilots for the louver screws
        radial_hole(
            angles = outdoor_screw_angles,
            r_in = spigot_id / 2 - flange_pad_t - 0.1,
            r_out = spigot_od / 2 + 0.1,
            z = flange_t + flange_stub_h + flange_socket_len / 2,
            d = screw_pilot_d
        );
    }
}

outdoor_flange();
