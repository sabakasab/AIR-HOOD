// Classic axial impeller — Silent / bathroom-fan style
// 7 sickle blades, tip shroud, conical nose; mild pitch (weak reverse flow)
include <common.scad>;

module impeller_blade() {
    // Sickle blade: sweeps in rotation, mild pitch, wider at tip
    hull() {
        for (t = [0 : 0.2 : 1]) {
            r = impeller_hub_d / 2 - 0.5 + t * (impeller_blade_w + 1);
            sweep = t * impeller_sweep_deg;
            chord = impeller_chord_hub + t * (impeller_chord_tip - impeller_chord_hub);
            z_span = impeller_hub_h * (0.55 + 0.45 * t);

            rotate([0, 0, sweep])
                translate([r, 0, impeller_hub_h / 2])
                    rotate([90 - impeller_pitch_deg, 0, 0])
                        cube([2.2, impeller_blade_t, chord], center = true);
            // vertical thickness so blade has axial depth like real fans
            rotate([0, 0, sweep])
                translate([r, 0, impeller_hub_h / 2])
                    rotate([0, 0, 0])
                        cube([2.0, impeller_blade_t, z_span * 0.35], center = true);
        }
    }
}

module impeller_tip_shroud() {
    // Outer ring like many store axial fans
    difference() {
        cylinder(d = impeller_od, h = impeller_hub_h * 0.55);
        translate([0, 0, -0.1])
            cylinder(d = impeller_od - 2.8, h = impeller_hub_h * 0.55 + 0.2);
    }
}

module impeller_nose() {
    // Conical nose — classic Silent look
    translate([0, 0, impeller_hub_h])
        cylinder(d1 = impeller_hub_d, d2 = impeller_hub_d * 0.45, h = impeller_nose_h);
}

module impeller() {
    difference() {
        union() {
            // Main hub
            cylinder(d = impeller_hub_d, h = impeller_hub_h);
            impeller_nose();

            // Blades
            for (i = [0 : impeller_blade_n - 1]) {
                rotate([0, 0, i * 360 / impeller_blade_n])
                    impeller_blade();
            }

            // Tip shroud (clipped to OD)
            intersection() {
                cylinder(d = impeller_od + 0.1, h = impeller_hub_h);
                translate([0, 0, impeller_hub_h * 0.2])
                    impeller_tip_shroud();
            }
        }

        // Shaft bore (round or D)
        translate([0, 0, -0.1])
            difference() {
                cylinder(d = motor_shaft_d + 0.15, h = impeller_hub_h + impeller_nose_h + 0.2);
                if (motor_shaft_flat > 0.05) {
                    translate([
                        motor_shaft_d / 2 - motor_shaft_flat + 0.05,
                        -motor_shaft_d,
                        -0.1
                    ])
                        cube([
                            motor_shaft_d,
                            motor_shaft_d * 2,
                            impeller_hub_h + impeller_nose_h + 0.4
                        ]);
                }
            }

        // Set screw
        translate([0, 0, impeller_hub_h / 2])
            rotate([0, 90, 0])
                cylinder(d = set_screw_d, h = impeller_hub_d);
    }
}

impeller();
