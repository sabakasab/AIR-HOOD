# Fake air hood — project memory

This file is the only place where the assistant keeps memory about this project:
read it at the start of a session, write changes here and nowhere else (user's rule).

## Idea

Wall-mounted **fake** kitchen/room exhaust for 3D print. Two independent assemblies (indoor / outdoor) look like a Ø100 duct through the wall, but there is **no** through-hole. Indoor spins a quiet weak impeller + status LED; outdoor looks like a real vent tip. A torch test must not reveal the fake.

## Decisions (current)

- CAD: OpenSCAD parametric → STL (`./scripts/export_stl.sh`). **No CI** — everything is built on the operator's laptop (the user dropped `.gitlab-ci.yml`). SolidWorks: rebuild from `docs/dimensions.md` or import an STL as reference.
- Ø100 nominal duct. STLs are exported **in print orientation**; `stl/` is gitignored, the operator exports locally.
- Indoor: `wall_mount` + `motor_bay` + `impeller` + `grille_cover`: **square Silent shell** (160 mm, wall `cover_body_wall`) hides the round skirt and reaches the wall plate (`cover_skirt_h = bay_h - face - gap`); grille + LED on the face; USB-C window on −Y. No exposed cylinder on a flat plate (looked like a missing wall insert).
- Outdoor: `outdoor_flange` + `outdoor_louvers` (42°, near the wall) + `outdoor_pipe` (tip lip, blind cone, seat collar) + printable fine square mesh `outdoor_mesh` (pitch 3 mm / bar 0.9, clamped by `mesh_retainer`). Bought mosquito disc is optional fallback.
- **Joints**: sliding fits, 0.3 mm radial clearance (`fit_slide`), closed with M3×10 self-tapping screws into Ø2.5 through-pilots (8 screws). No snaps, no spring contacts.
- **Impeller**: no blind disk — 9 wide paddle blades with circumferential **заход** (`impeller_overlap_deg` 8 → ~4 mm at mid-radius), tip shroud, ~17 g PLA. Torch opacity from blade overlap when viewed along the axis. M2×8 set screw. Printed hub-down.
- Motor is bought (shaft motor only). Defaults = ChipDip R140-08500 5 V (Ø21 × 39, shaft Ø2) — enough for the ~17 g overlapping impeller; same-envelope stronger 140-class only if a print comes out heavier. Shopping: `docs/shopping.md` (Russian).
- Control: **RF remote** (receiver 3.0–4.2 V, toggle mode), motor + LED together, no switch on the housing, master switch inside the bay.
- Power: 1S LiPo pouch 300–800 mAh with protection, TP4056 Type-C with protection, RPROG 3.9 kΩ (600–800 mAh) or 5.1 kΩ (300–500 mAh). **No boost**: the motor runs straight off the cell.
- LED wires in a closed path: baffle notch → bay front notch → slot in the cover wire rib (+Y) → notch in the cover trap ring → channel to the LED. Probed by `wire_path`.

## Rejected

- Hidden snap fits (stem strain 28 %, pockets cut air) → screws.
- Spring/pogo contacts in the cover; stock PC-fan impeller (too much airflow, visible gaps); always-on without remote as the primary UX; visible wall switch.
- Boost converter, 12 V-only receiver, 220 V relay, 18650 cell, micro-USB TP4056, right-angle USB-C plug — see «Что не брать» in `docs/shopping.md`.

## Model conventions

- Two coordinate frames: **bay coordinates** for the indoor parts (z = 0 at the bay rear face, +Y up = LED and battery side) and **flange coordinates** for the outdoor parts (z = 0 at the wall). Numbers: `docs/dimensions.md`.
- Assembly: bay at `mount_plate_t`; cover at `mount_plate_t + bay_h` flipped with `rotate([0, 180, 0])` — about **Y, never X**, the LED side must stay up; impeller at `mount_plate_t + impeller_z`.
- Print z is mirrored inside the cover (`cover_face_t + bay_h − bay z`) and the pipe (`pipe_body_len − pipe z`); keep that in mind when moving a feature.
- `$fn = 64`; `assert()` block at the end of `config.scad` guards the mating dimensions. Never assert on float equality.
- The impeller is clipped to `impeller_od` by an `intersection()` — keep it: the swept blades alone overshoot the nominal OD.

## Gates — run both after any change to the model

- `./scripts/export_stl.sh` (≈8 min): exports STLs (incl. `outdoor_mesh`), any OpenSCAD diagnostic is an error, then `scripts/check_stl.py` (<1 s): exactly one closed shell per part (a sealed void is fine, an island is not), non-manifold / misoriented / degenerate faces, all lowest vertices on z = 0. `SKIP_STL_CHECK=1` skips the mesh gate.
- `./scripts/check_fit.sh` (≈4 min, one OpenSCAD per core, `JOBS=n` limits): 17 `intersection()` probes from `openscad/check_fit.scad` (incl. `mesh_in_pipe` / `retainer_on_mesh`). Fails on an overlap volume > 0.01 mm³ **and** on a probe that did not render cleanly (tripped assert, crash).
- Clean probes: an empty object exits 1 with "Current top level object is empty"; face-to-face contact exits 0 and warns "may not be a valid 2-manifold". Both pass — do not "fix" the script to treat them as errors.
- State after the review fix pass: parts one shell on the bed; fit probes cover indoor + outdoor mates (incl. `mesh_in_pipe`).

## OpenSCAD 2021.01 quirks met here

- Operands of a boolean are snapped to a 2^-20 mm grid when they enter CGAL: non-dyadic sizes (2.4, 0.3, 1.6 …) are cut by up to 1 µm. A face that must be coplanar with an exact plane — the bed face after a flip — has to come from **one** cutter. The pipe's mesh end is therefore trimmed flush by a single cylinder at `pipe_body_len`; bars cut from stock alone left a 0.4 µm step that split the bed face into slivers.
- A tripped `assert()` renders the part empty (exit 1, `ERROR: Assertion`); `export_stl.sh` reports it instead of exporting nothing silently.
- STL output is not byte-reproducible — compare geometry, not sha256.
- More than ~8–10 parallel OpenSCAD processes contend and start failing; that is why `check_fit.sh` caps itself at `JOBS`.
- `openscad -o x.echo part.scad` parses and expands without rendering (fast sanity check); the echo output lands in the `.echo` file, not on stdout.
- A section preview render is a poor way to inspect an interior; draw the envelope (e.g. `env_wire()`) uncut in a contrasting colour instead.

## Open items

- After buying: measure the motor (body, shaft length), TP4056 board, LED and battery → `motor_*`, `batt_*`, `pcb_*`, `led_d` in `config.scad`; the `env_*` envelopes in `check_fit.scad`; re-run both scripts. Everything except `motor_bay` and `impeller` can be printed before purchase.
- Assumptions that the fit probes encode: components ≥1.5 mm from the long edges of the TP4056 board and ≤3 mm tall; straight USB-C plug overmold ≤ 12.4 × 6.5 mm.
- `motor_bay` needs build-plate-only supports; every other part prints without supports.

## Process notes

- Started empty repo; planned geometry + BOM, then implemented OpenSCAD + docs.
- A full cartesian mesh **fused into** the pipe tip was too heavy for OpenSCAD CGAL — first switched to rings+spokes, then to a **separate** `outdoor_mesh` disc (additive XY lattice) so the pipe stays light to render.
- The assistant never commits: the user does (`git` is local, no remote).
- Preview PNGs: `./scripts/render_views.sh` → `renders/{parts,assembly}/` (PNGs gitignored; index `renders/README.md`).
