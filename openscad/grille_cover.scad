// Indoor front — Silent CZ style: square face + round concentric grille + LED
include <common.scad>;

module rounded_square(side, r, h) {
    hull() {
        for (x = [r, side - r], y = [r, side - r]) {
            translate([x - side / 2, y - side / 2, 0])
                cylinder(r = r, h = h);
        }
    }
}

module silent_grille() {
    for (i = [1 : grille_ring_n]) {
        r = (duct_id / 2 - 2) * i / (grille_ring_n + 0.3);
        difference() {
            cylinder(d = 2 * r + grille_bar_t, h = grille_bar_t);
            translate([0, 0, -0.1])
                cylinder(d = max(0.2, 2 * r - grille_bar_t), h = grille_bar_t + 0.2);
        }
    }
    for (a = [0 : 360 / grille_spoke_n : 359]) {
        rotate([0, 0, a])
            translate([4, -grille_bar_t / 2, 0])
                cube([duct_id / 2 - 6, grille_bar_t * 0.7, grille_bar_t]);
    }
    cylinder(d = 12, h = grille_bar_t);
}

module grille_cover() {
    // Faceplate with round opening
    difference() {
        union() {
            rounded_square(cover_face, cover_corner_r, cover_rim_t);

            // Rear cylindrical skirt → snaps onto motor_bay
            translate([0, 0, cover_rim_t])
                difference() {
                    cylinder(d = cover_od, h = cover_rim_h - cover_rim_t);
                    translate([0, 0, -0.1])
                        cylinder(
                            d = cover_od - 2 * cover_rim_t,
                            h = cover_rim_h - cover_rim_t + 0.2
                        );
                }

            // Raised ring around grille
            difference() {
                cylinder(d = duct_id + 8, h = cover_rim_t + 1.2);
                translate([0, 0, -0.1])
                    cylinder(d = duct_id - 1, h = cover_rim_t + 1.4);
            }

            // LED boss on top edge of face
            translate([0, cover_face / 2 - 14, cover_rim_t])
                cylinder(d = led_d + 4, h = led_boss_h);
        }

        translate([0, 0, -0.1])
            cylinder(d = duct_id - 1, h = cover_rim_t + 1.5);

        translate([0, cover_face / 2 - 14, cover_rim_t - 0.1])
            cylinder(d = led_d, h = led_boss_h + 0.4);

        translate([-1.5, duct_id / 2 - 2, cover_rim_t])
            cube([3, cover_face / 2 - duct_id / 2, 2.5]);
    }

    // Grille added after cut so rings stay solid
    silent_grille();

    snap_ring_hooks(
        r = bay_od / 2 - bay_wall - snap_t - 1.2,
        z = cover_rim_t + 2
    );
}

grille_cover();
