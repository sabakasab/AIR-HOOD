// Fixed-angle louvers near wall — block line of sight into fake duct
include <common.scad>;

module outdoor_louvers() {
    difference() {
        union() {
            // Outer shell
            duct_tube(duct_od, duct_id, louver_zone_len);

            // Louvers clipped to inner bore (no bleed outside the pipe)
            intersection() {
                translate([0, 0, -0.1])
                    cylinder(d = duct_id - 0.4, h = louver_zone_len + 0.2);

                spacing = (duct_id - 4) / (louver_count + 1);
                for (i = [1 : louver_count]) {
                    y = -duct_id / 2 + 2 + i * spacing;
                    translate([0, y, louver_zone_len / 2])
                        rotate([louver_angle, 0, 0])
                            translate([
                                -duct_id / 2 - 2,
                                -louver_t / 2,
                                -louver_zone_len / 2 - 2
                            ])
                                // Oversized slab; cylinder intersection trims to circle
                                cube([duct_id + 4, louver_t, louver_zone_len + 8]);
                }
            }

            // Rear registration to flange lip
            translate([0, 0, -3])
                difference() {
                    cylinder(d = duct_od - 1.2, h = 4);
                    translate([0, 0, -0.1])
                        cylinder(d = duct_id + 0.6, h = 4.2);
                }
        }

        // Front seat for outdoor_pipe
        translate([0, 0, louver_zone_len - 4])
            cylinder(d = duct_od - 1.5, h = 4.2);
    }

    // Male snaps to flange
    snap_ring_hooks(r = duct_od / 2 - duct_wall - snap_t - 1, z = 1);
}

outdoor_louvers();
