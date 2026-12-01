// Interference probes for every mated pair (not for print, not for export).
// scripts/check_fit.sh renders each probe with  -D 'pair="<name>"'  and fails when
// the intersection has a volume. Parts that only touch face-to-face give a
// zero-volume skin, which passes.
//
// env_* modules are the bought parts. Their sizes are assumptions: measure yours
// and correct them here before trusting the motor_in_bay / battery_in_bay /
// pcb_in_bay probes.
include <common.scad>;

use <wall_mount.scad>;
use <motor_bay.scad>;
use <impeller.scad>;
use <grille_cover.scad>;
use <outdoor_flange.scad>;
use <outdoor_louvers.scad>;
use <outdoor_pipe.scad>;
use <outdoor_mesh.scad>;
use <mesh_retainer.scad>;

pair = "none";

/* ===== Bought parts, bay coordinates ===== */
module env_motor() {
    translate([0, 0, baffle_z - motor_standoff - motor_body_l])
        cylinder(d = motor_body_d, h = motor_body_l);
    translate([0, 0, baffle_z - motor_standoff])
        cylinder(d = motor_shaft_d, h = motor_shaft_len);
}

module env_battery() {
    translate([-batt_l / 2, shelf_y + 2 + batt_clear, batt_wall + batt_clear])
        cube([batt_l, batt_t, batt_w]);
}

// TP4056 on edge (plane radial) + USB-C receptacle + plug overmold that must
// reach it through the bay bottom cutout
module env_pcb() {
    board_y0 = -(bay_r_in - 0.2);
    translate([-pcb_t / 2, board_y0, charge_port_z - pcb_w / 2])
        cube([pcb_t, pcb_l, pcb_w]);
    // components on the faces, kept 1.5 mm off the board edges, up to 3 mm tall
    translate([-3.5, board_y0 + 1, charge_port_z - pcb_w / 2 + 1.5])
        cube([7, pcb_l - 2, pcb_w - 3]);
    // USB-C receptacle: 8.9 × 3.3, its face 1 mm past the board end
    translate([-4.45, board_y0 - 1.0, charge_port_z - 1.65])
        cube([8.9, 6, 3.3]);
    // Plug overmold, 12.4 × 6.5, entering the cutout up to the receptacle face
    translate([-6.2, board_y0 - 3.0, charge_port_z - 3.25])
        cube([12.4, 2.4, 6.5]);
}

// LED wires, 2.4 mm bundle: baffle → bay front notch → cover wire rib slot →
// notch in the cover trap ring → cover channel toward the LED. Fails if the
// cover is flipped the wrong way round or the notch and the rib do not line up.
module env_wire() {
    chan_z1 = bay_h - wire_slot_z;   // cover channel, bay coordinates
    translate([-1.2, wire_slot_r0 + 0.2, baffle_z])
        cube([2.4, wire_slot_h - 0.4, chan_z1 - 0.2 - baffle_z]);
    translate([-1.2, wire_slot_r0 + 0.2, chan_z1 - wire_slot_h + 0.2])
        cube([2.4, 12, wire_slot_h - 0.4]);
}

/* ===== Placement, wall_mount coordinates ===== */
module bay_at_mount() { translate([0, 0, mount_plate_t]) children(); }
// About Y, never about X: the cover LED side (+Y) must meet the bay top
module cover_at_mount() { translate([0, 0, mount_plate_t + bay_h]) rotate([0, 180, 0]) children(); }
module impeller_at_mount() { translate([0, 0, mount_plate_t + impeller_z]) children(); }

module louvers_on_flange() { translate([0, 0, flange_z_louver]) children(); }
module pipe_on_louvers() { translate([0, 0, flange_z_louver + louver_zone_len]) children(); }
module mesh_in_pipe() { translate([0, 0, mesh_seat_z]) children(); }
module retainer_in_pipe() { translate([0, 0, mesh_seat_z - retainer_h - 0.5]) children(); }

/* ===== Indoor ===== */
if (pair == "bay_on_mount")
    intersection() { wall_mount(); bay_at_mount() motor_bay(); }

if (pair == "cover_on_bay")
    intersection() { bay_at_mount() motor_bay(); cover_at_mount() grille_cover(); }

if (pair == "cover_on_mount")
    intersection() { wall_mount(); cover_at_mount() grille_cover(); }

if (pair == "impeller_in_bay")
    intersection() { bay_at_mount() motor_bay(); impeller_at_mount() impeller(); }

if (pair == "impeller_in_cover")
    intersection() { cover_at_mount() grille_cover(); impeller_at_mount() impeller(); }

// impeller pushed in through the bay's front opening down to its seat (before
// the cover goes on): it must clear the bay light trap
if (pair == "impeller_path")
    intersection() {
        bay_at_mount() motor_bay();
        translate([0, 0, mount_plate_t + impeller_z])
            cylinder(d = impeller_od, h = bay_h - impeller_z + 1);
    }

if (pair == "impeller_on_motor")
    intersection() { bay_at_mount() env_motor(); impeller_at_mount() impeller(); }

if (pair == "motor_in_bay")
    intersection() { bay_at_mount() motor_bay(); bay_at_mount() env_motor(); }

if (pair == "battery_in_bay")
    intersection() { bay_at_mount() motor_bay(); bay_at_mount() env_battery(); }

if (pair == "pcb_in_bay")
    intersection() { bay_at_mount() motor_bay(); bay_at_mount() env_pcb(); }

if (pair == "wire_path")
    intersection() {
        union() { bay_at_mount() motor_bay(); cover_at_mount() grille_cover(); }
        bay_at_mount() env_wire();
    }

/* ===== Outdoor, flange coordinates ===== */
if (pair == "louvers_on_flange")
    intersection() { outdoor_flange(); louvers_on_flange() outdoor_louvers(); }

if (pair == "pipe_on_flange")
    intersection() { outdoor_flange(); pipe_on_louvers() outdoor_pipe(); }

if (pair == "pipe_on_louvers")
    intersection() { louvers_on_flange() outdoor_louvers(); pipe_on_louvers() outdoor_pipe(); }

if (pair == "mesh_in_pipe")
    intersection() { pipe_on_louvers() outdoor_pipe();
        pipe_on_louvers() mesh_in_pipe() outdoor_mesh(); }

if (pair == "retainer_in_pipe")
    intersection() { pipe_on_louvers() outdoor_pipe();
        pipe_on_louvers() retainer_in_pipe() mesh_retainer(); }

if (pair == "retainer_on_mesh")
    intersection() {
        pipe_on_louvers() mesh_in_pipe() outdoor_mesh();
        pipe_on_louvers() retainer_in_pipe() mesh_retainer();
    }
