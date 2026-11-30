# Assembly and masking checklist

## Print settings (starting point)

| Part | Material | Orientation | Notes |
|------|----------|-------------|-------|
| wall_mount, motor_bay, grille_cover, impeller | PLA+ or PETG | Flat on back/face | Impeller: hub flat on bed, supports for blades if needed |
| outdoor_* | PETG or ASA | Flange on bed / pipe standing | UV for outdoor |
| mesh_retainer | PETG | Flat | Optional if using printed mesh |

Layer 0.2 mm, 3–4 perimeters, 25–40% infill. Snaps: print with `snap_gap` as-is; sand if tight.

## Indoor order

1. Mount motor on posts behind baffle; place LiPo in cradle, TP4056+boost+RF on shelf; route USB-C to bottom cutout.
2. Pass motor/LED wires through baffle holes.
3. Press impeller on shaft; CA / set screw.
4. Snap `motor_bay` onto flat `wall_mount` (no external battery box).
5. Wire LED in `grille_cover`; snap cover onto bay.
6. Mount plate to wall (4× anchors). **Do not drill a through duct.**

## Outdoor order

1. Snap `outdoor_louvers` onto `outdoor_flange`.
2. Push `outdoor_pipe` into louvers lip; optional `mesh_retainer` if using purchased mesh over printed grid.
3. Mount flange to exterior wall coaxially with indoor unit (visual only).

## Paint / look

- Interiors of both assemblies: **matte black** (baffle, false wells, behind louvers, disk behind mesh).
- Exterior: match real vent / facade color.
- Impeller: dark gray/black so gaps disappear.

## Flashlight test (must pass)

1. Indoor, motor **off**: shine torch through grille → must not reveal plaster/blank wall; see dark cavity / blade faces only.
2. Indoor, motor **on**: weak airflow OK; strong room blow = increase pitch only slightly or accept as-is for stealth.
3. Outdoor: torch into mesh → louvers + black disk hide the wall; no “end of tunnel” white wall.

## Service

- Remove grille on snaps to access impeller/motor.
- Power only via RF remote (no cover contacts).
