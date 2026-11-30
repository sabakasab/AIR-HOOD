# Critical dimensions (SolidWorks / OpenSCAD)

All values in mm. Source of truth: `openscad/config.scad`.

## Global

| Parameter | Value | Notes |
|-----------|------:|-------|
| duct_od | 100 | Nominal duct outer diameter |
| duct_wall | 2.4 | Printed wall |
| duct_id | 95.2 | duct_od − 2×wall |

## Indoor

| Part | Parameter | Value |
|------|-----------|------:|
| wall_mount | plate side | 140 |
| wall_mount | plate thickness | 4 |
| wall_mount | screw holes Ø | 5 |
| wall_mount | hole spacing (square) | 110 |
| wall_mount | stub ring height | 8 |
| wall_mount | electronics pocket | 70 × 55 × 28 |
| motor_bay | outer Ø | 108 |
| motor_bay | height | ~90 (46+2.4+42) |
| motor_bay | baffle from front | 46 |
| motor_bay | impeller→baffle gap | 10 |
| motor_bay | elec zone behind baffle | 42 |
| motor_bay | battery cradle | 45×25×9 LiPo |
| motor_bay | baffle thickness | 2.4 |
| wall_mount | external elec pocket | removed |
| impeller | style | Silent-like axial, tip shroud, nose |
| impeller | outer Ø | ~93.2 |
| impeller | hub Ø / height | 22 / 18 (+ nose 6) |
| impeller | blade count | 7 |
| impeller | pitch / sweep | 15° / 28° |
| impeller | shaft bore | 2.0 (+0.15), flat optional |
| grille_cover | face | square 160, corner R12 |
| grille_cover | rings / spokes | 5 / 8 |
| grille_cover | LED hole | 5.2 |

## Outdoor

| Part | Parameter | Value |
|------|-----------|------:|
| flange | square side | 140 |
| flange | thickness | 4 |
| flange | hole spacing | 110 |
| louvers | zone length | 28 |
| louvers | count | 6 |
| louvers | angle | 42° |
| pipe | total length (config pipe_len) | 120 |
| mesh | style | 5 rings + 24 spokes (fine visual mask) |
| mesh | bar | 0.9 |

## Snap fits

| Parameter | Value |
|-----------|------:|
| snap_w / snap_h / snap_t | 8 / 3.2 / 1.6 |
| snap_overhang | 1.2 |
| snap_gap | 0.25 |
| snap_count | 4 (90° spacing) |

## SolidWorks workflow

1. Import STL as Mesh Body for reference, or rebuild solids from this table.
2. After buying the motor: update `motor_*` and `impeller` shaft in `config.scad`, re-export, or edit SW mates to match datasheet.
3. Keep indoor/outdoor coaxial visually; there is **no** through-wall solid connection.
