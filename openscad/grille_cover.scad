// Indoor front — Silent CZ: square shell hides the duct and reaches the wall.
// Round mating skirt only over the bay front (impeller zone); square body continues
// back so no cylinder is visible against the wall. Print face-down; flip about Y.
include <common.scad>;

module silent_grille() {
    for (i = [1 : grille_ring_n]) {
        r = (cover_trap_id / 2 - 2) * i / (grille_ring_n + 0.3);
        difference() {
            cylinder(d = 2 * r + grille_bar_t, h = grille_bar_t);
            translate([0, 0, -0.1])
                cylinder(d = max(0.2, 2 * r - grille_bar_t), h = grille_bar_t + 0.2);
        }
    }
    for (a = [0 : 360 / grille_spoke_n : 359]) {
        rotate([0, 0, a])
            translate([4, -grille_bar_t / 2, 0])
                cube([cover_trap_id / 2 - 2, grille_bar_t * 0.7, grille_bar_t]);
    }
    cylinder(d = 12, h = grille_bar_t);
}

function cover_body_r_out(a) =
    (cover_face / 2) / max(abs(cos(a)), abs(sin(a)));

module grille_cover() {
    skirt_r_out = cover_skirt_id / 2 + cover_skirt_t;
    // Round skirt only where it mates with the bay front / socket
    skirt_mate_h = baffle_offset + bay_socket_len;
    inner_side = cover_face - 2 * cover_body_wall;
    inner_r = max(1, cover_corner_r - cover_body_wall);

    difference() {
        union() {
            // Front face
            rounded_square(cover_face, cover_corner_r, cover_face_t);

            // Square outer shell — full depth to the wall
            translate([0, 0, cover_face_t - 0.5])
                difference() {
                    rounded_square(cover_face, cover_corner_r, cover_skirt_h + 0.5);
                    translate([0, 0, -0.1])
                        rounded_square(inner_side, inner_r, cover_skirt_h + 1);
                }

            // Round mating skirt (short — clears the wall_mount cup)
            translate([0, 0, cover_face_t - 0.5])
                duct_tube(2 * skirt_r_out, cover_skirt_id, skirt_mate_h + 0.5);

            // Light trap
            translate([0, 0, cover_face_t - 0.5])
                duct_tube(cover_trap_od, cover_trap_id, cover_trap_h + 0.5);

            // LED boss (+Y)
            translate([0, led_offset, cover_face_t - 0.5])
                cylinder(d = led_d + 4, h = led_boss_h + 0.5);
            translate([-led_d / 2 + 0.2, cover_trap_id / 2 - 1, cover_face_t - 0.5])
                cube([
                    led_d - 0.4,
                    led_offset - (cover_trap_id / 2 - 1),
                    led_boss_h + 0.5
                ]);

            // Wire rib on skirt inner face (+Y)
            translate([-3, wire_rib_r_in, cover_trap_z1])
                cube(
                    [6, cover_skirt_id / 2 + 0.3 - wire_rib_r_in,
                     bay_h - wire_rib_z0 - cover_trap_z1]
                );
        }

        // Grille opening
        translate([0, 0, -0.1])
            cylinder(d = cover_trap_id, h = cover_face_t + 0.2);

        // LED hole
        translate([0, led_offset, -0.1])
            cylinder(d = led_d, h = led_hole_depth + 0.1);

        // Wire channel
        translate([-wire_slot_w / 2, cover_trap_id / 2 - 2, wire_slot_z])
            cube([wire_slot_w, led_offset + 1.5 - (cover_trap_id / 2 - 2), wire_slot_h]);
        translate([-wire_slot_w / 2, cover_trap_id / 2 - 0.1, wire_slot_z + wire_slot_h - 0.1])
            cube(
                [wire_slot_w, cover_skirt_id / 2 + 0.3 - (cover_trap_id / 2 - 0.1),
                 cover_face_t + cover_trap_h - wire_slot_z - wire_slot_h + 0.2]
            );
        translate([-wire_slot_w / 2, wire_slot_r0, cover_trap_z1 - 0.1])
            cube(
                [wire_slot_w, cover_skirt_id / 2 + 0.3 - wire_slot_r0,
                 bay_h - wire_rib_z0 - cover_trap_z1 + 0.2]
            );

        // Screws through square shell + short skirt into bay
        for (a = screw_angles) {
            rotate([0, 0, a])
                translate([cover_skirt_id / 2 - 0.1, 0, cover_screw_z])
                    rotate([0, 90, 0])
                        cylinder(
                            d = screw_clear_d,
                            h = cover_body_r_out(a) - cover_skirt_id / 2 + 0.2
                        );
        }

        // USB-C window (−Y), aligned with bay port after Y-flip
        translate([
            -charge_port_w / 2 - 1,
            -cover_face / 2 - 0.1,
            bay_h - charge_port_z - charge_port_h / 2 - 1
        ])
            cube([
                charge_port_w + 2,
                cover_body_wall + (cover_face - cover_skirt_id) / 2 + 2,
                charge_port_h + 2
            ]);
    }

    silent_grille();
}

grille_cover();
