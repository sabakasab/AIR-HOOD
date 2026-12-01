// Fixed-angle louvers near the wall — block line of sight into the fake duct.
// Printed with z up; the 42° slabs need no support.
include <common.scad>

module outdoor_louvers() {
    difference() {
        union() {
            // Tube: its bore is the seat for the flange spigot and the pipe ring
            duct_tube(duct_od, duct_id, louver_zone_len);

            // Slabs, clipped 1.2 mm into the wall. They stop short of the
            // flange spigot behind and of the pipe ring in front.
            intersection() {
                translate([0, 0, flange_socket_len + 0.3])
                    cylinder(d = duct_id + 2.4, h = pipe_z_louver - flange_socket_len - 0.3);
                spacing = (duct_id - 4) / (louver_count + 1);
                for (i = [1 : louver_count]) {
                    y = -duct_id / 2 + 2 + i * spacing;
                    translate([0, y, louver_zone_len / 2])
                        rotate([louver_angle, 0, 0])
                            translate([-duct_id / 2 - 2, -louver_t / 2, -louver_zone_len / 2 - 2])
                                // Oversized slab; cylinder intersection trims to circle
                                cube([duct_id + 4, louver_t, louver_zone_len + 8]);
                }
            }
        }

        // Screws into the flange spigot
        radial_hole(
            angles = outdoor_screw_angles,
            r_in = duct_id / 2,
            r_out = duct_od / 2,
            z = flange_socket_len / 2,
            d = screw_clear_d
        );

        // Screws into the pipe rear ring
        radial_hole(
            angles = outdoor_screw_angles,
            r_in = duct_id / 2,
            r_out = duct_od / 2,
            z = louver_zone_len - pipe_seat_len / 2,
            d = screw_clear_d
        );
    }
}

outdoor_louvers();
