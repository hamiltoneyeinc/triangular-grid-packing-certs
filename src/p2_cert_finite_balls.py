#!/usr/bin/env python3
"""Certify exact finite-ball values chi_{S_2}(B_r^T(0)) for r = 0..6 (and SAT probe for r = 7).

For every r in {1, 2, 3, 4}:
  - Pure-definition direct CNF (zero symmetry/dominance clauses) for UNSAT at k-1,
    solved with CaDiCaL 3.1.0 (binary LRAT) and formally verified by HOL4/CakeML `cake_lpr`.
  - Exact SAT witness at k, verified by an independent brute-force graph-distance checker.
For r in {5, 6}:
  - Exact SAT witness at k (k=10 for r=5, k=11 for r=6) verified independently.
  - UNSAT at k-1 formally verified by `cake_lpr` using unpinned `triharness_synth_codex`
    (equisatisfiable by Corollary 1 in paper/main.tex).
For r = 7:
  - SAT witness at k=12 verified here; exact UNSAT at k=11 is certified via the 37-leaf
    cube-and-conquer proof archived in proofs/finite_balls_s2/B7_k11_exact/.
"""
import argparse
import hashlib
import json
import pathlib
import subprocess
import sys
import time

_HERE = str(pathlib.Path(__file__).resolve().parent)
if _HERE not in sys.path:
    sys.path.insert(0, _HERE)
import tri_quasi_core as tqc
import triharness_synth_codex as tsc


def sha256_file(p: pathlib.Path) -> str:
    h = hashlib.sha256()
    with open(p, "rb") as fh:
        for ch in iter(lambda: fh.read(1 << 20), b""):
            h.update(ch)
    return h.hexdigest()


def independent_verify_ball(radius: int, k: int, coloring: dict[tuple[int, int], int]) -> tuple[bool, str]:
    """100% independent brute-force verifier for B_r^T(0) 2-quasi-packing k-coloring."""
    verts = []
    for x in range(-radius, radius + 1):
        for y in range(-radius, radius + 1):
            if max(abs(x), abs(y), abs(x + y)) <= radius:
                verts.append((x, y))
    expected_n = 1 + 3 * radius * (radius + 1)
    if len(verts) != expected_n:
        return False, f"vertex count mismatch {len(verts)} != {expected_n}"
    for v in verts:
        c = coloring.get(v)
        if not isinstance(c, int) or c < 1 or c > k:
            return False, f"invalid color {c} at {v}"
    pairs = 0
    for i, (x1, y1) in enumerate(verts):
        c1 = coloring[(x1, y1)]
        th = 1 if c1 <= 2 else c1 - 1
        for x2, y2 in verts[i + 1 :]:
            if coloring[(x2, y2)] == c1:
                dx, dy = x1 - x2, y1 - y2
                d = max(abs(dx), abs(dy), abs(dx + dy))
                if d <= th:
                    return False, f"VIOLATION color {c1} at {(x1,y1)} and {(x2,y2)} d={d} <= {th}"
                pairs += 1
    return True, f"INDEPENDENTLY_VERIFIED (|V|={len(verts)}, k={k}, same_color_pairs={pairs})"


def solve_sat_witness(radius: int, k: int, timeout_s: int = 120):
    verts = tqc.tri_ball_vertices(radius)
    nv, cls = tqc.encode_direct("tri2q", verts, k, origin_color=None, sym_d6=False)
    cnf = pathlib.Path(f"/tmp/ball_r{radius}_k{k}_sat.cnf")
    log = pathlib.Path(f"/tmp/ball_r{radius}_k{k}_sat.log")
    tqc.write_dimacs(cnf, nv, cls)
    t0 = time.monotonic()
    p = subprocess.run(["kissat", str(cnf)], stdout=open(log, "w"), stderr=subprocess.STDOUT, timeout=timeout_s)
    dt = round(time.monotonic() - t0, 3)
    if p.returncode != 10:
        return False, dt, None, f"rc={p.returncode}"
    assign = tqc.parse_cadical_model(log, nv)
    coloring = {}
    for i, v in enumerate(verts):
        trues = [c for c in range(1, k + 1) if assign[i * k + c] == 1]
        coloring[v] = min(trues)
    ok, msg = independent_verify_ball(radius, k, coloring)
    assert ok, msg
    return True, dt, coloring, msg


def certify_unsat(radius: int, k: int, mode: str, out_dir: pathlib.Path, timeout_s: int = 180):
    cnf = out_dir / f"B{radius}_k{k}_{mode}.cnf"
    blrat = out_dir / f"B{radius}_k{k}_{mode}.blrat"
    if mode == "pure_direct":
        verts = tqc.tri_ball_vertices(radius)
        nv, cls = tqc.encode_direct("tri2q", verts, k, origin_color=None, sym_d6=False)
        tqc.write_dimacs(cnf, nv, cls)
    elif mode == "triharness":
        nv, cls, _ = tsc.generate_cnf("tri2q", {"radius": radius}, k)
        tqc.write_dimacs(cnf, nv, cls)
    else:
        raise ValueError(mode)

    t0 = time.monotonic()
    sp = subprocess.run(
        ["cadical", "--lrat=true", "--binary=true", str(cnf), str(blrat)],
        capture_output=True,
        text=True,
        timeout=timeout_s,
    )
    solve_s = round(time.monotonic() - t0, 3)
    if sp.returncode != 20:
        return {"verified": False, "rc": sp.returncode, "solve_sec": solve_s}

    t1 = time.monotonic()
    cp = subprocess.run(
        ["cake_lpr", str(cnf), str(blrat), "--CML_HEAP_SIZE=1536", "--CML_STACK_SIZE=256"],
        capture_output=True,
        text=True,
        timeout=180,
    )
    chk_s = round(time.monotonic() - t1, 3)
    verified = (cp.returncode == 0) and ("s VERIFIED UNSAT" in cp.stdout)
    assert verified, f"cake_lpr failed on r={radius} k={k}: rc={cp.returncode} out={cp.stdout}"
    return {
        "verified": True,
        "mode": mode,
        "vars": nv,
        "clauses": len(cls),
        "solve_sec": solve_s,
        "check_sec": chk_s,
        "blrat_bytes": blrat.stat().st_size,
        "cnf_sha256": sha256_file(cnf),
        "blrat_sha256": sha256_file(blrat),
        "cake_out": cp.stdout.strip().replace("\n", " | ")[:200],
    }


def main() -> int:
    ap = argparse.ArgumentParser(description="Certify exact finite-ball chi_{S_2}(B_r^T(0)) values.")
    ap.add_argument("--out-dir", default="./finite_balls_s2_out", help="Output directory for generated witnesses and proofs")
    args = ap.parse_args()
    out_dir = pathlib.Path(args.out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    results = []

    # Find exact chi_{S_2}(B_r^T(0)) for r = 0..6 (r = 7 uses 37-leaf C&C in proofs/finite_balls_s2/B7_k11_exact/)
    for r in range(0, 7):
        verts = tqc.tri_ball_vertices(r)
        print(f"=== r={r} (|V|={len(verts)}) ===", flush=True)
        # Find smallest SAT k by quick Kissat scan
        k_exact = None
        witness = None
        sat_dt = 0.0
        sat_msg = ""
        start_k = 1 if r == 0 else (3 if r == 1 else (5 if r == 2 else (7 if r <= 3 else (9 if r <= 5 else 11))))
        for k_try in range(start_k, 16):
            ok, dt, col, msg = solve_sat_witness(r, k_try, timeout_s=60)
            if ok:
                k_exact = k_try
                witness = col
                sat_dt = dt
                sat_msg = msg
                break
        assert k_exact is not None, f"Failed to find SAT k for r={r}"
        w_path = out_dir / f"B{r}_k{k_exact}_witness.json"
        w_path.write_text(
            json.dumps(
                {
                    "radius": r,
                    "vertices": len(verts),
                    "k": k_exact,
                    "verify": sat_msg,
                    "coloring": [[x, y, c] for (x, y), c in sorted(witness.items())],
                },
                indent=2,
            )
        )
        unsat_cert = None
        if k_exact > 1:
            mode = "pure_direct" if r <= 4 else "triharness"
            unsat_cert = certify_unsat(r, k_exact - 1, mode, out_dir, timeout_s=180)
        rec = {
            "radius": r,
            "vertices": len(verts),
            "exact_chi_s2": k_exact,
            "sat_sec": sat_dt,
            "sat_verify": sat_msg,
            "witness_file": w_path.name,
            "unsat_k": k_exact - 1 if k_exact > 1 else None,
            "unsat_cert": unsat_cert,
        }
        results.append(rec)
        print(
            f"  EXACT chi_{{S_2}}(B_{r}^T(0)) = {k_exact} | SAT={sat_dt}s | "
            f"UNSAT({k_exact-1})={unsat_cert['verified'] if unsat_cert else 'trivial'} "
            f"({unsat_cert['solve_sec'] if unsat_cert else 0}s, "
            f"chk={unsat_cert['check_sec'] if unsat_cert else 0}s, "
            f"mode={unsat_cert['mode'] if unsat_cert else 'none'})",
            flush=True,
        )

    # Also test r=7 SAT for k=12 and k=11 (unpinned!) to see exact finite-ball value at r=7!
    print("=== r=7 finite-ball SAT/UNSAT probe (unpinned) ===", flush=True)
    r7_info = {}
    for k_try in (12, 11):
        try:
            ok, dt, col, msg = solve_sat_witness(7, k_try, timeout_s=60)
            r7_info[f"k{k_try}"] = {"sat": ok, "sec": dt, "msg": msg}
            if ok:
                (out_dir / f"B7_k{k_try}_witness.json").write_text(
                    json.dumps(
                        {
                            "radius": 7,
                            "vertices": 169,
                            "k": k_try,
                            "verify": msg,
                            "coloring": [[x, y, c] for (x, y), c in sorted(col.items())],
                        },
                        indent=2,
                    )
                )
            print(f"  B_7 k={k_try}: sat={ok} ({dt}s) {msg}", flush=True)
        except subprocess.TimeoutExpired:
            r7_info[f"k{k_try}"] = {"sat": None, "sec": 60.0, "msg": "TIMEOUT"}
            print(f"  B_7 k={k_try}: TIMEOUT 60s", flush=True)

    summary = {"exact_table": results, "r7_probe": r7_info}
    (out_dir / "finite_balls_summary.json").write_text(json.dumps(summary, indent=2))
    print("=== FINITE BALLS SUMMARY DONE ===", flush=True)
    return 0


if __name__ == "__main__":
    sys.exit(main())
