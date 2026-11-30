# Fake air hood (Ø100) — 3D printable

Wall-mount **decorative** exhaust: indoor grille + motor/LED, outdoor pipe with louvers and mesh. No through-hole in the wall. Looks like a real duct; flashlight tests should not reveal the fake.

CAD source: **OpenSCAD** (`openscad/`). For **SolidWorks**, use [docs/dimensions.md](docs/dimensions.md) or import STL as reference mesh.

## Parts

| STL / scad | Role |
|------------|------|
| `wall_mount` | Indoor plate, stub ring, electronics pocket |
| `motor_bay` | Motor posts, light-blocking baffle, snaps |
| `impeller` | Printed low-pitch dense blades |
| `grille_cover` | Grille + LED boss + snaps |
| `outdoor_flange` | Outdoor square base (blind well) |
| `outdoor_louvers` | Fixed ~42° louvers near wall |
| `outdoor_pipe` | Pipe + fine mesh + blind disk |
| `mesh_retainer` | Optional clamp for purchased mesh |

## Quick start

```bash
./scripts/export_stl.sh
```

Requires `openscad` in `PATH`. Then slice `stl/*.stl`.

Tune motor shaft and mounts in `openscad/config.scad` after you buy the motor, then re-export.

## Design decisions

- **Indoor + outdoor**, visually coaxial, mechanically independent.
- **Hidden snap fits** between indoor plastics; no spring contacts.
- **RF remote** keyfob controls motor + LED (no wall switch).
- **Printed impeller**, ~12° pitch, dense blades — weak airflow, hard to see the baffle/wall through gaps.
- **Outdoor**: fixed louvers near the wall + fine mesh at the tip + black disk behind mesh.

## Docs

- [docs/dimensions.md](docs/dimensions.md) — sizes for SolidWorks
- [docs/electronics.md](docs/electronics.md) — BOM and wiring
- [docs/shopping.md](docs/shopping.md) — what to buy in Moscow shops
- [docs/assembly.md](docs/assembly.md) — print, assemble, flashlight checklist

## Preview

Open `openscad/assembly_preview.scad` in OpenSCAD (F5). Set `explode` for a spaced view.
