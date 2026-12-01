// Shared primitives for fake air hood
include <config.scad>;

module duct_tube(od = duct_od, id = duct_id, h = 10) {
    difference() {
        cylinder(d = od, h = h);
        translate([0, 0, -0.1])
            cylinder(d = id, h = h + 0.2);
    }
}

module square_plate(side, t, hole_d, hole_span) {
    difference() {
        translate([-side / 2, -side / 2, 0])
            cube([side, side, t]);
        for (sx = [-1, 1], sy = [-1, 1]) {
            translate([sx * hole_span / 2, sy * hole_span / 2, -0.1])
                cylinder(d = hole_d, h = t + 0.2);
        }
    }
}

module rounded_square(side, r, h) {
    hull() {
        for (x = [r, side - r], y = [r, side - r]) {
            translate([x - side / 2, y - side / 2, 0])
                cylinder(r = r, h = h);
        }
    }
}

// Hole from radius r_in to r_out, repeated on a bolt circle
module radial_hole(angles, r_in, r_out, z, d) {
    for (a = angles) {
        rotate([0, 0, a])
            translate([r_in - 0.1, 0, z])
                rotate([0, 90, 0])
                    cylinder(d = d, h = r_out - r_in + 0.2);
    }
}
