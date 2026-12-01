// Axial impeller: wide overlapping paddle blades + tip shroud, no blind disk.
// Printed hub-down. Torch opacity from circumferential blade overlap (заход).
include <common.scad>;

// Thin annular sector in the XY plane — exact angular width, no hull fill.
module impeller_blade_paddle() {
    rotate([0, 0, -impeller_blade_a / 2])
        rotate_extrude(angle = impeller_blade_a, $fn = 72)
            translate([impeller_r_hub - 0.2, 0])
                square([impeller_blade_w + 0.6, impeller_blade_t]);
}

module impeller_blade() {
    // Mild pitch around the blade's radial axis (+X): reverse blow without
    // destroying the axial projection overlap (cos(pitch) ≈ 0.96).
    translate([0, 0, impeller_hub_h * 0.42])
        rotate([impeller_pitch_deg, 0, 0])
            translate([0, 0, -impeller_blade_t / 2])
                impeller_blade_paddle();

    // Narrow root rib under the paddle mid-line (print bridge, not a mini-disk)
    translate([impeller_r_hub - 0.2, -0.7, 0])
        cube([impeller_blade_w * 0.4, 1.4, impeller_hub_h * 0.55]);
}

module impeller_tip_shroud() {
    duct_tube(impeller_od, impeller_od - 2 * impeller_shroud_t, impeller_shroud_h);
}

module impeller() {
    difference() {
        intersection() {
            cylinder(d = impeller_od, h = impeller_hub_h + impeller_nose_h);
            union() {
                cylinder(d = impeller_hub_d, h = impeller_hub_h);

                translate([0, 0, impeller_hub_h - 0.4])
                    cylinder(d1 = impeller_hub_d, d2 = impeller_hub_d * 0.45,
                             h = impeller_nose_h + 0.4);

                impeller_tip_shroud();

                for (i = [0 : impeller_blade_n - 1])
                    rotate([0, 0, i * 360 / impeller_blade_n])
                        impeller_blade();
            }
        }

        translate([0, 0, -0.1])
            cylinder(d = motor_shaft_d + 0.15, h = bore_depth + 0.1);

        rotate([0, 0, 180 / impeller_blade_n]) {
            translate([impeller_hub_d / 2 - (set_screw_len - set_screw_thread), 0, set_screw_z])
                rotate([0, 90, 0])
                    cylinder(d = set_screw_clear_d, h = set_screw_len);
            translate([0, 0, set_screw_z])
                rotate([0, 90, 0])
                    cylinder(d = set_screw_pilot_d,
                             h = impeller_hub_d / 2 - (set_screw_len - set_screw_thread) + 0.2);
        }
    }
}

impeller();
