#!/usr/bin/env bash
# Export every printable part to STL, then run the mesh gate (scripts/check_stl.py).
# Everything is built on the operator's laptop; there is no CI.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SCAD_DIR="${ROOT}/openscad"
OUT_DIR="${ROOT}/stl"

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

parts=(
  wall_mount
  motor_bay
  impeller
  grille_cover
  outdoor_flange
  outdoor_louvers
  outdoor_pipe
  outdoor_mesh
  mesh_retainer
)

mkdir -p "${OUT_DIR}"
log="$(mktemp)"
trap 'rm -f "${log}"' EXIT

rc=0
exported=()
for part in "${parts[@]}"; do
  src="${SCAD_DIR}/${part}.scad"
  dst="${OUT_DIR}/${part}.stl"
  echo "Exporting ${part} -> ${dst}"
  if ! "${OPENSCAD}" -o "${dst}" "${src}" >"${log}" 2>&1; then
    echo "ERROR: ${part} export failed:" >&2
    cat "${log}" >&2
    rc=1
    continue
  fi
  if grep -Eq 'WARNING|ERROR|DEPRECATED' "${log}"; then
    echo "ERROR: ${part} produced OpenSCAD diagnostics:" >&2
    grep -E 'WARNING|ERROR|DEPRECATED' "${log}" >&2
    rc=1
  fi
  exported+=("${dst}")
done

if (( rc != 0 )); then
  echo "Export finished with errors." >&2
  exit "${rc}"
fi

if [[ "${SKIP_STL_CHECK:-0}" == "1" ]]; then
  echo "Done. STL files in ${OUT_DIR} (mesh check skipped)"
  exit 0
fi

check_rc=0
python3 "${ROOT}/scripts/check_stl.py" "${exported[@]}" || check_rc=$?
if (( check_rc == 2 )); then
  echo "WARNING: mesh check could not run (see message above); STL files are exported." >&2
  exit 0
fi
if (( check_rc != 0 )); then
  echo "ERROR: exported meshes failed the check. Fix the model before printing." >&2
  exit 1
fi

echo "Done. STL files in ${OUT_DIR}"
