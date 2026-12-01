// Outdoor duct pipe: tip lip for outdoor_mesh, collar, insect cone, louver seat
// Modelled tip-up in louver coordinates (z = 0 is the louver front). The export
// below turns it tip-down, so the tip lip and collar rim lie on the bed and the
// tapered seat collar needs no support. outdoor_mesh slides in from the rear and
// butts against the tip lip; mesh_retainer clamps it.
include <common.scad>;

mesh_overrun = 1;  // tip stock above the end, trimmed flush

// Hollow 45° cone: keeps insects out, a torch sees depth instead of a flat wall
module blind_cone() {
    z0 = pipe_cone_z - blind_cone_h;
    wall_offset = blind_cone_wall * sqrt(2);
    difference() {
        translate([0, 0, z0])
            cylinder(d1 = 8, d2 = duct_id + 0.4, h = blind_cone_h);
        translate([0, 0, z0 + 6])
            cylinder(d1 = 2 * (10 - wall_offset), d2 = duct_id + 0.4 - 2 * wall_offset,
                     h = blind_cone_h - 6 + 0.2);
    }
}

// Fuses the rear ring into the pipe wall. It starts at the tube end plane: behind
// it only the ring may sit in the louver bore. Tapered, narrowing toward the ring
// end, so it needs no support when the pipe is printed tip-down.
module seat_collar() {
    h = 8;
    difference() {
        cylinder(d = duct_id + 2.4, h = h);
        translate([0, 0, -0.1])
            cylinder(d1 = duct_id - 2 * pipe_seat_t - 0.2, d2 = duct_id + 2.6, h = h + 0.2);
    }
}

// Inward tip lip only (fuses into the pipe wall). Opening = visible mesh face.
module tip_mesh_lip() {
    translate([0, 0, pipe_body_len - mesh_lip_t])
        difference() {
            // +0.2 into the wall so the union has volume, not a coplanar skin
            cylinder(d = duct_id + 0.4, h = mesh_lip_t + mesh_overrun);
            translate([0, 0, -0.1])
                cylinder(d = mesh_lip_id, h = mesh_lip_t + mesh_overrun + 0.2);
        }
}

module outdoor_pipe() {
    difference() {
        union() {
            duct_tube(duct_od, duct_id, pipe_body_len);

            // Rear ring: seats in the louver front
            translate([0, 0, -pipe_seat_len])
                duct_tube(duct_id - 2 * fit_slide,
                          duct_id - 2 * fit_slide - 2 * pipe_seat_t,
                          pipe_seat_len + 1);
            seat_collar();

            blind_cone();
            tip_mesh_lip();

            // Collar lip over the tip
            translate([0, 0, pipe_body_len - collar_h])
                duct_tube(duct_od + 2 * collar_overhang, duct_od, collar_h);
        }

        // Through-pilots for the screws from the louvers
        radial_hole(
            angles = outdoor_screw_angles,
            r_in = duct_id / 2 - fit_slide - pipe_seat_t - 0.1,
            r_out = duct_id / 2 - fit_slide + 0.1,
            z = -pipe_seat_len / 2,
            d = screw_pilot_d
        );

        // Trims the tip flush. The bed face after the flip must come from this
        // single plane (OpenSCAD boolean grid snap — see MEMORY.md).
        translate([0, 0, pipe_body_len])
            cylinder(d = duct_od + 2 * collar_overhang + 2, h = mesh_overrun + 1);
    }
}

// Print orientation for the export; check_fit and the preview use the module above
translate([0, 0, pipe_body_len]) rotate([180, 0, 0]) outdoor_pipe();
