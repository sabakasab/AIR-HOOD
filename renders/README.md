# Renders

Generated from current OpenSCAD models (`./scripts/render_views.sh`).

Preview quality (OpenCSG), not full CGAL `--render`. Re-run after model changes.

## Parts (`parts/`)

Each printable part: **iso** / **front** / **top** / **side**.

| Part | Files |
|------|-------|
| `wall_mount` | `wall_mount_{iso,front,top,side}.png` |
| `motor_bay` | `motor_bay_*.png` |
| `impeller` | `impeller_*.png` |
| `grille_cover` | `grille_cover_*.png` |
| `outdoor_flange` | `outdoor_flange_*.png` |
| `outdoor_louvers` | `outdoor_louvers_*.png` |
| `outdoor_pipe` | `outdoor_pipe_*.png` |
| `outdoor_mesh` | `outdoor_mesh_{iso,front,top,side}.png` |
| `mesh_retainer` | `mesh_retainer_*.png` |
| `impeller` (extra) | `impeller_back.png` — bed / baffle face |

## Assembly (`assembly/`)

| File | View |
|------|------|
| `assembly_explode_iso.png` | Exploded isometric (`explode=60`, env motor/batt/PCB) |
| `assembly_explode_front.png` | Exploded ortho |
| `assembly_explode_top.png` | Exploded top |
| `assembly_explode_section.png` | Exploded wall-section (duct axis horizontal) |
| `assembly_seated_iso.png` | Seated isometric |
| `assembly_seated_iso2.png` | Seated iso, alternate azimuth |
| `assembly_seated_section.png` | Seated wall-section |
| `assembly_seated_side.png` | Seated ortho side |
| `assembly_seated_front.png` | Seated ortho along duct |
| `assembly_seated_back.png` | Seated from outdoor end |

Colors follow `assembly_preview.scad` (white cover, blue mount/bay, dark outdoor, red motor, gold battery, green PCB).
