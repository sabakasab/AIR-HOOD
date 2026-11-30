# Fake air hood — project memory

## Idea

Wall-mounted **fake** kitchen/room exhaust for 3D print. Two independent assemblies (indoor / outdoor) look like a Ø100 duct through the wall, but there is **no** through-hole. Indoor spins a quiet weak impeller + status LED; outdoor looks like a real vent tip.

## Decisions (current)

- CAD: OpenSCAD parametric → STL (`./scripts/export_stl.sh`). SolidWorks: rebuild/import from `docs/dimensions.md` + STL reference.
- Ø100 nominal duct.
- Indoor: `wall_mount` + `motor_bay` (baffle) + printed `impeller` + `grille_cover` (LED). Hidden snap fits.
- Outdoor: square `outdoor_flange` + fixed `outdoor_louvers` (~42°) near wall + `outdoor_pipe` (fine mesh + blind disk) + optional `mesh_retainer`.
- Impeller **printed**, Silent-style axial: 7 sickle blades, tip shroud, nose; pitch ~15°. Bay deepened (`baffle_offset` 46, gap 10 mm). Indoor face: square Silent-like grille 160 mm.
- Motor **bought** (shaft motor only); tune `motor_*` after purchase. Shopping: `docs/shopping.md` (ChipDip R140 Ø2 shaft, Robiton 18650, TP4056, RF mini 3.6–24 V — not 220 V).
- Control: **RF remote**; motor + LED together. No housing switch.
- Electronics **inside** `motor_bay` behind baffle (no external pocket on wall_mount). Small LiPo **600–1000 mAh** ≈ **60 min** motor+LED.

## Rejected

- Spring/pogo contacts in the cover.
- Stock PC-fan impeller (too much airflow / visible gaps).
- Always-on without remote as primary UX.

## Process notes

- Started empty repo; planned geometry + BOM, then implemented OpenSCAD + docs.
- Full cartesian mesh on pipe end was too heavy for OpenSCAD CGAL — switched to rings+spokes mesh.
- All 8 STLs export successfully under `stl/` (gitignored).
