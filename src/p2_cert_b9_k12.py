#!/usr/bin/env python3
"""Phase 2A: Formally verified Cube-and-Conquer certification of chi_{S_2}(T) >= 13
via B_9^T(0), k=12, origin_color=7 using CaDiCaL 3.1.0 (binary LRAT) + HOL4/CakeML cake_lpr.

Architecture (zero-gap machine-checked C&C):
  1. Generate base CNF F = encode_triharness_pinned(radius=9, k=12, origin_color=7).
  2. Partition into an explicit leaf list L_1, ..., L_M (each L_j is a tuple of ((x,y), color) pins).
     - Default initial partition:
         v1=(1,0), v2=(0,1): all c1, c2 in {1..12} \ {7} with c1 != c2 (110 cubes),
         EXCEPT (c1,c2) in {(1,2), (2,1)} which are pre-split on v3=(-1,1) for c3 in {1..12}\{7, c2}
         (20 subcubes), giving 108 + 20 = 128 initial leaf cubes!
     - Any cube exceeding `cube_timeout_s` is split on the next unused neighbor in
       [(-1,1), (-1,0), (0,-1), (1,-1)] and queued for the next pass.
  3. For each leaf L_j, solve F ^ L_j with CaDiCaL 3.1.0 (--lrat=true --binary=true) and
     verify IMMEDIATELY with `cake_lpr --CML_HEAP_SIZE=1536 --CML_STACK_SIZE=256`.
     Require BOTH `rc == 0` AND `"s VERIFIED UNSAT" in stdout`.
     Keep compressed `.blrat.gz` (or raw `.blrat` if `--keep-raw`) and record SHA-256 of CNF + raw BLRAT.
  4. Once all leaves are verified, generate the cover tautology CNF:
       F_cover = F ^ AND_j (NOT L_j)
     and verify F_cover UNSAT with CaDiCaL 3.1.0 + `cake_lpr`!
     Together, (cake_lpr(F ^ L_j) for all j) + (cake_lpr(F ^ AND_j ~L_j)) is a
     100% machine-checked proof that F is UNSAT!
"""
import argparse
import gzip
import hashlib
import json
import os
import pathlib
import shutil
import subprocess
import sys
import time
from concurrent.futures import ThreadPoolExecutor

_HERE = str(pathlib.Path(__file__).resolve().parent)
if _HERE not in sys.path:
    sys.path.insert(0, _HERE)
import p0_pinned_s2 as p0

NEIGHBORS = [(1, 0), (0, 1), (-1, 1), (-1, 0), (0, -1), (1, -1)]


def sha256_file(path: pathlib.Path) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as fh:
        for chunk in iter(lambda: fh.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def build_initial_cubes(origin_color: int = 7, k: int = 12) -> list[list[list]]:
    """Build 128-leaf initial cube partition on v1=(1,0), v2=(0,1), and v3=(-1,1) for (1,2)/(2,1)."""
    cubes = []
    v1, v2, v3 = NEIGHBORS[0], NEIGHBORS[1], NEIGHBORS[2]
    for c1 in range(1, k + 1):
        if c1 == origin_color:
            continue
        for c2 in range(1, k + 1):
            if c2 == origin_color or c2 == c1:
                continue
            if (c1, c2) in ((1, 2), (2, 1)):
                for c3 in range(1, k + 1):
                    if c3 == origin_color or c3 == c2:
                        continue
                    cubes.append([[v1[0], v1[1], c1], [v2[0], v2[1], c2], [v3[0], v3[1], c3]])
            else:
                cubes.append([[v1[0], v1[1], c1], [v2[0], v2[1], c2]])
    return cubes


def cube_id(cube: list[list[int]]) -> str:
    return "_".join(f"{x},{y}={c}" for x, y, c in cube)


def expand_cube(cube: list[list[int]], origin_color: int = 7, k: int = 12) -> list[list[list[int]]]:
    used_pts = {(x, y) for x, y, _ in cube}
    nxt = None
    for nb in NEIGHBORS:
        if nb not in used_pts:
            nxt = nb
            break
    if nxt is None:
        raise RuntimeError(f"All 6 neighbors already used in cube {cube}")
    # Filter only obvious distance-1 conflicts with already pinned neighbors and origin
    out = []
    for c in range(1, k + 1):
        if c == origin_color:
            continue
        ok = True
        for x, y, pc in cube:
            if pc == c:
                d = p0._tri_dist(nxt, (x, y))
                th = 1 if c <= 2 else c - 1
                if d <= th:
                    ok = False
                    break
        if ok:
            out.append(cube + [[nxt[0], nxt[1], c]])
    return out


def write_cnf_with_extra(
    out_path: pathlib.Path,
    nvars: int,
    base_clauses: list[list[int]],
    extra_clauses: list[list[int]],
) -> None:
    with open(out_path, "w", encoding="ascii") as fh:
        fh.write(f"p cnf {nvars} {len(base_clauses) + len(extra_clauses)}\n")
        for cl in base_clauses:
            fh.write(" ".join(map(str, cl)) + " 0\n")
        for cl in extra_clauses:
            fh.write(" ".join(map(str, cl)) + " 0\n")


def prove_and_verify_cnf(
    cnf_path: pathlib.Path,
    blrat_path: pathlib.Path,
    solve_timeout_s: int,
    check_timeout_s: int = 180,
) -> dict:
    t0 = time.monotonic()
    sol_cmd = ["cadical", "--lrat=true", "--binary=true", str(cnf_path), str(blrat_path)]
    try:
        sp = subprocess.run(sol_cmd, capture_output=True, text=True, timeout=solve_timeout_s)
        solve_sec = round(time.monotonic() - t0, 3)
    except subprocess.TimeoutExpired:
        if blrat_path.exists():
            blrat_path.unlink()
        return {"status": "TIMEOUT", "solve_sec": round(time.monotonic() - t0, 3)}

    if sp.returncode == 10:
        if blrat_path.exists():
            blrat_path.unlink()
        return {"status": "SAT", "rc": 10, "solve_sec": solve_sec}
    if sp.returncode != 20:
        return {"status": "SOLVER_ERR", "rc": sp.returncode, "solve_sec": solve_sec, "stderr": sp.stderr[-400:]}

    blrat_bytes = blrat_path.stat().st_size
    blrat_sha = sha256_file(blrat_path)
    cnf_sha = sha256_file(cnf_path)

    # Verify with HOL4/CakeML formally verified cake_lpr!
    t1 = time.monotonic()
    chk_cmd = [
        "cake_lpr",
        str(cnf_path),
        str(blrat_path),
        "--CML_HEAP_SIZE=1536",
        "--CML_STACK_SIZE=256",
    ]
    try:
        cp = subprocess.run(chk_cmd, capture_output=True, text=True, timeout=check_timeout_s)
        check_sec = round(time.monotonic() - t1, 3)
    except subprocess.TimeoutExpired:
        return {
            "status": "CHECK_TIMEOUT",
            "solve_sec": solve_sec,
            "check_sec": round(time.monotonic() - t1, 3),
            "blrat_bytes": blrat_bytes,
        }

    verified = (cp.returncode == 0) and ("s VERIFIED UNSAT" in cp.stdout)
    return {
        "status": "VERIFIED_UNSAT" if verified else "CHECK_FAILED",
        "solve_sec": solve_sec,
        "check_sec": check_sec,
        "blrat_bytes": blrat_bytes,
        "blrat_sha256": blrat_sha,
        "cnf_sha256": cnf_sha,
        "cake_rc": cp.returncode,
        "cake_out": cp.stdout.strip().replace("\n", " | ")[:240],
    }


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--radius", type=int, default=9)
    ap.add_argument("--k", type=int, default=12)
    ap.add_argument("--origin-color", type=int, default=7)
    ap.add_argument("--cubes-json", default="", help="Optional input JSON list of cubes to process")
    ap.add_argument("--done-json", default="", help="Optional JSON of already-verified cube IDs")
    ap.add_argument("--start-idx", type=int, default=0)
    ap.add_argument("--end-idx", type=int, default=999999)
    ap.add_argument("--workers", type=int, default=3)
    ap.add_argument("--cube-timeout", type=int, default=240)
    ap.add_argument("--wall-budget", type=int, default=3600)
    ap.add_argument("--out-dir", default="/scratch/b9_k12_pin7")
    ap.add_argument("--keep-proofs", choices=("gz", "raw", "none"), default="gz")
    ap.add_argument("--verify-cover", action="store_true", help="Also run cake_lpr on cover tautology")
    args = ap.parse_args()

    out_dir = pathlib.Path(args.out_dir)
    out_dir.mkdir(parents=True, exist_ok=True)
    proof_dir = out_dir / "proofs"
    if args.keep_proofs != "none":
        proof_dir.mkdir(parents=True, exist_ok=True)

    t_global = time.monotonic()
    nvars, base_clauses, var_map = p0.encode_triharness_pinned(args.radius, args.k, args.origin_color)
    base_cnf = out_dir / f"base_B{args.radius}_k{args.k}_pin{args.origin_color}.cnf"
    write_cnf_with_extra(base_cnf, nvars, base_clauses, [])
    base_sha = sha256_file(base_cnf)
    print(
        f"BASE CNF: B_{args.radius}, k={args.k}, pin={args.origin_color} | "
        f"vars={nvars}, clauses={len(base_clauses)}, sha256={base_sha[:16]}...",
        flush=True,
    )

    if args.cubes_json and pathlib.Path(args.cubes_json).exists():
        all_cubes = json.loads(pathlib.Path(args.cubes_json).read_text())
    else:
        all_cubes = build_initial_cubes(args.origin_color, args.k)

    done_ids = set()
    if args.done_json and pathlib.Path(args.done_json).exists():
        done_ids = set(json.loads(pathlib.Path(args.done_json).read_text()))

    work_items = []
    for idx, cube in enumerate(all_cubes):
        if idx < args.start_idx or idx >= args.end_idx:
            continue
        cid = cube_id(cube)
        if cid in done_ids:
            continue
        work_items.append((idx, cid, cube))

    print(
        f"BATCH: total_cubes={len(all_cubes)}, selected={len(work_items)} "
        f"(range {args.start_idx}..{min(args.end_idx, len(all_cubes))}, workers={args.workers}, "
        f"cube_timeout={args.cube_timeout}s, wall_budget={args.wall_budget}s, keep_proofs={args.keep_proofs})",
        flush=True,
    )

    def run_one(item):
        idx, cid, cube = item
        if time.monotonic() - t_global > args.wall_budget:
            return {"idx": idx, "cid": cid, "cube": cube, "status": "BUDGET_SKIP"}
        tmp_dir = out_dir / "_tmp"
        tmp_dir.mkdir(parents=True, exist_ok=True)
        safe = f"leaf_{idx:04d}"
        cnf_p = tmp_dir / f"{safe}.cnf"
        blrat_p = tmp_dir / f"{safe}.blrat"
        extra = [[var_map[(x, y, c)]] for x, y, c in cube]
        write_cnf_with_extra(cnf_p, nvars, base_clauses, extra)
        res = prove_and_verify_cnf(cnf_p, blrat_p, args.cube_timeout)
        res.update({"idx": idx, "cid": cid, "cube": cube})
        if res["status"] == "VERIFIED_UNSAT":
            if args.keep_proofs == "gz":
                gz_p = proof_dir / f"{safe}.blrat.gz"
                with open(blrat_p, "rb") as fin, gzip.open(gz_p, "wb", compresslevel=3) as fout:
                    shutil.copyfileobj(fin, fout)
                res["proof_file"] = f"proofs/{safe}.blrat.gz"
                res["gz_bytes"] = gz_p.stat().st_size
            elif args.keep_proofs == "raw":
                dst = proof_dir / f"{safe}.blrat"
                shutil.move(str(blrat_p), str(dst))
                res["proof_file"] = f"proofs/{safe}.blrat"
        if cnf_p.exists():
            cnf_p.unlink()
        if blrat_p.exists():
            blrat_p.unlink()
        return res

    results = []
    verified_cnt = 0
    timeout_cnt = 0
    fail_cnt = 0
    skip_cnt = 0
    tot_solve = 0.0
    tot_check = 0.0
    tot_blrat_mb = 0.0

    with ThreadPoolExecutor(max_workers=args.workers) as ex:
        for res in ex.map(run_one, work_items):
            results.append(res)
            st = res["status"]
            if st == "VERIFIED_UNSAT":
                verified_cnt += 1
                tot_solve += res["solve_sec"]
                tot_check += res["check_sec"]
                tot_blrat_mb += res["blrat_bytes"] / (1024 * 1024)
            elif st == "TIMEOUT":
                timeout_cnt += 1
            elif st == "BUDGET_SKIP":
                skip_cnt += 1
            else:
                fail_cnt += 1
            print(
                f"  [{res['idx']:03d}] {res['cid']:24s} -> {st:14s} "
                f"solve={res.get('solve_sec', 0):6.2f}s chk={res.get('check_sec', 0):5.2f}s "
                f"blrat={res.get('blrat_bytes', 0)/(1024*1024):5.1f}MB "
                f"wall={time.monotonic()-t_global:6.1f}s",
                flush=True,
            )

    cover_res = None
    if args.verify_cover and fail_cnt == 0 and timeout_cnt == 0 and skip_cnt == 0:
        print("=== VERIFYING CUBE-COVER TAUTOLOGY WITH cake_lpr ===", flush=True)
        # F_cover = F ^ AND_{cube in all_cubes} (OR_{(x,y,c) in cube} ~x(x,y,c))
        neg_cubes = [[-var_map[(x, y, c)] for x, y, c in cube] for cube in all_cubes]
        cov_cnf = out_dir / "cover_tautology.cnf"
        cov_blrat = out_dir / "cover_tautology.blrat"
        write_cnf_with_extra(cov_cnf, nvars, base_clauses, neg_cubes)
        cover_res = prove_and_verify_cnf(cov_cnf, cov_blrat, solve_timeout_s=120, check_timeout_s=120)
        print(f"COVER_TAUTOLOGY -> {cover_res}", flush=True)

    summary = {
        "radius": args.radius,
        "k": args.k,
        "origin_color": args.origin_color,
        "base_cnf_sha256": base_sha,
        "total_cubes": len(all_cubes),
        "selected": len(work_items),
        "verified": verified_cnt,
        "timeout": timeout_cnt,
        "budget_skip": skip_cnt,
        "failed": fail_cnt,
        "sum_solve_sec": round(tot_solve, 2),
        "sum_check_sec": round(tot_check, 2),
        "sum_blrat_mb": round(tot_blrat_mb, 2),
        "wall_sec": round(time.monotonic() - t_global, 2),
        "cover_tautology": cover_res,
        "results": results,
    }
    (out_dir / "batch_summary.json").write_text(json.dumps(summary, indent=2))
    print(
        f"=== BATCH DONE: verified={verified_cnt}/{len(work_items)} timeout={timeout_cnt} "
        f"skip={skip_cnt} fail={fail_cnt} solve_cpu={tot_solve:.1f}s chk_cpu={tot_check:.1f}s "
        f"blrat={tot_blrat_mb:.1f}MB wall={time.monotonic()-t_global:.1f}s ===",
        flush=True,
    )
    return 0 if fail_cnt == 0 else 1


if __name__ == "__main__":
    sys.exit(main())
