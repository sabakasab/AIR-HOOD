// Fake air hood Ø100 — shared parameters (mm)
// Tune motor_* after buying the motor; re-export STLs.
// The assert() block at the end guards the mating dimensions.

/* ===== Duct / general ===== */
duct_od            = 100;
duct_wall          = 2.4;
duct_id            = duct_od - 2 * duct_wall;

fit_slide          = 0.3;   // radial clearance for hand-sliding FDM joints

// Every printed joint is closed with the same self-tapping screw.
// Pilots are through-holes, so the screw can never bottom out.
screw_clear_d      = 3.4;   // clearance hole
screw_pilot_d      = 2.5;   // pilot for M3 self-tapping in PLA / PETG
screw_len          = 10;    // thread length
screw_angles       = [-135, -45];  // both under the unit

/* ===== Indoor wall mount ===== */
mount_plate        = 140;   // square plate side
mount_plate_t      = 4;
mount_hole_d       = 5;     // wall screw clearance
mount_hole_spacing = 110;   // square pattern
mount_cup_wall     = 2.4;   // cup around the bay rear
mount_lip_h        = 5;     // cup height; bay screws go through it

/* ===== Motor bay (electronics INSIDE — no external pocket) ===== */
bay_od             = duct_od + 8;
bay_wall           = 2.6;
baffle_t           = 2.4;
baffle_offset      = 46;    // baffle front → bay front face (impeller zone)
elec_zone_h        = 46;    // bay rear → baffle (motor + pack)
bay_h              = baffle_offset + baffle_t + elec_zone_h;
bay_socket_len     = 12;    // cover skirt overlap past the impeller zone
boss_w             = 8;     // tangential width of the screw bosses

/* ===== Small pack (see docs/electronics.md) ===== */
batt_l             = 45;    // LiPo pouch 300–800 mAh 1S, lies flat on the shelf
batt_w             = 25;    // along the bay axis
batt_t             = 9;
batt_clear         = 0.4;   // per side
batt_wall          = 2;
velcro_w           = 10;    // strap width, along the bay axis

// TP4056 board: plane radial, USB-C looks out through the bay bottom
charge_port_w      = 13;    // cutout width, tangential: a standard USB-C overmold enters it
charge_port_h      = 13;    // cutout height, along the bay axis (overmold ≤ 12.4 × 6.5)
charge_port_z      = 18.5;  // cutout centre, from the bay rear face
pcb_t              = 1.0;   // board thickness
pcb_l              = 26;    // board length, radial
pcb_w              = 17;    // board width, along the bay axis
pcb_tie_w          = 2.5;   // small zip tie that keeps the board in its grooves

/* ===== Motor (buy; defaults = ChipDip R140-08500 5V card, shaft Ø2) ===== */
motor_body_d       = 21;
motor_body_l       = 39;
motor_shaft_d      = 2.0;
motor_shaft_len    = 10;    // not on the shop card — measure yours
motor_standoff     = 2;     // motor face → baffle when seated; a nose up to Ø12 goes through the hole
motor_saddle_gap   = 0.4;   // motor → saddle
motor_saddle_t     = 2.8;   // saddle / centring ring wall
motor_tie_w        = 2.5;   // zip tie width
motor_tie_z        = 10;    // front tie, from the motor rear face

/* ===== Printed impeller (wide overlapping blades, no blind disk) ===== */
impeller_od        = duct_id - 2.0;
impeller_baffle_gap = 0.3;  // hub bottom above the baffle
impeller_hub_d     = 20;
impeller_hub_h     = 8;
impeller_nose_h    = 3.2;
impeller_blade_n   = 9;     // Silent-like density
impeller_blade_t   = 1.0;   // paddle thickness (axial)
impeller_pitch_deg = 14;    // mild reverse blow; keeps ~cos(pitch) of the overlap
impeller_blade_w   = (impeller_od - impeller_hub_d) / 2 - 0.8;
impeller_shroud_t  = 1.0;
// Angular "заход": each paddle covers pitch + overlap when viewed along the axis.
// ~3–4 mm overlap at mid-radius → torch-opaque without a solid disk.
impeller_overlap_deg = 8;
impeller_r_hub     = impeller_hub_d / 2;
impeller_r_tip     = impeller_od / 2 - impeller_shroud_t;
impeller_blade_a   = 360 / impeller_blade_n + impeller_overlap_deg;
// Chord lengths (for docs / asserts); geometry uses rotate_extrude(angle=…)
impeller_chord_hub = 2 * impeller_r_hub * sin(impeller_blade_a / 2);
impeller_chord_tip = 2 * impeller_r_tip * sin(impeller_blade_a / 2);
set_screw_pilot_d  = 1.6;   // pilot for an M2 self-tapping screw
set_screw_clear_d  = 2.4;
set_screw_len      = 8;
set_screw_thread   = 3;     // engagement on the hub side

/* ===== Grille cover (Silent CZ-like square body) ===== */
cover_face         = 160;   // square outer body / face
cover_face_t       = 3.0;
cover_corner_r     = 12;
cover_body_wall    = 2.6;   // square shell wall (hides the round skirt)
cover_skirt_t      = 2.4;   // round mating skirt around the bay
// Deep enough that the square body reaches the wall plate — no bay cylinder
// visible between the cover and the wall (Silent flush look).
cover_wall_gap     = 1.0;   // square shell rear → wall_mount face
cover_skirt_h      = bay_h - cover_face_t - cover_wall_gap;
cover_trap_h       = 6;     // light-trap ring on the inner face
grille_bar_t       = 2.0;
grille_ring_n      = 5;
grille_spoke_n     = 8;
led_d              = 5.2;   // 5 mm LED press fit
led_offset         = 66;    // from the axis, +Y
led_boss_h         = 5;
wire_slot_w        = 3.2;   // LED wire passage: bay notch, cover wire rib slot, notch + channel
wire_slot_h        = 2.6;

/* ===== Outdoor ===== */
flange_side        = 140;
flange_t           = 4;
flange_hole_d      = 5;
flange_hole_span   = 110;
flange_stub_h      = 6;
flange_socket_len  = 6;     // spigot inside the louver tube
flange_socket_wall = 2.6;
flange_pad_t       = 3.4;   // screw pads on the spigot bore
pipe_len           = 120;   // louver zone + pipe body
louver_count       = 6;
louver_t           = 1.6;
louver_angle       = 42;    // degrees from the duct axis (prints without support)
louver_zone_len    = 28;
// Tip stop lip (printed into the pipe) + separate fine mesh disc (outdoor_mesh).
mesh_lip_t         = 1.0;   // axial thickness of the tip stop ring
mesh_lip_w         = 1.6;   // radial inward catch for the mesh disc
mesh_fine_t        = 1.4;   // printable fine mesh disc thickness
mesh_fine_pitch    = 3.0;   // square cell pitch (≈2.1 mm openings with bar 0.9)
mesh_fine_bar      = 0.9;   // lattice bar (≥ 2× 0.4 mm nozzle)
mesh_fine_frame    = 2.2;   // solid rim of the mesh disc
pipe_seat_len      = 10;    // pipe rear ring inside the louver front
pipe_seat_t        = 5.0;
blind_cone_h       = 44;    // insect / depth cone inside the pipe
blind_cone_wall    = 1.6;
collar_h           = 8;    // lip over the mesh end
collar_overhang    = 1.5;
retainer_h         = 8;     // backing ring clamps outdoor_mesh against the tip lip
outdoor_screw_angles = [0, 180];

/* ===== Preview helpers ===== */
explode            = 0;     // mm; set > 0 in assembly_preview
$fn                = 64;

/* ===== Derived mating dimensions (do not edit) ===== */
bay_r_in           = bay_od / 2 - bay_wall;
baffle_z           = elec_zone_h;                        // baffle rear face
bay_front_z        = baffle_z + baffle_t;                // baffle front face
impeller_z         = bay_front_z + impeller_baffle_gap;  // hub bottom
shaft_in_hub       = motor_shaft_len - motor_standoff - baffle_t - impeller_baffle_gap;
set_screw_z        = shaft_in_hub - 1;  // high enough for the hex key
// Deep enough for a motor seated flush on the baffle (standoff 0): the shaft must
// never bottom out before the set screw fixes the impeller height
bore_depth         = motor_shaft_len - baffle_t - impeller_baffle_gap + 0.8;
motor_rear_z       = baffle_z - motor_standoff - motor_body_l;
saddle_r_in        = motor_body_d / 2 + motor_saddle_gap;
saddle_r_out       = saddle_r_in + motor_saddle_t;
shelf_y            = saddle_r_out + 8;                   // battery shelf, +Y side
pocket_z1          = batt_wall + batt_w + 2 * batt_clear + batt_wall;
tie_slot           = motor_tie_w + 1.1;                  // slot for a zip tie
bay_screw_z        = mount_lip_h / 2;                    // bay coordinates
cover_screw_z_bay  = bay_h - baffle_offset - bay_socket_len / 2 + 1;
cover_screw_z      = cover_face_t + bay_h - cover_screw_z_bay;  // print coordinates
impeller_shroud_h  = impeller_hub_h + impeller_nose_h;   // as tall as the clipped blades
wire_slot_z        = cover_face_t - 0.5 + led_boss_h - 0.8 - wire_slot_h;  // print coordinates
led_hole_depth     = wire_slot_z + wire_slot_h - 0.2;
flange_z_louver    = flange_t + flange_stub_h;           // louver rear face, from the wall
pipe_z_louver      = louver_zone_len - pipe_seat_len;    // pipe rear ring start
pipe_body_len      = pipe_len - louver_zone_len;
mesh_fine_od       = duct_id - 2 * fit_slide;          // slides in the pipe bore
mesh_lip_id        = duct_id - 2 * mesh_lip_w;         // tip opening the mesh butts against
mesh_seat_z        = pipe_body_len - mesh_lip_t - mesh_fine_t;  // mesh rear face
pipe_cone_z        = mesh_seat_z - retainer_h - 1;     // cone base; 1 mm gap before retainer
bay_spigot_r       = bay_od / 2 - 0.6;                   // bay rear, sits in the mount cup
mount_cup_r_in     = bay_spigot_r + fit_slide;
cover_skirt_id     = bay_od + 2 * fit_slide;
cover_trap_id      = duct_id - 1;
cover_trap_od      = bay_od - 2 * bay_wall - 0.6;
cover_trap_z1      = cover_face_t + cover_trap_h;                  // trap ring rear, print coordinates
bay_trap_z1        = bay_front_z + 3;                              // bay light trap front, bay coordinates
wire_rib_r_in      = impeller_od / 2 + 1.2;     // LED wire rib on the cover skirt (inner face, +Y)
wire_rib_z0        = bay_trap_z1 + 1;            // its rear end, bay coordinates; 1 mm in front of the bay
wire_slot_r0       = bay_r_in;                   // wire slot inner face; its outer face is the skirt wall

assert(wire_rib_r_in - impeller_od / 2 >= 1.0, "LED wire rib fouls the impeller");
// The slot bites 0.2 mm into the skirt (no coplanar face) and must leave 1 mm of it
assert(
    wire_slot_r0 + wire_slot_h + 0.2 <= cover_skirt_id / 2 + cover_skirt_t - 1.0,
    "LED wire slot cuts through the cover skirt"
);

assert(impeller_od + 2 * fit_slide < cover_trap_id, "Impeller does not pass the cover trap ring");
assert(motor_rear_z >= 4, "No room behind the motor for the stop tie: check motor_body_l / elec_zone_h");
assert(shaft_in_hub >= 4, "Motor shaft too short for the set screw: check motor_shaft_len / motor_standoff");
assert(set_screw_z > motor_shaft_d / 2 + set_screw_pilot_d / 2, "Set screw misses the shaft");
assert(
    impeller_hub_d / 2 - (set_screw_len - set_screw_thread) > motor_shaft_d / 2 + 1,
    "Set screw leaves no thread on the shaft: shorten set_screw_len"
);
assert(impeller_overlap_deg > 0,
       "Need blade overlap (заход) for torch opacity without a blind disk");
assert(
    impeller_hub_h / 2 + impeller_chord_tip / 2 * cos(impeller_pitch_deg)
        >= impeller_shroud_h - 0.1,
    "Blade tips do not reach the top of the shroud: raise overlap / chord"
);
assert(impeller_z + set_screw_z - 1 > bay_front_z,
       "No room for the hex key at the set screw: raise set_screw_z");
assert(pipe_cone_z - blind_cone_h > pipe_seat_len + 6, "Cone tip hits the pipe seat collar");
assert(mesh_fine_od > mesh_lip_id + 1.0, "Mesh disc does not catch on the tip lip");
assert(mesh_fine_pitch - mesh_fine_bar >= 1.6, "Mesh openings too small to print cleanly");
assert(mesh_fine_bar >= 0.8, "Mesh bars thinner than a 0.4 mm nozzle can print");
assert(pocket_z1 + 4 <= baffle_z, "Battery pocket hits the baffle");
assert(
    batt_l + 2 * (batt_clear + batt_wall) <
        2 * sqrt(bay_r_in ^ 2 - (shelf_y + 2 + batt_t + batt_clear + 1) ^ 2),
    "Battery pocket is wider than the bay"
);
assert(pcb_w + 4 <= elec_zone_h - 4, "TP4056 board does not fit behind the baffle");
assert(charge_port_h / 2 + 0.5 < pcb_w / 2 - 1.2, "USB-C cutout runs into the board grooves");
assert(
    cover_screw_z_bay - boss_w / 2 > bay_front_z - bay_socket_len &&
        cover_screw_z_bay + 2 < bay_front_z,
    "Cover screws fall outside the skirt overlap"
);
assert(
    wire_slot_z + wire_slot_h < cover_trap_h + cover_face_t - 0.5,
    "LED wire channel misses the cover trap ring"
);
