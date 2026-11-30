// Outdoor duct pipe with integrated fine mesh end + retainer groove
include <common.scad>;

// Lighter mesh: polar rings + radials (fewer boolean ops than full grid)
module mesh_grid(od, t = mesh_frame_t) {
    id = od - 2 * mesh_frame_t;
    ring_n = 5;
    spoke_n = 24;

    difference() {
        cylinder(d = od, h = t);
        translate([0, 0, -0.1])
            cylinder(d = id - 0.2, h = t + 0.2);
    }

    intersection() {
        cylinder(d = id, h = t);
        union() {
            for (i = [1 : ring_n]) {
                r = (id / 2) * i / (ring_n + 1);
                difference() {
                    cylinder(d = 2 * r + mesh_bar_t, h = t);
                    translate([0, 0, -0.1])
                        cylinder(d = max(0.2, 2 * r - mesh_bar_t), h = t + 0.2);
                }
            }
            for (a = [0 : 360 / spoke_n : 359]) {
                rotate([0, 0, a])
                    translate([0, -mesh_bar_t / 2, 0])
                        cube([id / 2 - 0.5, mesh_bar_t, t]);
            }
        }
    }
}

module outdoor_pipe() {
    body_len = pipe_len - louver_zone_len;

    difference() {
        union() {
            duct_tube(duct_od, duct_id, body_len);

            translate([0, 0, -4])
                difference() {
                    cylinder(d = duct_od - 2.0, h = 5);
                    translate([0, 0, -0.1])
                        cylinder(d = duct_id + 0.2, h = 5.2);
                }

            translate([0, 0, body_len])
                mesh_grid(duct_od);

            translate([0, 0, body_len + mesh_frame_t])
                difference() {
                    cylinder(d = duct_od + 3, h = retainer_h);
                    translate([0, 0, -0.1])
                        cylinder(d = duct_od - 1, h = retainer_h + 0.2);
                    translate([0, 0, retainer_h / 2 - 1])
                        rotate_extrude()
                            translate([duct_od / 2 + 0.2, 0])
                                square([1.4, 2]);
                }
        }

        translate([0, 0, body_len - 8])
            cylinder(d = duct_id - 0.5, h = 6);
    }

    translate([0, 0, body_len - 10])
        difference() {
            cylinder(d = duct_id - 1, h = 2);
            for (a = [0 : 60 : 300]) {
                rotate([0, 0, a])
                    translate([duct_id / 4, 0, -0.1])
                        cylinder(d = 3, h = 2.2);
            }
        }
}

outdoor_pipe();
