// Printed axial impeller — 7 swept blades between the hub and a full-height tip shroud.
// Printed hub-down without supports: in every layer a blade is a single line
// bridged from the hub to the shroud, so the shroud must be as tall as the blades.
include <common.scad>;

module impeller_blade() {
    // One cross-section of the blade: pitched plate + short vertical rib
    module blade_section(t) {
        r = impeller_hub_d / 2 - 0.5 + t * (impeller_blade_w + 1);
        chord = impeller_chord_hub + t * (impeller_chord_tip - impeller_chord_hub);
        rib_h = impeller_hub_h * 0.35 * (0.55 + 0.45 * t);

        rotate([0, 0, t * impeller_sweep_deg])
            translate([r, 0, impeller_hub_h / 2]) {
                rotate([90 - impeller_pitch_deg, 0, 0])
                    cube([2.2, impeller_blade_t, chord], center = true);
                cube([2.2, impeller_blade_t, rib_h], center = true);
            }
    }
    // Hull consecutive sections only: one hull over all of them would fill
    // the sweep into a solid wedge
    for (i = [0 : 7])
        hull() {
            blade_section(i / 8);
            blade_section((i + 1) / 8);
        }
}

module impeller_tip_shroud() {
    duct_tube(impeller_od, impeller_od - 2 * impeller_shroud_t, impeller_shroud_h);
}

module impeller() {
    difference() {
        // Blades and shroud clipped to the true OD
        intersection() {
            cylinder(d = impeller_od, h = impeller_hub_h + impeller_nose_h);
            union() {
                cylinder(d = impeller_hub_d, h = impeller_hub_h);

                // Conical nose: narrows upward, prints as-is
                translate([0, 0, impeller_hub_h - 0.5])
                    cylinder(d1 = impeller_hub_d, d2 = impeller_hub_d * 0.45,
                             h = impeller_nose_h + 0.5);

                impeller_tip_shroud();

                for (i = [0 : impeller_blade_n - 1])
                    rotate([0, 0, i * 360 / impeller_blade_n])
                        impeller_blade();
            }
        }

        // Blind shaft bore, deeper than the shaft can reach: the set screw alone
        // fixes the impeller height (see bore_depth in config.scad)
        translate([0, 0, -0.1])
            cylinder(d = motor_shaft_d + 0.15, h = bore_depth + 0.1);

        // Set screw between two blades, so a hex key fits. Clearance for the
        // shank, pilot only next to the shaft.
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
