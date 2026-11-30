// Fake air hood Ø100 — shared parameters (mm)
// Tune motor_* after buying the motor; re-export STLs.

/* ===== Duct / general ===== */
duct_od            = 100;
duct_wall          = 2.4;
duct_id            = duct_od - 2 * duct_wall;

wall_clearance     = 0.3;   // FDM fit clearance
layer_hint         = 0.2;

/* ===== Indoor wall mount ===== */
mount_plate        = 140;   // square plate side
mount_plate_t      = 4;
mount_hole_d       = 5;     // wall screw clearance
mount_hole_spacing = 110;   // square pattern
mount_ring_h       = 8;     // stub ring height from plate

/* ===== Motor bay (electronics INSIDE — no external pocket) ===== */
bay_od             = duct_od + 8;
bay_wall           = 2.6;
baffle_t           = 2.4;
baffle_offset      = 46;    // front → baffle; ~10 mm behind impeller
impeller_baffle_gap = 10;
// Behind baffle: motor + small LiPo + RF/TP4056 (side-by-side)
elec_zone_h        = 42;    // axial depth behind baffle for motor+pack
bay_h              = baffle_offset + baffle_t + elec_zone_h; // ~90 mm

/* Small pack for ~60 min motor+LED (see docs/shopping.md) */
batt_l             = 45;    // LiPo pouch ~600–1000 mAh 1S
batt_w             = 25;
batt_t             = 9;
charge_port_w      = 10;    // USB-C cutout at bay bottom
charge_port_h      = 6;

/* ===== Motor (buy; defaults ≈ ChipDip R140-08500 5V, shaft Ø2) ===== */
motor_body_d       = 21;
motor_body_l       = 30;
motor_mount_hole_d = 2.5;
motor_mount_span   = 10;    // R140-class often ~10 mm; measure yours
motor_shaft_d      = 2.0;
motor_shaft_flat   = 0;     // many R140 have round shaft — press-fit + CA
motor_shaft_len    = 9;

/* ===== Printed impeller (Silent-style axial) ===== */
impeller_od        = duct_id - 2.0;
impeller_hub_d     = 22;
impeller_hub_h     = 18;    // classic deep hub / blade span
impeller_nose_h    = 6;     // conical nose in front of hub
impeller_blade_n   = 7;     // store-bought axial look
impeller_blade_t   = 1.4;
impeller_pitch_deg = 15;    // mild pitch — looks real, weak reverse blow
impeller_sweep_deg = 28;    // sickle sweep toward tip
impeller_blade_w   = (impeller_od - impeller_hub_d) / 2 - 0.8;
impeller_chord_hub = 10;
impeller_chord_tip = 22;
set_screw_d        = 2.4;   // M2 clearance

/* ===== Grille cover (Silent CZ-like square face) ===== */
cover_face         = 160;   // square front panel
cover_corner_r     = 12;
cover_rim_t        = 3.0;
cover_rim_h        = 14;
cover_od           = bay_od + 2; // snap registration OD (legacy name)
grille_bar_t       = 2.0;
grille_ring_n      = 5;     // denser Silent-like rings
grille_spoke_n     = 8;
led_d              = 5.2;   // 5mm LED press fit
led_boss_h         = 4;

/* ===== Snap fits (hidden) ===== */
snap_w             = 8;
snap_h             = 3.2;
snap_t             = 1.6;
snap_overhang      = 1.2;
snap_gap           = 0.25;
snap_count         = 4;

/* ===== Outdoor ===== */
flange_side        = 140;
flange_t           = 4;
flange_hole_d      = 5;
flange_hole_span   = 110;
pipe_len           = 120;
louver_count       = 6;
louver_t           = 1.6;
louver_angle       = 42;    // degrees from duct axis plane
louver_zone_len    = 28;    // axial length of louver block near wall
mesh_cell          = 1.8;
mesh_bar_t         = 0.9;
mesh_frame_t       = 2.4;
mesh_frame_h       = 6;
retainer_h         = 8;

/* ===== Preview helpers ===== */
explode            = 0;     // mm; set >0 in assembly_preview
$fn                = 64;
