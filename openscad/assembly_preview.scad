// Visual assembly (not for print). Set explode > 0 to separate parts.
include <common.scad>;

explode = 25;

use <wall_mount.scad>;
use <motor_bay.scad>;
use <impeller.scad>;
use <grille_cover.scad>;
use <outdoor_flange.scad>;
use <outdoor_louvers.scad>;
use <outdoor_pipe.scad>;
use <mesh_retainer.scad>;

// --- Indoor (right side of "wall") ---
color("SteelBlue")
    wall_mount();

color("LightSteelBlue")
    translate([0, 0, mount_plate_t + explode])
        motor_bay();

color("DimGray")
    // Impeller sits in front of baffle with impeller_baffle_gap clearance
    translate([0, 0, mount_plate_t + bay_h - baffle_offset + baffle_t + impeller_baffle_gap + 2 * explode])
        impeller();

color("White")
    translate([0, 0, mount_plate_t + bay_h + 3 * explode])
        grille_cover();

// Imaginary wall plane
color("BurlyWood", 0.35)
    translate([-200, -200, -wall_clearance])
        cube([400, 400, wall_clearance]);

// --- Outdoor (left / -Z through wall) ---
color("DarkSlateGray")
    translate([0, 0, -flange_t - explode])
        rotate([180, 0, 0])
            outdoor_flange();

color("SlateGray")
    translate([0, 0, -flange_t - louver_zone_len - 2 * explode])
        rotate([180, 0, 0])
            outdoor_louvers();

color("Gray")
    translate([0, 0, -flange_t - pipe_len - 3 * explode])
        rotate([180, 0, 0])
            outdoor_pipe();

color("Black")
    translate([0, 0, -flange_t - pipe_len - retainer_h - 4 * explode])
        rotate([180, 0, 0])
            mesh_retainer();
