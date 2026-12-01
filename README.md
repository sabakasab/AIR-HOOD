# Fake air hood (Ø100) — 3D printable

Wall-mount **decorative** exhaust: indoor grille + motor/LED, outdoor pipe with louvers and mesh. No through-hole in the wall. Looks like a real duct; flashlight tests should not reveal the fake.

CAD source: **OpenSCAD** (`openscad/`). For **SolidWorks**, use [docs/dimensions.md](docs/dimensions.md) or import STL as reference mesh.

## Parts

Every STL in `stl/` is exported **in its print orientation** — slice it as it lands.

| STL / scad | Role | Print as exported |
|------------|------|-------------------|
| `wall_mount` | Indoor plate with a centring cup for the bay | plate on the bed |
| `motor_bay` | Rear cup: light trap, baffle, motor saddle, battery pocket, TP4056 frame, screw bosses | light trap down |
| `impeller` | 7 swept blades between the hub and a full-height tip shroud | hub down |
| `grille_cover` | Square face, grille, LED boss, wire rib, screw skirt | face down |
| `outdoor_flange` | Outdoor square base (blind well), duct stub, louver spigot | plate on the bed |
| `outdoor_louvers` | Fixed 42° louvers near the wall | as is |
| `outdoor_pipe` | Pipe + tip lip + blind cone + louver seat ring | tip down |
| `outdoor_mesh` | Fine square-cell mesh disc for the pipe tip | flat |
| `mesh_retainer` | Clamp ring for `outdoor_mesh` (or a bought disc) | flat |

## Quick start

Everything runs on the operator's laptop; there is no CI.

```bash
python3 -m pip install numpy scipy    # both check scripts need them
./scripts/export_stl.sh               # STLs -> stl/, then the mesh gate (≈8 min)
./scripts/check_fit.sh                # interference probes (≈4 min, one OpenSCAD per core)
```

Needs `openscad` in `PATH` (or set `OPENSCAD=/path/to/openscad`). `check_fit.sh` starts one
OpenSCAD per core; set `JOBS=4` to leave the laptop responsive. Slice `stl/*.stl`.

After buying the motor, board and battery: measure them, put the real values into
`openscad/config.scad`, correct the bought-part envelopes in `openscad/check_fit.scad`
if your parts differ from the defaults, then re-run both scripts and re-export.

## Gates

- `scripts/check_stl.py` — every part must be exactly **one closed shell**: a second
  positive-volume shell (an island that would print as loose debris) fails, a sealed
  internal void is allowed. Also checks non-manifold and misoriented edges.
- `scripts/check_fit.sh` — renders 15 interference probes from `openscad/check_fit.scad`
  (part/part, part/bought part, impeller insertion path, LED wire path) and fails on any
  overlap volume. Face-to-face contact passes.
- `assert()` block at the end of `config.scad` — guards the mating dimensions; OpenSCAD
  renders nothing when one trips, and `export_stl.sh` treats any diagnostic as an error.

## Design decisions

- **Indoor + outdoor**, visually coaxial, mechanically independent.
- **Joints**: sliding fits with 0.3 mm radial clearance, closed with M3×10 self-tapping
  screws into Ø2.5 through-pilots (8 screws in total). No snaps, no spring contacts.
- **Electronics inside** the bay behind a light-blocking baffle; no external box.
- **RF remote** keyfob switches motor + LED together. The motor runs straight off the
  1S LiPo cell — no boost converter.
- **Printed impeller**, 15° pitch, 7 blades with a full-height tip shroud: weak airflow,
  nothing of the baffle or the wall visible through the grille.
- **LED wires** run in a closed path: baffle notch → bay front notch → slot in the cover
  wire rib → notch in the trap ring → channel to the LED.
- **Outdoor**: fixed louvers near the wall + printable fine mesh disc at the tip + blind cone behind it.

## Docs

- [docs/dimensions.md](docs/dimensions.md) — sizes, fits, screw joints, material
- [docs/electronics.md](docs/electronics.md) — BOM and wiring
- [docs/shopping.md](docs/shopping.md) — what to buy in Moscow (Russian)
- [docs/assembly.md](docs/assembly.md) — print settings, assembly order, flashlight checklist

## Preview

Open `openscad/assembly_preview.scad` in OpenSCAD (F6 to render). `explode` (default 60 mm)
spaces the parts, `show_env` adds the bought motor/battery/board, `upright` stands the
scene as it hangs on the wall (+Y up).

Headless render of the assembled unit:

```bash
openscad -o preview.png --imgsize=1600,1000 --projection=p --viewall --autocenter \
  --camera=700,-600,330,0,0,0 -D upright=true -D explode=0 openscad/assembly_preview.scad
```
