# Critical dimensions (SolidWorks / OpenSCAD)

All values in mm. Source of truth: `openscad/config.scad` (derived values are computed
there). `docs/assembly.md` explains the joints, `docs/electronics.md` the bought parts.

## Conventions

- **Bay coordinates** (indoor): z = duct axis, z = 0 at the bay rear face (it sits against
  the wall plate), +z toward the room. +Y is up when the hood hangs on the wall.
- **Flange coordinates** (outdoor): z = 0 at the exterior wall surface, +z outward.
- **Print orientation**: every STL in `stl/` lies on the bed as it has to be printed —
  not in assembly orientation. See the "STL frame" table before importing into a CAD.
- `$fn = 64`: every circle is a 64-gon (inscribed, Ø100 measures 99.94 across flats).

## Global

| Parameter | Value | Notes |
|-----------|------:|-------|
| duct_od | 100 | nominal duct |
| duct_wall | 2.4 | printed wall |
| duct_id | 95.2 | duct_od − 2 × wall |
| fit_slide | 0.3 | radial clearance of every sliding joint |
| Joint screw | M3×10 self-tapping | Ø3.4 clearance hole, Ø2.5 through-pilot |
| Set screw | M2×8 DIN 913 | Ø2.4 clearance, Ø1.6 pilot |

## Indoor — stack in bay coordinates

| Element | z | Section / size |
|----------|---|----------------|
| Wall plate (behind the bay) | −4 … 0 | 140 × 140, 4 × Ø5 on a 110 square; centring cup ID 107.4 × 5 high (z 0 … 5), wall 2.4; blind conical well 2 deep on the room side |
| Bay rear spigot | 0 … 5.5 | Ø106.8, sits in the plate cup |
| Bay shell | 0 … 48.4 | OD 108, bore Ø102.8 (wall 2.6) |
| Screw bosses, 2 off at −135° / −45° | 0 … 46.5 | radial 7.9 (r 43.7 … 51.6), 8 wide; full height |
| Electronics zone | 0 … 46 | motor saddle, battery pocket, TP4056 frame; open rear, closed by the plate |
| Baffle | 46 … 48.4 | Ø104.8, t 2.4, Ø12 hole for the motor nose |
| Light trap, bay | 47.9 … 51.4 | ID 94.0, OD 103.8, fused into the shell |
| Impeller | 48.7 … 63.7 | Ø93.2, hub bottom 0.3 above the baffle (see below) |
| Cover skirt = duct wall of the impeller zone | 33.4 … 91.9 | ID 108.6, OD 113.4; overlaps the bay shell by 15 mm |
| Light trap, cover | 85.4 … 91.9 | ID 94.2, OD 102.2 |
| Cover face | 91.4 … 94.4 | 160 × 160, R12, t 3.0 |
| LED boss | 86.4 … 91.9 | Ø9.2 at y = +66 on the back of the face |
| **Total depth from the wall** | | **98.4** (4 plate + 94.4) |

Screw joints, indoor (all M3×10, at −135° / −45°, i.e. both from below):

| Joint | Holes | z (bay) |
|-------|-------|--------:|
| Bay → wall plate | Ø3.4 through the cup wall (r 53.7 … 56.1), Ø2.5 pilot in the spigot / boss (r 43.7 … 53.5) | 2.5 |
| Cover → bay | Ø3.4 through the skirt (r 54.2 … 56.7), Ø2.5 pilot in the shell / boss (r 43.6 … 54.1) | 43.4 |

Inside the electronics zone:

- **Motor saddle**: half-ring open toward −Y, r 10.9 … 13.7, z 0 … 46.5; the motor
  (≤ Ø21 × 39) slides in from behind, its face 2 mm behind the baffle, nose through the
  Ø12 hole. Zip-tie slots 3.6 wide at z 15 (clamp on the body) and z 3.5 (stop behind
  the motor).
- **Battery**: LiPo pouch ≤ 45 × 25 × 9 flat on a shelf at y = 21.7 (+Y side); 0.4
  clearance per side, walls 2, pocket z 0 … 29.8; two 2 × 2.2 slots at x = ±8 for a
  10 mm velcro strap.
- **TP4056**: board ≤ 26 × 17 × 1.0 on edge (its plane is radial), grooves 1.2 wide on
  the long edges, board z 10 … 27. USB-C looks out at z = 18.5 through a 13 × 13 cutout
  at the bay bottom (−Y). Components at least 1.5 mm from the long edges and at most
  3 mm tall; end towers take a 2.5 mm zip tie.
- **LED wire path** (top, +Y), wire bundle ≤ 2.4: baffle notch and bay front notch 3.2
  wide (x ±1.6), r 48.8 … 54.4, z 45.9 … 51.5 → slot in the cover wire rib 3.2 wide,
  r 51.4 … 54.6, z 52.3 … 85.5 → notch behind the cover trap ring, r 47.1 … 54.6,
  z 85.3 … 87.8 → channel 3.2 × 2.6, z 87.7 … 90.3, from y 45.1 to the LED at y 66.

Impeller (hub bottom = z 0 here, sits at bay z 48.7):

| Feature | Value |
|---------|------:|
| Tip shroud | OD 93.2, height 11.2, wall 1.0 (ID 91.2) |
| Hub | Ø20 × 8, conical nose +3.2 |
| Blades | 9 paddles, t 1.0, angular width 48° (40° pitch + 8° заход ≈ 4 mm at mid-r), pitch 14°, root rib; no blind disk |
| Shaft bore | Ø2.15 × bore_depth, blind |
| Set screw | M2×8, between two blades |

Grille cover (print coordinates: face outer surface = z 0; assembly = flip about **Y**,
face outer at bay z 94.4):

| Feature | Value |
|---------|------:|
| Face | 160 × 160, R12, t 3.0 |
| Grille opening | Ø94.2: 5 rings + 8 spokes + Ø12 centre, bars 2.0 wide × 2.0 tall (spokes 1.4) |
| Skirt | ID 108.6, OD 113.4, z 2.5 … 61 |
| Light trap ring | ID 94.2, OD 102.2, z 2.5 … 9 |
| LED | hole Ø5.2 × 6.5 from the front at (0, +66); boss Ø9.2 × 5 on the back |
| Wire channel | 3.2 × 2.6 at z 4.1 … 6.7, y 45.1 … 67.5 |
| Wire rib on the skirt inner face, +Y | x ±3, r 47.8 … 54.6, z 9 … 42; slot 3.2 wide, r 51.4 … 54.6, z 8.9 … 42.1 |
| Screw holes | Ø3.4 at −135° / −45°, z 54 (bay z 43.4) |

## Outdoor — stack in flange coordinates

| Element | z | Section / size |
|----------|---|----------------|
| Flange plate | 0 … 4 | 140 × 140, 4 × Ø5 on a 110 square; blind conical well 2 deep |
| Stub | 4 … 10 | OD 100, ID 89.8 |
| Spigot | 10 … 16 | OD 94.6, ID 89.4; screw pads 3.4 radial × 8 wide at 0° / 180° |
| Louvers | 10 … 38 | tube OD 100 / ID 95.2, 28 long; 6 slabs 1.6 thick at 42° to the axis, z 16.3 … 28 |
| Pipe rear ring | 28 … 39 | OD 94.6, ID 84.6 (10 inside the louvers + 1 fused into the body) |
| Seat collar | 38 … 46 | OD 97.6, bore tapered Ø85.0 → Ø97.8 |
| Pipe body | 38 … 130 | OD 100, ID 95.2 |
| Blind cone | 74.6 … 118.6 | 44 tall, wall 1.6, tip Ø8 at the wall side, base Ø95.6 |
| Tip lip | 129 … 130 | wall OD 100, opening Ø92.0; catches `outdoor_mesh` |
| outdoor_mesh | 127.6 … 129 | OD 94.6, t 1.4; square lattice pitch 3.0 / bar 0.9, rim 2.2 |
| Collar lip | 122 … 130 | OD 103 |
| mesh_retainer | 119.1 … 127.1 | OD 94.6, ID 89.8, 8 long; clamps the mesh against the tip lip |
| **Total from the wall** | | **130** |

Screw joints, outdoor (all M3×10, at 0° / 180°):

| Joint | Holes | z (flange) |
|-------|-------|-----------:|
| Louvers → flange | Ø3.4 through the louver tube, Ø2.5 pilot in the spigot pad | 13 |
| Pipe → louvers | Ø3.4 through the louver tube, Ø2.5 pilot through the pipe ring | 33 |
| Both plates → wall | 4 + 4 screws in Ø5 holes | 110 square |

## Fits

| Joint | Male | Female | Clearance |
|-------|------|--------|----------:|
| Bay spigot → plate cup | Ø106.8 | Ø107.4 | 0.3 radial |
| Bay shell → cover skirt | Ø108 | Ø108.6 | 0.3 radial |
| Flange spigot / pipe ring / retainer → bores | Ø94.6 | Ø95.2 | 0.3 radial |
| Impeller → bay light trap | Ø93.2 | Ø94.0 | 0.4 radial |
| Impeller → cover light trap | Ø93.2 | Ø94.2 | 0.5 radial |
| Impeller hub → baffle | | | 0.3 axial |
| Motor → saddle | Ø21 | Ø21.8 | 0.4 radial |
| Shaft → hub bore | Ø2.0 | Ø2.15 | 0.075 radial |
| LED → cover hole | Ø5.0 | Ø5.2 | press fit |
| TP4056 → grooves | 1.0 | 1.2 | 0.1 per side |
| LiPo pouch → pocket | ≤ 45 × 25 × 9 | | 0.4 per side |
| USB-C plug → bay cutout | overmold ≤ 12.4 × 6.5 | 13 × 13 | straight plug only |

## STL frame and material

`z = a − z'` means the STL is the assembly part turned over; the bed is at STL z = 0.

| Part | STL frame vs. coordinates above | Volume, cm³ | PLA at 1.24 g/cm³ | Size in the slicer |
|------|---------------------------------|------------:|------------------:|--------------------|
| wall_mount | same (plate on the bed) | 70.31 | 87 g | 140 × 140 × 9 |
| motor_bay | z = 51.4 − bay z (light trap down) | 94.98 | 118 g | 108 × 108 × 51.4 |
| impeller | same (hub on the bed) | 13.98 | 17 g | Ø93.2 × 11.2 |
| grille_cover | same as print coordinates (face down) | 116.59 | 145 g | 160 × 160 × 61 |
| outdoor_flange | same (plate on the bed) | 80.89 | 100 g | 140 × 140 × 16 |
| outdoor_louvers | same as louver coordinates (z 0 … 28) | 33.03 | 41 g | 100 × 100 × 28 |
| outdoor_pipe | z = 92 − pipe z (tip down); pipe z 0 = flange z 38 | (re-export) | | 103 × 103 × 102 |
| outdoor_mesh | flat | (re-export) | | Ø94.6 × 1.4 |
| mesh_retainer | same | 5.55 | 7 g | 94.6 × 94.6 × 8 |

Volumes are the solid mesh; a 20–30 % infill print weighs roughly half of that. The
outdoor parts are better in PETG / ASA (sun and temperature).

## SolidWorks workflow

1. Import `stl/*.stl` as mesh bodies for reference, or rebuild the solids from the tables
   above. Place them with the "STL frame" column — three of them are exported upside down.
2. Keep the fits and screw-joint tables if you change the model; they are what
   `scripts/check_fit.sh` probes in OpenSCAD.
3. After buying the motor: set `motor_*` in `config.scad` and re-export, or edit the SW
   mates to the measured body and shaft.
4. Indoor and outdoor are coaxial for the eye only; there is **no** through-wall solid
   connection.
