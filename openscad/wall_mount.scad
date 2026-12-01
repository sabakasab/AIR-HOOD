// Indoor wall mount — flat plate with a cup around the motor_bay rear
include <common.scad>;

module wall_mount() {
    difference() {
        union() {
            square_plate(mount_plate, mount_plate_t, mount_hole_d, mount_hole_spacing);

            // Cup: centres the bay rear and carries the bay screws
            translate([0, 0, mount_plate_t])
                duct_tube(
                    2 * (mount_cup_r_in + mount_cup_wall),
                    2 * mount_cup_r_in,
                    mount_lip_h
                );
        }

        // Bay screws through the cup
        radial_hole(
            angles = screw_angles,
            r_in = mount_cup_r_in,
            r_out = mount_cup_r_in + mount_cup_wall,
            z = mount_plate_t + mount_lip_h / 2,
            d = screw_clear_d
        );

        // Blind conical well (black paint) — plate stays solid behind it
        translate([0, 0, mount_plate_t - 2])
            cylinder(d1 = duct_id - 14, d2 = duct_id - 2, h = 2.1);
    }
}

wall_mount();
