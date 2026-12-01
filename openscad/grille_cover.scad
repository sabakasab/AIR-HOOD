// Indoor front — Silent CZ style: square face + round concentric grille + LED
// Modelled face-down (print orientation). In the assembly it is flipped about
// the Y axis (never about X: the LED side, +Y, must stay up like the bay top).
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
    // Spokes run 2 mm into the face around the opening
    for (a = [0 : 360 / grille_spoke_n : 359]) {
        rotate([0, 0, a])
            translate([4, -grille_bar_t / 2, 0])
                cube([cover_trap_id / 2 - 2, grille_bar_t * 0.7, grille_bar_t]);
    }
    cylinder(d = 12, h = grille_bar_t);
}

module grille_cover() {
    skirt_r_out = cover_skirt_id / 2 + cover_skirt_t;

    difference() {
        union() {
            // Face
            rounded_square(cover_face, cover_corner_r, cover_face_t);

            // Skirt is the duct wall in front of the bay cup; its rear end
            // slides over the cup
            translate([0, 0, cover_face_t - 0.5])
                duct_tube(2 * skirt_r_out, cover_skirt_id, cover_skirt_h + 0.5);

            // Light trap ring
            translate([0, 0, cover_face_t - 0.5])
                duct_tube(cover_trap_od, cover_trap_id, cover_trap_h + 0.5);

            // LED boss and the rib that carries its wire channel
            translate([0, led_offset, cover_face_t - 0.5])
                cylinder(d = led_d + 4, h = led_boss_h + 0.5);
            translate([-led_d / 2 + 0.2, skirt_r_out - 0.5, cover_face_t - 0.5])
                cube([led_d - 0.4, led_offset - skirt_r_out + 0.5, led_boss_h + 0.5]);

            // Wire rib on the skirt inner face, top side. Its slot takes the LED
            // wires from the bay front face up to the trap ring; the skirt wall
            // closes the slot from behind. Stands on the trap ring in print.
            translate([-3, wire_rib_r_in, cover_trap_z1])
                cube(
                    [6, cover_skirt_id / 2 + 0.3 - wire_rib_r_in,
                     bay_h - wire_rib_z0 - cover_trap_z1]
                );
        }

        // Grille opening
        translate([0, 0, -0.1])
            cylinder(d = cover_trap_id, h = cover_face_t + 0.2);

        // LED hole from the front; it ends inside the wire channel
        translate([0, led_offset, -0.1])
            cylinder(d = led_d, h = led_hole_depth + 0.1);

        // Wire channel: LED legs → through the rib, skirt and trap ring. It
        // runs 1.5 mm past the LED axis, so the legs leave the LED hole. At the
        // trap ring it meets the notch below, which takes the wires coming out
        // of the wire rib slot.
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

        // Screws: skirt → bay
        radial_hole(
            angles = screw_angles,
            r_in = cover_skirt_id / 2 - 0.1,
            r_out = skirt_r_out,
            z = cover_screw_z,
            d = screw_clear_d
        );
    }

    // Grille added after the cut so rings stay solid
    silent_grille();
}

grille_cover();
