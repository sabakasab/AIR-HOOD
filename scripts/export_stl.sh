#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SCAD_DIR="${ROOT}/openscad"
OUT_DIR="${ROOT}/stl"

if command -v openscad >/dev/null 2>&1; then
  OPENSCAD=openscad
elif command -v openscad-nightly >/dev/null 2>&1; then
  OPENSCAD=openscad-nightly
else
  echo "OpenSCAD not found in PATH. Install openscad, then re-run." >&2
  exit 1
fi

mkdir -p "${OUT_DIR}"

parts=(
  wall_mount
  motor_bay
  impeller
  grille_cover
  outdoor_flange
  outdoor_louvers
  outdoor_pipe
  mesh_retainer
)

for part in "${parts[@]}"; do
  src="${SCAD_DIR}/${part}.scad"
  dst="${OUT_DIR}/${part}.stl"
  echo "Exporting ${part} -> ${dst}"
  "${OPENSCAD}" -o "${dst}" "${src}"
done

echo "Done. STL files in ${OUT_DIR}"
