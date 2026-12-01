#!/usr/bin/env bash
# Render OpenSCAD parts and assembly to PNG (ortho + iso views).
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SCAD="${ROOT}/openscad"
OUT="${ROOT}/renders"
PARTS_OUT="${OUT}/parts"
ASM_OUT="${OUT}/assembly"
IMG="${IMGSIZE:-1200,900}"
JOBS="${JOBS:-4}"

OPENSCAD="$(command -v openscad || command -v openscad-nightly || true)"
if [[ -z "${OPENSCAD}" ]]; then
  echo "OpenSCAD not found" >&2
  exit 1
fi

mkdir -p "${PARTS_OUT}" "${ASM_OUT}"
rm -f "${PARTS_OUT}"/_smoke_*.png

# proj: perspective | ortho
render_one() {
  local src="$1" dst="$2" rotx="$3" roty="$4" rotz="$5" proj="$6"
  shift 6
  echo "→ $(basename "${dst}")"
  "${OPENSCAD}" -o "${dst}" \
    --imgsize="${IMG}" \
    --camera="0,0,0,${rotx},${roty},${rotz},400" \
    --viewall --autocenter \
    --projection="${proj}" \
    --colorscheme=Cornfield \
    "$@" \
    "${src}" >/dev/null
}

# Explicit eye camera (for upright wall-section views)
render_cam() {
  local src="$1" dst="$2" camera="$3" proj="$4"
  shift 4
  echo "→ $(basename "${dst}")"
  "${OPENSCAD}" -o "${dst}" \
    --imgsize="${IMG}" \
    --camera="${camera}" \
    --viewall --autocenter \
    --projection="${proj}" \
    --colorscheme=Cornfield \
    "$@" \
    "${src}" >/dev/null
}

parts=(
  wall_mount motor_bay impeller grille_cover
  outdoor_flange outdoor_louvers outdoor_pipe outdoor_mesh mesh_retainer
)

declare -a jobs=()
enqueue() {
  jobs+=("$*")
}

for part in "${parts[@]}"; do
  src="${SCAD}/${part}.scad"
  enqueue render_one "${src}" "${PARTS_OUT}/${part}_iso.png"   55 0 25 perspective
  enqueue render_one "${src}" "${PARTS_OUT}/${part}_front.png" 90 0 0 ortho
  enqueue render_one "${src}" "${PARTS_OUT}/${part}_top.png"   0 0 0 ortho
  enqueue render_one "${src}" "${PARTS_OUT}/${part}_side.png"  90 0 90 ortho
done

# Extra: impeller bed/back face (baffle side)
enqueue render_one "${SCAD}/impeller.scad" "${PARTS_OUT}/impeller_back.png" 180 0 0 ortho

asm="${SCAD}/assembly_preview.scad"
enqueue render_one "${asm}" "${ASM_OUT}/assembly_explode_iso.png"    55 0 35 perspective -D explode=60 -D show_env=true
enqueue render_one "${asm}" "${ASM_OUT}/assembly_explode_front.png"  90 0 0  ortho       -D explode=60 -D show_env=true
enqueue render_one "${asm}" "${ASM_OUT}/assembly_explode_top.png"    0 0 0   ortho       -D explode=60 -D show_env=true
enqueue render_one "${asm}" "${ASM_OUT}/assembly_seated_iso.png"     55 0 35 perspective -D explode=0  -D show_env=true
enqueue render_one "${asm}" "${ASM_OUT}/assembly_seated_iso2.png"    55 0 -40 perspective -D explode=0 -D show_env=true
enqueue render_one "${asm}" "${ASM_OUT}/assembly_seated_side.png"    90 0 90 ortho       -D explode=0  -D show_env=true
enqueue render_one "${asm}" "${ASM_OUT}/assembly_seated_front.png"   90 0 0  ortho       -D explode=0  -D show_env=true
enqueue render_one "${asm}" "${ASM_OUT}/assembly_seated_back.png"    90 0 180 ortho      -D explode=0  -D show_env=true

# Wall-section: scene stood up (duct along screen X)
enqueue render_cam "${asm}" "${ASM_OUT}/assembly_explode_section.png" \
  "700,-600,330,0,0,0" perspective -D upright=true -D explode=60 -D show_env=true
enqueue render_cam "${asm}" "${ASM_OUT}/assembly_seated_section.png" \
  "700,-600,330,0,0,0" perspective -D upright=true -D explode=0 -D show_env=true

echo "Rendering ${#jobs[@]} images with JOBS=${JOBS}…"
running=0
for j in "${jobs[@]}"; do
  # shellcheck disable=SC2086
  eval "${j}" &
  running=$((running + 1))
  if (( running >= JOBS )); then
    wait -n || true
    running=$((running - 1))
  fi
done
wait || true

echo "Done."
find "${OUT}" -name '*.png' | sort | while read -r f; do
  printf '%s  %s\n' "$(du -h "$f" | cut -f1)" "$f"
done
