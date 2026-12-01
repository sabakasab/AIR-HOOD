// Rear cup of the motor bay — motor saddle, battery pocket, TP4056 frame, baffle.
// Rear end is open: the wall plate closes it.
//
// Print the light trap ring down (the STL is exported this way): the ring and the
// cup rim sit on the bed and everything inside stands on the baffle. The only
// overhang is the baffle centre, 3 mm above the bed — enable supports that touch
// the build plate only.
include <common.scad>;

saddle_len = baffle_z + 0.5;   // bay rear → 0.5 mm into the baffle
tie_y0     = -8;               // zip tie walls, below the saddle chord

module motor_saddle() {
    difference() {
        union() {
            // Half ring around the motor, open toward -Y. Its front end is the
            // centring ring the motor face slides into.
            intersection() {
                duct_tube(2 * saddle_r_out, 2 * saddle_r_in, saddle_len);
                translate([-saddle_r_out - 0.5, -3, 0])
                    cube([2 * saddle_r_out + 1, saddle_r_out + 3.5, saddle_len + 0.1]);
            }

            // Zip tie walls below the chord
            for (sx = [-1, 1])
                translate([sx > 0 ? saddle_r_in : -(saddle_r_in + motor_saddle_t), tie_y0, 0])
                    cube([motor_saddle_t, 9, saddle_len]);
        }

        // Zip tie slots: one clamp on the body, one stop behind the motor
        for (sx = [-1, 1], zc = [motor_rear_z + motor_tie_z, motor_rear_z - 1.5])
            translate(
                [sx > 0 ? saddle_r_in - 0.1 : -(saddle_r_in + motor_saddle_t + 0.1),
                 tie_y0 + 0.5, zc - tie_slot / 2]
            )
                cube([motor_saddle_t + 0.2, 3.6, tie_slot]);
    }
}

// Pack on the +Y shelf. Walls and stops run to the baffle, so they are vertical
// in print. No lid: the pack drops in from +Y, the velcro strap holds it and the
// wall plate closes the rear end.
module battery_pocket() {
    pocket_x = batt_l / 2 + batt_clear;
    wall_y1 = shelf_y + 2 + batt_t + batt_clear + 1;
    stop_z = pocket_z1 - batt_wall;

    difference() {
        union() {
            // Shelf: the pack rests on it (hood hangs on a vertical wall, +Y is up)
            intersection() {
                cylinder(d = bay_od - 2, h = baffle_z + 0.5);
                translate([-bay_od / 2, shelf_y, 0])
                    cube([bay_od, 2, baffle_z + 0.5]);
            }

            // Side walls
            for (sx = [-1, 1])
                translate([sx > 0 ? pocket_x : -(pocket_x + batt_wall), shelf_y, 0])
                    cube([batt_wall, wall_y1 - shelf_y, baffle_z + 0.5]);

            // Front stops
            for (sx = [-1, 1])
                translate([sx > 0 ? pocket_x - 3 : -(pocket_x + batt_wall), shelf_y, stop_z])
                    cube([batt_wall + 3, wall_y1 - shelf_y, baffle_z + 0.5 - stop_z]);
        }

        // Velcro strap slots through the shelf
        for (sx = [-1, 1])
            translate([sx * 8 - 1, shelf_y - 0.1, pocket_z1 / 2 - velcro_w / 2])
                cube([2, 2.2, velcro_w]);
    }
}

// TP4056 stands on edge, USB-C out through the bay bottom. Grooved fins grip only
// 1.2 mm of each board edge, clear of the components; everything hangs on spines
// that stand on the baffle (vertical in print). The board slides in from the
// centre; a small zip tie through the slots of the two end towers keeps it there.
module pcb_frame() {
    fin_y0 = bay_r_in + 0.5;                 // fused into the shell
    tower_y0 = bay_r_in - 0.2 - pcb_l;       // board end, toward the bay centre
    tower_y1 = tower_y0 - 4.4;
    fin_x0 = pcb_t / 2 + 0.1;                // groove face
    spine_x0 = charge_port_w / 2 + 0.3;      // clear of the USB-C cutout
    spine_t = 1.6;
    block_w = spine_x0 + spine_t - fin_x0;   // fin + spine section, one side
    spine_z0 = charge_port_z - pcb_w / 2 - 3.8;

    difference() {
        union() {
            for (sx = [-1, 1])
                translate([sx > 0 ? spine_x0 : -(spine_x0 + spine_t), -fin_y0, spine_z0])
                    cube([spine_t, fin_y0 - tower_y1, baffle_z + 0.5 - spine_z0]);

            for (sz = [-1, 1]) {
                edge_z = charge_port_z + sz * pcb_w / 2;

                // Fins along the board edges
                for (sx = [-1, 1])
                    translate(
                        [sx > 0 ? fin_x0 : -(spine_x0 + spine_t), -fin_y0,
                         edge_z - (sz < 0 ? 2.8 : 1.2)]
                    )
                        cube([block_w, fin_y0 - tower_y0, 4]);

                // End towers with the zip tie slots
                for (sx = [-1, 1])
                    translate([sx > 0 ? fin_x0 : -(spine_x0 + spine_t), -tower_y0, edge_z - 3.8])
                        cube([block_w, tower_y0 - tower_y1, 7.6]);
            }
        }

        // Zip tie slots, just in front of the board end
        for (sz = [-1, 1])
            translate(
                [-(spine_x0 + spine_t), -(tower_y0 - 0.2),
                 charge_port_z + sz * (pcb_w / 2 - 1.1) - (pcb_tie_w + 0.9) / 2]
            )
                cube([2 * (spine_x0 + spine_t), 1.6, pcb_tie_w + 0.9]);
    }
}

module motor_bay() {
    difference() {
        union() {
            // Shell
            duct_tube(bay_od, 2 * bay_r_in, bay_front_z);

            // Baffle — light block; electronics live behind it
            translate([0, 0, baffle_z])
                cylinder(d = 2 * bay_r_in + 2, h = baffle_t);

            // Light trap in front of the baffle, the impeller shroud runs inside
            // it. Fused 1 mm into the shell; it is the face the part prints on.
            translate([0, 0, bay_front_z - 0.5])
                duct_tube(2 * bay_r_in + 1.0, impeller_od + 0.8, 3.5);

            motor_saddle();
            battery_pocket();
            pcb_frame();

            // Screw bosses for both joints (bay → wall plate, cover skirt → bay).
            // Full height: they stand on the baffle in print.
            for (a = screw_angles)
                rotate([0, 0, a])
                    translate([bay_r_in - 7.7, -boss_w / 2, 0])
                        cube([7.9, boss_w, baffle_z + 0.5]);
        }

        // Rear spigot: sits in the wall_mount cup
        translate([0, 0, -0.1])
            difference() {
                cylinder(d = bay_od + 1, h = mount_lip_h + 0.6);
                cylinder(d = 2 * bay_spigot_r, h = mount_lip_h + 0.7);
            }

        // Baffle: Ø12 hole takes the motor nose
        translate([0, 0, baffle_z - 0.1])
            cylinder(d = 12, h = baffle_t + 0.2);

        // LED wires: electronics zone → through the baffle and the light trap →
        // out of the front face at the top, into the slot of the cover wire rib
        translate([-wire_slot_w / 2, wire_slot_r0 - 2.6, baffle_z - 0.1])
            cube([wire_slot_w, bay_od / 2 + 0.4 - (wire_slot_r0 - 2.6), bay_trap_z1 - baffle_z + 0.2]);

        // USB-C charge port at the bay bottom
        translate([-charge_port_w / 2, -bay_od / 2 - 0.1, charge_port_z - charge_port_h / 2])
            cube([charge_port_w, bay_wall + 3.1, charge_port_h]);

        // Through-pilots: bay → wall_mount, cover skirt → bay
        radial_hole(
            angles = screw_angles,
            r_in = bay_spigot_r - 9.7,
            r_out = bay_spigot_r + 0.1,
            z = bay_screw_z,
            d = screw_pilot_d
        );
        radial_hole(
            angles = screw_angles,
            r_in = bay_r_in - 7.8,
            r_out = bay_od / 2 + 0.1,
            z = cover_screw_z_bay,
            d = screw_pilot_d
        );
    }
}

// Assembly coordinates (bay axis = z, rear face at z = 0) for the preview and
// check_fit; the export below turns the part into its print orientation.
translate([0, 0, bay_trap_z1]) rotate([180, 0, 0]) motor_bay();
