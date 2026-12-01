#!/usr/bin/env bash
# Interference check: intersect every mated pair of parts (and the bought parts
# drawn in openscad/check_fit.scad) and fail if any intersection has a volume.
# Run it after changing mating dimensions in openscad/config.scad.
# Needs numpy (same as check_stl.py). Everything is built on the operator's
# laptop; there is no CI.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
JOBS="${JOBS:-$(nproc)}"

if [[ -z "${OPENSCAD:-}" ]]; then
  if command -v openscad >/dev/null 2>&1; then
    OPENSCAD=openscad
  elif command -v openscad-nightly >/dev/null 2>&1; then
    OPENSCAD=openscad-nightly
  else
    echo "OpenSCAD not found in PATH. Install openscad or set OPENSCAD." >&2
    exit 1
  fi
fi

pairs=(
  bay_on_mount cover_on_bay cover_on_mount impeller_in_bay impeller_in_cover
  impeller_path impeller_on_motor motor_in_bay battery_in_bay pcb_in_bay wire_path
  louvers_on_flange pipe_on_flange pipe_on_louvers mesh_in_pipe
  retainer_in_pipe retainer_on_mesh
)

outDir="$(mktemp -d)"
trap 'rm -rf "${outDir}"' EXIT

runProbe() {
  local pair="$1"
  local log="${outDir}/${pair}.log"
  local rc=0
  "${OPENSCAD}" -o "${outDir}/${pair}.stl" -D "pair=\"${pair}\"" \
    "${ROOT}/openscad/check_fit.scad" >"${log}" 2>&1 || rc=$?
  # A clean probe either renders an empty object (OpenSCAD then exits 1 with "top level
  # object is empty") or a zero-volume skin where the parts touch face to face (it warns
  # that this skin is not a 2-manifold). Anything else — a tripped assert() in
  # config.scad, a crash — must fail, not pass.
  local problems
  problems="$(grep -E 'ERROR|DEPRECATED|WARNING' "${log}" | grep -v 'valid 2-manifold' || true)"
  if [[ -n "${problems}" ]] ||
    { (( rc != 0 )) && ! grep -q 'Current top level object is empty' "${log}"; }; then
    touch "${outDir}/${pair}.render_failed"
    {
      echo "FAIL  ${pair}: probe did not render cleanly (exit code ${rc})"
      if [[ -n "${problems}" ]]; then echo "${problems}"; else tail -n 5 "${log}"; fi
    } >&2
  fi
}

for pair in "${pairs[@]}"; do
  runProbe "${pair}" &
  while (( $(jobs -rp | wc -l) >= JOBS )); do
    wait -n || true
  done
done
wait

# Volume of every probe that produced geometry (check_stl.py reads both STL flavours)
python3 - "${ROOT}/scripts" "${outDir}" "${pairs[@]}" <<'EOF'
import sys
from pathlib import Path

import numpy as np

sys.path.insert(0, sys.argv[1])
from check_stl import loadTriangles  # noqa: E402

outDir = Path(sys.argv[2])
pairs = sys.argv[3:]
LIMIT_MM3 = 0.01
failed = 0

for pair in pairs:
    if (outDir / f"{pair}.render_failed").exists():
        failed += 1
        print(f"FAIL  {pair}: probe did not render cleanly, see the OpenSCAD message above")
        continue
    stl = outDir / f"{pair}.stl"
    if not stl.exists():
        print(f"OK    {pair}")
        continue
    tris = loadTriangles(stl)
    if len(tris) == 0:
        print(f"OK    {pair}")
        continue
    volume = abs(np.einsum("ij,ij->i", tris[:, 0], np.cross(tris[:, 1], tris[:, 2])).sum() / 6.0)
    pts = tris.reshape(-1, 3)
    lo, hi = pts.min(axis=0), pts.max(axis=0)
    if volume > LIMIT_MM3:
        failed += 1
        print(f"FAIL  {pair}: {volume:.3f} mm3 overlap, bbox "
              f"x[{lo[0]:.1f}..{hi[0]:.1f}] y[{lo[1]:.1f}..{hi[1]:.1f}] z[{lo[2]:.1f}..{hi[2]:.1f}]")
    else:
        print(f"OK    {pair} (face contact only)")

if failed:
    print(f"{failed} of {len(pairs)} probe(s) failed; see messages above (overlap "
          "coordinates: wall_mount frame for indoor, flange frame for outdoor)",
          file=sys.stderr)
    sys.exit(1)
print(f"All {len(pairs)} pair(s) fit")
EOF
