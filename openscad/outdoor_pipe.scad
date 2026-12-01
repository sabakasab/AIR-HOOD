// Outdoor duct pipe: mesh end, collar, insect cone, louver seat ring
// Modelled mesh-end-up in louver coordinates (z = 0 is the louver front). The export
// below turns it mesh-end-down, so the mesh pattern and the collar lip lie on the bed
// and the tapered seat collar needs no support. The loose mesh_retainer ring slides in
// from the rear and clamps a purchased mesh disc behind the grid.
include <common.scad>

mesh_z = pipe_body_len - mesh_frame_t;   // grid underside, the retainer butts here
mesh_overrun = 1;                        // grid stock above the end, trimmed flush

// Polar rings + radials (fewer boolean ops than a full grid)
module mesh_grid(od, t = mesh_frame_t) {
    id = od - 2 * mesh_frame_t;

    difference() {
        cylinder(d = od, h = t);
        translate([0, 0, -0.1])
            cylinder(d = id, h = t + 0.2);
    }

    // Bars run 1 mm into the frame ring
    intersection() {
        translate([0, 0, -0.1])
            cylinder(d = id + 2, h = t + 0.2);
        union() {
            for (i = [1 : mesh_ring_n]) {
                r = (id / 2) * i / (mesh_ring_n + 1);
                difference() {
                    cylinder(d = 2 * r + mesh_bar_t, h = t);
                    translate([0, 0, -0.1])
                        cylinder(d = max(0.2, 2 * r - mesh_bar_t), h = t + 0.2);
                }
            }
            // Flush with the grid underside, so the retainer butts clean
            for (a = [0 : 360 / mesh_spoke_n : 359]) {
                rotate([0, 0, a])
                    translate([0, -mesh_bar_t / 2, 0])
                        cube([id / 2 + 1, mesh_bar_t, t]);
            }
        }
    }
}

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
// end, so it needs no support when the pipe is printed mesh-end-down.
module seat_collar() {
    h = 8;
    difference() {
        cylinder(d = duct_id + 2.4, h = h);
        translate([0, 0, -0.1])
            cylinder(d1 = duct_id - 2 * pipe_seat_t - 0.2, d2 = duct_id + 2.6, h = h + 0.2);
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

            // Mesh grid: from the retainer seat up past the end, trimmed flush below
            translate([0, 0, mesh_z])
                mesh_grid(duct_od, t = mesh_frame_t + mesh_overrun);

            // Collar lip over the mesh end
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

        // Trims the mesh end flush with the tube and collar rim. The bed face of the
        // print must come from this single plane: OpenSCAD snaps the operands of a
        // boolean onto a 2^-20 mm grid, so bars cut from 2.4 mm stock would end a
        // fraction of a micron below an exact rim, and after the flip that step
        // splits the bed face into slivers.
        translate([0, 0, pipe_body_len])
            cylinder(d = duct_od + 2 * collar_overhang + 2, h = mesh_overrun + 1);
    }
}

// Print orientation for the export; check_fit and the preview use the module above
translate([0, 0, pipe_body_len]) rotate([180, 0, 0]) outdoor_pipe();
