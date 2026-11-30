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

// Male snap hook (points +Z, overhang toward +X by default)
module snap_hook(w = snap_w, h = snap_h, t = snap_t, oh = snap_overhang) {
    cube([t, w, h]);
    translate([0, 0, h])
        hull() {
            cube([t, w, 0.1]);
            translate([-oh, 0, oh])
                cube([t + oh, w, 0.1]);
        }
}

// Female pocket for snap (cut from solid)
module snap_pocket(w = snap_w, h = snap_h, t = snap_t, oh = snap_overhang, gap = snap_gap) {
    translate([-gap, -gap, -gap])
        cube([t + oh + 2 * gap, w + 2 * gap, h + oh + 2 * gap]);
}

module snap_ring_hooks(r, count = snap_count, z = 0) {
    for (i = [0 : count - 1]) {
        a = i * 360 / count;
        rotate([0, 0, a])
            translate([r, -snap_w / 2, z])
                snap_hook();
    }
}

module snap_ring_pockets(r, count = snap_count, z = 0) {
    for (i = [0 : count - 1]) {
        a = i * 360 / count;
        rotate([0, 0, a])
            translate([r - snap_gap, -snap_w / 2 - snap_gap, z])
                snap_pocket();
    }
}

module countersink_hole(d, t, cs = 2) {
    cylinder(d = d, h = t + 0.2);
    translate([0, 0, t - cs])
        cylinder(d1 = d, d2 = d + 2 * cs, h = cs + 0.1);
}

module rounded_cube(size, r = 2) {
    hull() {
        for (x = [r, size[0] - r], y = [r, size[1] - r]) {
            translate([x, y, 0])
                cylinder(r = r, h = size[2]);
        }
    }
}
