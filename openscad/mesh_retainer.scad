// Optional clamp ring for purchased insect/stainless mesh
include <common.scad>;

module mesh_retainer() {
    difference() {
        cylinder(d = duct_od + 6, h = retainer_h);
        translate([0, 0, -0.1])
            cylinder(d = duct_od + 0.4, h = retainer_h + 0.2);
        // Finger notches
        for (a = [0 : 90 : 270]) {
            rotate([0, 0, a])
                translate([duct_od / 2 + 1, -4, retainer_h / 2 - 2])
                    cube([4, 8, 4]);
        }
    }
}

mesh_retainer();
