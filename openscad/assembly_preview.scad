// Visual assembly (not for print). Set explode > 0 to separate parts.
// With explode = 0 every part sits at its real mating position.
include <common.scad>;

// Step per part level. Keep it above ~55: the impeller sits 49 mm deep in the bay,
// so a smaller step leaves it hidden inside the bay and the cover skirt.
explode = 60;
show_env = true;   // bought parts: motor, battery, TP4056 board

use <wall_mount.scad>;
use <motor_bay.scad>;
use <impeller.scad>;
use <grille_cover.scad>;
use <outdoor_flange.scad>;
use <outdoor_louvers.scad>;
use <outdoor_pipe.scad>;
use <outdoor_mesh.scad>;
use <mesh_retainer.scad>;

// ---- Bought parts in bay coordinates ----
module env_motor() {
    color("Red", 0.6)
        translate([0, 0, baffle_z - motor_standoff - motor_body_l])
            cylinder(d = motor_body_d, h = motor_body_l);
    color("DarkRed", 0.9)
        translate([0, 0, baffle_z - motor_standoff])
            cylinder(d = motor_shaft_d, h = motor_shaft_len);
}

module env_battery() {
    color("Gold", 0.6)
        translate([-batt_l / 2, shelf_y + 2 + batt_clear, batt_wall + batt_clear])
            cube([batt_l, batt_t, batt_w]);
}

module env_pcb() {
    board_y0 = -(bay_r_in - 0.2);
    color("Green", 0.9)
        translate([-pcb_t / 2, board_y0, charge_port_z - pcb_w / 2])
            cube([pcb_t, pcb_l, pcb_w]);
    color("Silver", 0.9)
        translate([-4.45, board_y0 - 1.0, charge_port_z - 1.65])
            cube([8.9, 6, 3.3]);
}

// ---- Indoor (right side of "wall") ----
module indoor_assembly(ex) {
    color("SteelBlue")
        wall_mount();

    translate([0, 0, mount_plate_t + ex]) {
        color("LightSteelBlue", 0.8)
            motor_bay();
        if (show_env) {
            env_motor();
            env_battery();
            env_pcb();
        }
    }

    color("DimGray")
        // Hub bottom sits impeller_baffle_gap above the baffle
        translate([0, 0, mount_plate_t + impeller_z + 2 * ex])
            impeller();

    color("White")
        // Cover is modelled face-down: flip it about Y onto the bay front, so
        // its LED side (+Y) stays up, on the bay top where the wire notch is
        translate([0, 0, mount_plate_t + bay_h + 3 * ex])
            rotate([0, 180, 0])
                grille_cover();
}

// ---- Outdoor (left / -Z through wall) ----
module outdoor_assembly(ex) {
    z_louvers = flange_z_louver + ex;
    z_pipe = z_louvers + louver_zone_len + ex;

    color("DarkSlateGray")
        rotate([180, 0, 0])
            outdoor_flange();

    color("SlateGray")
        translate([0, 0, -z_louvers])
            rotate([180, 0, 0])
                outdoor_louvers();

    color("Gray")
        translate([0, 0, -z_pipe])
            rotate([180, 0, 0])
                outdoor_pipe();

    color("DimGray")
        translate([0, 0, -(z_pipe + mesh_seat_z + ex)])
            rotate([180, 0, 0])
                outdoor_mesh();

    color("Black")
        translate([0, 0, -(z_pipe + mesh_seat_z - retainer_h - 0.5 + 2 * ex)])
            rotate([180, 0, 0])
                mesh_retainer();
}

module scene() {
    indoor_assembly(explode);

    // Imaginary wall plane
    color("BurlyWood", 0.35)
        translate([-110, -110, -0.3])
            cube([220, 220, 0.3]);

    outdoor_assembly(explode);
}

// CLI renders only: stand the scene up as it hangs on the wall (+Y up on screen)
upright = false;
if (upright)
    rotate([90, 0, 0])
        scene();
else
    scene();
