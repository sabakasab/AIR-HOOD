#!/usr/bin/env python3
"""Mesh gate for exported STL parts.

For every file: shells (connected components), non-manifold and misoriented edges,
volume and size. A part passes when it is exactly one closed outer shell (a sealed
internal void is allowed, a second positive-volume shell is an island) and it sits on
the build plate at z = 0, i.e. it was exported in print orientation. Exit status 1
if any part fails, 2 if the check itself could not run.
"""
import argparse
import struct
import sys
from pathlib import Path

try:
    import numpy as np
    from scipy.sparse import coo_matrix
    from scipy.sparse.csgraph import connected_components
except ImportError as exc:
    print(f"{Path(__file__).name}: numpy and scipy are required ({exc}); pip install numpy scipy",
          file=sys.stderr)
    sys.exit(2)

WELD_DECIMALS = 5
PLA_DENSITY = 1.24  # g/cm3
BED_TOLERANCE = 0.01  # mm; a part is exported sitting on the build plate


def loadTriangles(path):
    raw = Path(path).read_bytes()
    if raw[:5] == b"solid" and b"facet" in raw[:400]:
        rows = [line.split()[1:4] for line in raw.decode("ascii", errors="replace").splitlines()
                if line.strip().startswith("vertex")]
        if not rows:
            raise ValueError("ASCII STL without vertices")
        return np.array(rows, dtype=np.float64).reshape(-1, 3, 3)
    (count,) = struct.unpack_from("<I", raw, 80)
    record = np.dtype([("normal", "<f4", 3), ("verts", "<f4", (3, 3)), ("attr", "<u2")])
    data = np.frombuffer(raw, dtype=record, count=count, offset=84)
    return data["verts"].astype(np.float64)


def runCounts(sortedRows):
    """Length of every run of identical rows in a lexsorted array."""
    change = np.empty(len(sortedRows), dtype=bool)
    change[0] = True
    change[1:] = np.any(sortedRows[1:] != sortedRows[:-1], axis=1)
    return np.diff(np.r_[np.flatnonzero(change), len(sortedRows)])


def analyze(path):
    tris = loadTriangles(path)
    faceCount = len(tris)
    pts = tris.reshape(-1, 3)
    lo, hi = pts.min(axis=0), pts.max(axis=0)

    _, inverse = np.unique(np.round(pts, WELD_DECIMALS), axis=0, return_inverse=True)
    faces = inverse.reshape(-1, 3)
    faceVol = np.einsum("ij,ij->i", tris[:, 0], np.cross(tris[:, 1], tris[:, 2])) / 6.0

    edges = np.concatenate([faces[:, [0, 1]], faces[:, [1, 2]], faces[:, [2, 0]]])
    faceOfEdge = np.tile(np.arange(faceCount), 3)
    real = edges[:, 0] != edges[:, 1]
    degenerate = int((~real).sum())

    # Oriented closed mesh: every directed edge exactly once
    directed = edges[np.lexsort((edges[:, 1], edges[:, 0]))]
    orientationErrors = int((runCounts(directed) != 1).sum())

    undirected = np.sort(edges, axis=1)
    order = np.lexsort((undirected[:, 1], undirected[:, 0]))
    sortedEdges = undirected[order]
    sortedFaces = faceOfEdge[order]
    nonManifold = int((runCounts(sortedEdges) != 2).sum())

    # Faces sharing an edge are connected
    paired = np.all(sortedEdges[1:] == sortedEdges[:-1], axis=1)
    graph = coo_matrix(
        (np.ones(int(paired.sum())), (sortedFaces[:-1][paired], sortedFaces[1:][paired])),
        shape=(faceCount, faceCount),
    )
    shellCount, labels = connected_components(graph, directed=False)

    # Signed volume: positive = outer shell, negative = sealed internal void
    shells = []
    for shell in range(shellCount):
        mask = labels == shell
        sub = tris[mask].reshape(-1, 3)
        shells.append((faceVol[mask].sum(), int(mask.sum()), sub.min(axis=0), sub.max(axis=0)))
    shells.sort(key=lambda item: -abs(item[0]))
    outer = sum(1 for item in shells if item[0] > 0)
    onBed = abs(lo[2]) <= BED_TOLERANCE

    ok = (outer == 1 and nonManifold == 0 and orientationErrors == 0 and degenerate == 0
          and onBed)
    return {
        "ok": ok,
        "faces": faceCount,
        "volume": faceVol.sum(),
        "size": hi - lo,
        "shells": shells,
        "outer": outer,
        "nonManifold": nonManifold,
        "orientationErrors": orientationErrors,
        "degenerate": degenerate,
        "onBed": onBed,
    }


def fmtRange(lo, hi):
    return f"[{lo:.2f}..{hi:.2f}]"


def report(path, result, verbose):
    name = path.name
    size = " x ".join(f"{v:.2f}" for v in result["size"])
    status = "OK  " if result["ok"] else "FAIL"
    print(f"{status} {name:<24} faces={result['faces']:6d}  vol={result['volume'] / 1000:7.2f} cm3"
          f" (~{result['volume'] / 1000 * PLA_DENSITY:5.1f} g PLA)  size={size}")
    if result["ok"] and not verbose:
        return
    print(f"       shells={len(result['shells'])}  non-manifold edges={result['nonManifold']}"
          f"  orientation errors={result['orientationErrors']}  degenerate faces={result['degenerate']}")
    if not result["onBed"]:
        print(f"       lowest point at z={result['shells'][0][2][2]:.2f}, not on the build plate"
              "   <-- export it in print orientation")
    for index, (vol, faces, lo, hi) in enumerate(result["shells"]):
        if vol < 0:
            tag = "   (internal void)"
        elif index > 0:
            tag = "   <-- ISLAND (not connected to the part)"
        else:
            tag = ""
        print(f"       shell {index}: vol={vol / 1000:8.4f} cm3 faces={faces:6d}"
              f" x={fmtRange(lo[0], hi[0])} y={fmtRange(lo[1], hi[1])} z={fmtRange(lo[2], hi[2])}{tag}")
    if result["outer"] == 0:
        print("       all shells have inverted normals")


def main():
    parser = argparse.ArgumentParser(description="Mesh gate for exported STL parts.")
    parser.add_argument("paths", nargs="*", help="STL files (default: stl/*.stl of the project)")
    parser.add_argument("-v", "--verbose", action="store_true", help="list every shell")
    args = parser.parse_args()

    targets = [Path(p) for p in args.paths]
    if not targets:
        targets = sorted((Path(__file__).resolve().parent.parent / "stl").glob("*.stl"))
    if not targets:
        print("No STL files found", file=sys.stderr)
        return 2

    broken = 0
    for path in targets:
        try:
            result = analyze(path)
        except (OSError, ValueError, struct.error) as exc:
            print(f"FAIL {path.name:<24} cannot read: {exc}")
            broken += 1
            continue
        report(path, result, args.verbose)
        broken += not result["ok"]

    if broken:
        print(f"{broken} of {len(targets)} part(s) failed the mesh check", file=sys.stderr)
        return 1
    print(f"All {len(targets)} part(s) are one closed shell each (no islands)")
    return 0


if __name__ == "__main__":
    sys.exit(main())
