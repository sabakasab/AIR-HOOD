// Indoor motor bay — impeller in front, motor + small battery + RF behind baffle
include <common.scad>;

module battery_cradle() {
    // Pocket for LiPo pouch / 14500 holder behind baffle, -Y side
    z0 = bay_h - baffle_offset - batt_l - 2;
    translate([
        -batt_w / 2,
        -bay_od / 2 + bay_wall + 2,
        max(6, z0)
    ])
        difference() {
            cube([batt_w + 4, batt_t + 4, batt_l + 4]);
            translate([2, 2, 2])
                cube([batt_w, batt_t + 2, batt_l + 1]);
        }
}

module pcb_shelf() {
    // Flat shelf for TP4056 + mini RF RX (+Y side)
    z0 = bay_h - baffle_offset - 28;
    translate([
        -28,
        bay_od / 2 - bay_wall - 14,
        max(6, z0)
    ])
        cube([56, 12, 2]);
}

module motor_bay() {
    difference() {
        union() {
            difference() {
                cylinder(d = bay_od, h = bay_h);
                translate([0, 0, -0.1])
                    cylinder(d = bay_od - 2 * bay_wall, h = bay_h + 0.2);
            }

            translate([0, 0, bay_h - 3])
                difference() {
                    cylinder(d = bay_od - 1, h = 3);
                    translate([0, 0, -0.1])
                        cylinder(d = duct_id + 1, h = 3.2);
                }

            // Baffle — light block; electronics live behind it
            translate([0, 0, bay_h - baffle_offset])
                difference() {
                    cylinder(d = bay_od - 2 * bay_wall - 0.2, h = baffle_t);
                    translate([0, 0, -0.1])
                        cylinder(d = motor_shaft_d + 2.5, h = baffle_t + 0.2);
                    // Wire pass to motor/LED
                    translate([motor_body_d / 2 + 4, 0, -0.1])
                        cylinder(d = 6, h = baffle_t + 0.2);
                    translate([-motor_body_d / 2 - 4, 0, -0.1])
                        cylinder(d = 5, h = baffle_t + 0.2);
                }

            // Motor posts
            for (sx = [-1, 1]) {
                translate([
                    sx * motor_mount_span / 2,
                    0,
                    bay_h - baffle_offset - motor_body_l + 2
                ])
                    difference() {
                        cylinder(d = 8, h = motor_body_l - 2);
                        translate([0, 0, -0.1])
                            cylinder(d = motor_mount_hole_d, h = motor_body_l);
                    }
            }

            // Peripheral light trap at baffle face only
            translate([0, 0, bay_h - baffle_offset + baffle_t])
                difference() {
                    cylinder(d = bay_od - 2 * bay_wall - 0.4, h = 3);
                    translate([0, 0, -0.1])
                        cylinder(d = duct_id - 6, h = 3.2);
                }

            battery_cradle();
            pcb_shelf();
        }

        // Rear seat for wall_mount
        translate([0, 0, -0.1])
            cylinder(d = bay_od - 1.2, h = 4.2);

        // USB-C charge port at bottom of shell (hidden under face when mounted)
        translate([
            -charge_port_w / 2,
            -bay_od / 2 - 0.1,
            10
        ])
            cube([charge_port_w, bay_wall + 4, charge_port_h]);

        snap_ring_pockets(
            r = bay_od / 2 - bay_wall - snap_t - 0.3,
            z = bay_h - cover_rim_h + 1
        );
    }

    snap_ring_hooks(r = bay_od / 2 - bay_wall - snap_t - 1, z = 1);
}

motor_bay();
