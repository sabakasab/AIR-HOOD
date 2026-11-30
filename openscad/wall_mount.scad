// Indoor wall mount — flat plate only (battery/RF live inside motor_bay)
include <common.scad>;

module wall_mount() {
    difference() {
        union() {
            square_plate(mount_plate, mount_plate_t, mount_hole_d, mount_hole_spacing);

            translate([0, 0, mount_plate_t])
                duct_tube(duct_od, duct_id, mount_ring_h);

            // Bay registration lip
            translate([0, 0, mount_plate_t])
                difference() {
                    cylinder(d = bay_od - 0.4, h = 4);
                    translate([0, 0, -0.1])
                        cylinder(d = duct_od + 0.4, h = 4.2);
                }
        }

        // Shallow false well (black paint) — no through-hole
        translate([0, 0, -0.1])
            cylinder(d = duct_id - 4, h = mount_plate_t + mount_ring_h + 0.2);

        snap_ring_pockets(
            r = bay_od / 2 - bay_wall - snap_t - 0.5,
            z = mount_plate_t + 1
        );
    }

    translate([0, 0, mount_plate_t])
        difference() {
            cylinder(d = duct_id - 3.5, h = 3);
            translate([0, 0, 0.8])
                cylinder(d1 = duct_id - 8, d2 = duct_id - 14, h = 2.3);
        }
}

wall_mount();
