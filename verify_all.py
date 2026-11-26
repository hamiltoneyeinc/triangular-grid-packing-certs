#!/usr/bin/env python3
"""Independent one-command auditor and verifier for all proofs, witnesses, and benchmark artifacts.

Modes:
  1. Default quick mode (PARTIAL QUICK AUDIT — regenerates CNFs, checks exact arithmetic,
     verifies both best-known periodic witnesses via two independent distance checkers,
     verifies B9 and B7 C&C cube covers, and replays all 6 in-repo cake_lpr proofs
     including required B1/B2 proofs when --cake-lpr is given):
       python3 verify_all.py --cake-lpr /path/to/cake_lpr
  2. Strict full monolithic mode (ZERO SILENT SKIPS — requires --cake-lpr and --monolithic-dir
     pointing either to extracted monolithic proofs OR directly to the directory holding
     monolithic_blrat_proofs.tar; replays B7 k=11 pinned + B1..B6 finite-ball proofs + both C&C covers):
       python3 verify_all.py --cake-lpr /path/to/cake_lpr --full --monolithic-dir /path/to/zenodo_tars_dir
  3. Full third-party leaf replay (reconstructs every leaf CNF F ^ L_j, checks CNF, compressed gz,
     and decompressed BLRAT SHA-256s, and runs cake_lpr on all 164 B9 leaves in
     b9_k12_leaves_b{1,2}.tar AND all 37 B7 leaves in b7_k11_exact_leaves.tar; pass --jobs N
     for parallel replay across N cores):
       python3 verify_all.py --cake-lpr /path/to/cake_lpr --full --monolithic-dir /path/to/zenodo_tars_dir --replay-leaves /path/to/zenodo_tars_dir --jobs 4
"""
from __future__ import annotations

import argparse
from collections import deque
from concurrent.futures import ThreadPoolExecutor, as_completed
import gzip
import hashlib
import json
import pathlib
import shutil
import subprocess
import sys
import tarfile
import tempfile
import threading

ROOT = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / "src"))

import generate_shot23 as g23
import p0_pinned_s2 as ps2
import torus_search as ts
import tri_quasi_core as tqc
import triharness_synth_codex as tsc

B7_BLRAT_SHA256 = "ca441327c8e02e7195c470dec5dee32ecd30ce178d984e6ee2c63d175284f36d"


def check(cond: bool, msg: str) -> None:
    """Fail-closed verification check (immune to Python -O optimization)."""
    if not cond:
        raise SystemExit(f"VERIFY FAILED: {msg}")


def require_int(val: object, label: str) -> int:
    """Strictly require an exact JSON integer (reject floats, booleans, strings)."""
    check(type(val) is int, f"{label} must be an integer, got {val!r} ({type(val).__name__})")
    return val


def sha256_file(path: pathlib.Path) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as fh:
        for chunk in iter(lambda: fh.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def parse_dimacs(path: pathlib.Path) -> tuple[int, list[list[int]]]:
    nvars = 0
    clauses: list[list[int]] = []
    with open(path, "r", encoding="ascii") as fh:
        for raw in fh:
            s = raw.strip()
            if not s or s.startswith("c"):
                continue
            if s.startswith("p cnf "):
                nvars = int(s.split()[2])
                continue
            lits = [int(tok) for tok in s.split()]
            check(len(lits) >= 1 and lits[-1] == 0, f"Malformed clause line in {path}")
            clauses.append(lits[:-1])
    return nvars, clauses


def run_cake_lpr(cake_bin: str, cnf: pathlib.Path, proof: pathlib.Path) -> tuple[bool, str]:
    cmd = [cake_bin, "--CML_HEAP_SIZE=1536", "--CML_STACK_SIZE=256", str(cnf), str(proof)]
    p = subprocess.run(cmd, capture_output=True, text=True)
    out = (p.stdout + " " + p.stderr).strip()
    ok = (p.returncode == 0) and ("s VERIFIED UNSAT" in out)
    return ok, out


def resolve_monolithic_proof(
    monolithic_dir: pathlib.Path,
    rel_path: str,
    tmp_dir: pathlib.Path,
) -> pathlib.Path:
    """Resolve a monolithic Zenodo proof from an unpacked directory or directly from monolithic_blrat_proofs.tar."""
    direct = monolithic_dir / rel_path
    if direct.exists():
        return direct
    tar_path = monolithic_dir / "monolithic_blrat_proofs.tar"
    check(tar_path.exists(), f"--full missing required file: {direct} (and no {tar_path})")
    out_path = tmp_dir / pathlib.Path(rel_path).name
    with tarfile.open(tar_path, "r") as tf:
        member = tf.extractfile(rel_path)
        check(member is not None, f"--full missing member {rel_path} inside {tar_path}")
        with open(out_path, "wb") as fh:
            shutil.copyfileobj(member, fh)
    return out_path


TRI_STEPS = ((1, 0), (-1, 0), (0, 1), (0, -1), (1, -1), (-1, 1))


def bfs_tri_ball_offsets(max_radius: int) -> dict[tuple[int, int], int]:
    """Independent 6-neighbor graph BFS distances from (0,0) on the triangular grid (no algebraic metric)."""
    dists: dict[tuple[int, int], int] = {(0, 0): 0}
    q: deque[tuple[int, int]] = deque([(0, 0)])
    while q:
        x, y = q.popleft()
        d = dists[(x, y)]
        if d >= max_radius:
            continue
        for dx, dy in TRI_STEPS:
            nxt = (x + dx, y + dy)
            if nxt not in dists:
                dists[nxt] = d + 1
                q.append(nxt)
    return dists


def replay_cnc_leaves(
    cake_bin: str,
    base_cnf_path: pathlib.Path,
    nv: int,
    ncl: int,
    vm: dict[tuple[int, int, int], int],
    leaves: list[dict],
    replay_dir: pathlib.Path,
    expected_total: int,
    leaf_limit: int | None,
    label: str,
    blrat_hash_key: str,
    jobs: int = 1,
) -> int:
    check(len(leaves) == expected_total, f"{label}: expected {expected_total} leaves in manifest, got {len(leaves)}")
    chosen = leaves[:leaf_limit] if leaf_limit else leaves
    base_lines = base_cnf_path.read_text(encoding="ascii").splitlines()
    tar_handles: dict[str, tarfile.TarFile] = {}
    tar_lock = threading.Lock()
    replayed = 0

    def run_one(idx: int, leaf: dict) -> str:
        with tempfile.TemporaryDirectory() as td:
            tdp = pathlib.Path(td)
            lits = [vm[(x, y, c)] for x, y, c in leaf["cube"]]
            leaf_cnf = tdp / "leaf.cnf"
            with open(leaf_cnf, "w", encoding="ascii") as fh:
                fh.write(f"p cnf {nv} {ncl + len(lits)}\n")
                for ln in base_lines[1:]:
                    fh.write(ln + "\n")
                for lit in lits:
                    fh.write(f"{lit} 0\n")
            check(sha256_file(leaf_cnf) == leaf["cnf_sha256"], f"{label}: leaf CNF hash mismatch on {leaf['cid']}")

            arc_file = leaf["archive_file"]
            direct = replay_dir / arc_file
            leaf_blrat = tdp / "leaf.blrat"
            if direct.exists():
                check(sha256_file(direct) == leaf["gz_sha256"], f"{label}: leaf gz hash mismatch: {direct}")
                gz_src = direct
            else:
                tname = leaf["archive_tar"]
                tpath = replay_dir / tname
                check(tpath.exists(), f"{label}: missing leaf archive {tpath} (or extracted {direct})")
                gz_src = tdp / "leaf.blrat.gz"
                with tar_lock:
                    if tname not in tar_handles:
                        tar_handles[tname] = tarfile.open(tpath, "r")
                    member_f = tar_handles[tname].extractfile(arc_file)
                    check(member_f is not None, f"{label}: missing {arc_file} in {tpath}")
                    with open(gz_src, "wb") as out_gz:
                        shutil.copyfileobj(member_f, out_gz)
                check(sha256_file(gz_src) == leaf["gz_sha256"], f"{label}: tar member gz hash mismatch on {leaf['cid']}")

            with gzip.open(gz_src, "rb") as gz, open(leaf_blrat, "wb") as out_f:
                shutil.copyfileobj(gz, out_f)
            check(sha256_file(leaf_blrat) == leaf[blrat_hash_key], f"{label}: decompressed BLRAT hash mismatch on {leaf['cid']}")
            ok_l, msg_l = run_cake_lpr(cake_bin, leaf_cnf, leaf_blrat)
            check(ok_l, f"{label}: cake_lpr failed on leaf {leaf['cid']}: {msg_l}")
            return str(leaf["cid"])

    try:
        workers = max(1, jobs)
        if workers == 1:
            for idx, leaf in enumerate(chosen, 1):
                run_one(idx, leaf)
                replayed += 1
                if idx == len(chosen) or idx % 20 == 0:
                    print(f"  PASS cake_lpr {label} leaf replay progress: {idx}/{len(chosen)} verified")
        else:
            with ThreadPoolExecutor(max_workers=workers) as pool:
                futs = [pool.submit(run_one, idx, leaf) for idx, leaf in enumerate(chosen, 1)]
                for fut in as_completed(futs):
                    fut.result()
                    replayed += 1
                    if replayed == len(chosen) or replayed % 20 == 0:
                        print(f"  PASS cake_lpr {label} leaf replay progress: {replayed}/{len(chosen)} verified")
    finally:
        for tf in tar_handles.values():
            tf.close()
    return replayed


def check_shot23(cake_bin: str | None) -> int:
    print("\n[1/5] Auditing Theorem 1: chi^{2,3}_rho(T) >= 15 (tiles, CNF, exact finite arithmetic, proof)...")
    summary = g23.verify_finite_double_counting(5)
    check(bool(summary["strictly_less_than_one"]), "Finite double-counting net density is not < 1")
    m0 = summary["explicit_M0"]
    bsize = lambda r: 1 + 3 * r * (r + 1)
    q_m, u_m, w_m = bsize(m0), bsize(m0 + 3), bsize(m0 - 2)
    print("  PASS exact tiles A_2..A_6 (sizes 7, 12, 19, 27, 37; diameters 2..6)")
    print(f"  PASS exact rational density: {summary['naive_cap']} - {summary['three_pair_loss']} = {summary['net_density']} ({summary['net_density_float']:.10f} < 1)")
    print(f"  PASS explicit finite ball theorem: M0={m0}, |Q_M|={q_m:,}, |U|={u_m:,}, |W|={w_m:,} -> B_{summary['explicit_finite_ball_radius']}^T(0) has no 14-coloring")

    nvars, clauses, _, _ = g23.build_shot23_cnf(5)
    cnf_path = ROOT / "proofs" / "shot23_R5.cnf"
    check(parse_dimacs(cnf_path) == (nvars, clauses), "shot23_R5.cnf mismatch against independent generator!")
    print(f"  PASS shot23_R5.cnf exact clause-for-clause match ({nvars} vars, {len(clauses)} clauses, sha256={sha256_file(cnf_path)[:16]}...)")

    replayed = 0
    if cake_bin:
        blrat_path = ROOT / "proofs" / "shot23_R5_v31.blrat"
        alrat_path = ROOT / "proofs" / "shot23_R5_v31.lrat"
        ok_b, msg_b = run_cake_lpr(cake_bin, cnf_path, blrat_path)
        check(ok_b, f"cake_lpr failed on binary LRAT: {msg_b}")
        replayed += 1
        print(f"  PASS cake_lpr binary LRAT ({blrat_path.stat().st_size} bytes): {msg_b}")

        ok_a, msg_a = run_cake_lpr(cake_bin, cnf_path, alrat_path)
        check(ok_a, f"cake_lpr failed on ASCII LRAT: {msg_a}")
        replayed += 1
        print(f"  PASS cake_lpr ASCII LRAT ({alrat_path.stat().st_size} bytes): {msg_a}")

        with tempfile.NamedTemporaryFile(suffix=".lrat", delete=False) as tmp:
            raw_lines = alrat_path.read_text(encoding="ascii").splitlines()
            tmp.write(("\n".join(raw_lines[:-2]) + "\n").encode("ascii"))
            trunc_path = pathlib.Path(tmp.name)
        try:
            ok_t, msg_t = run_cake_lpr(cake_bin, cnf_path, trunc_path)
            check(not ok_t, f"Tamper test FAILED: cake_lpr accepted truncated proof ({msg_t})")
            print(f"  PASS negative tamper test: truncated LRAT rejected ({msg_t})")
        finally:
            trunc_path.unlink(missing_ok=True)
    else:
        print("  NOT REPLAYED: cake_lpr not supplied (in-repo shot23 proofs unchecked in this run)")
    return replayed


def check_witnesses() -> None:
    print("\n[2/5] Auditing Theorems 2 & 3: chi^{2,3}_rho(T) <= 21 and chi_{S_2}(T) <= 18 (algebraic HNF + 6-neighbor BFS lift checks)...")
    wdir = ROOT / "proofs" / "witnesses"
    files = sorted(wdir.glob("*.json")) if wdir.exists() else []
    check(bool(files), "Expected periodic torus witnesses in proofs/witnesses/")

    exp_23_counts = [56, 56, 56, 26, 24, 26, 16, 14, 16, 14, 14, 14, 8, 8, 8, 6, 6, 6, 6, 6, 6]
    exp_s2_counts = [384, 384, 95, 96, 48, 30, 24, 24, 10, 10, 8, 8, 6, 5, 6, 6, 4, 4]
    verified_23_k21 = False
    verified_s2_k18 = False

    for wf in files:
        obj = json.loads(wf.read_text(encoding="utf-8"))
        prob = obj["problem"]
        k = require_int(obj["k"], f"{wf.name}:k")
        lat = obj["lattice"]
        a = require_int(lat["a"], f"{wf.name}:lattice.a")
        s = require_int(lat["s"], f"{wf.name}:lattice.s")
        b = require_int(lat["b"], f"{wf.name}:lattice.b")
        col: dict[tuple[int, int], int] = {}
        for entry in obj["coloring"]:
            check(isinstance(entry, list) and len(entry) == 3, f"{wf.name}: malformed coloring entry {entry!r}")
            x = require_int(entry[0], f"{wf.name}:x")
            y = require_int(entry[1], f"{wf.name}:y")
            c = require_int(entry[2], f"{wf.name}:c")
            check((x, y) not in col, f"{wf.name}: duplicate vertex {(x, y)}")
            col[(x, y)] = c

        if "2,3" in prob:
            check(k <= 21, f"Theorem 2 witness {wf.name} uses k={k} > 21")
            th = ts.thresholds_dn(2, 3, k)
            ind_th = {c: 2 + (c - 1) // 3 for c in range(1, k + 1)}
        elif "S_2" in prob:
            check(k <= 18, f"Theorem 3 witness {wf.name} uses k={k} > 18")
            th = ts.thresholds_s2(k)
            ind_th = {c: (1 if c <= 2 else c - 1) for c in range(1, k + 1)}
        else:
            raise SystemExit(f"VERIFY FAILED: Unknown witness problem type: {prob}")

        # Independent Verifier 1: algebraic HNF lattice-reduced metric (torus_search.py)
        ok, msg = ts.verify_infinite_lift(a, s, b, col, th)
        check(ok, f"Witness {wf.name} FAILED infinite-lift check: {msg}")

        # Independent Verifier 2: pure 6-neighbor graph BFS distance offsets (no algebraic metric)
        max_th = max(ind_th.values())
        bfs_offsets = bfs_tri_ball_offsets(max_th)
        check(len(col) == a * b, f"Incomplete coloring: {len(col)} != {a * b}")
        counts = [0] * k
        checked_offsets = 0
        for (x, y), c in col.items():
            check(1 <= c <= k, f"Out-of-range color {c} in {wf.name}")
            counts[c - 1] += 1
            lim = ind_th[c]
            for (dx, dy), dist in bfs_offsets.items():
                if dist == 0 or dist > lim:
                    continue
                nx, ny = x + dx, y + dy
                q, ry = divmod(ny, b)
                rx = (nx - q * s) % a
                check(col[(rx, ry)] != c, f"BFS lift conflict on {wf.name}: color {c} at graph dist {dist}")
                checked_offsets += 1

        if "2,3" in prob:
            check((a, s, b) == (14, 0, 28) and k == 21, f"Unexpected Theorem 2 witness params: lattice={(a, s, b)}, k={k}")
            check(counts == exp_23_counts and sum(counts) == 392, f"Unexpected (2,3) color counts: {counts}")
            check(checked_offsets == 22236, f"Unexpected (2,3) forbidden-radius offset count: {checked_offsets}")
            verified_23_k21 = True
        elif "S_2" in prob:
            check((a, s, b) == (24, 0, 48) and k == 18, f"Unexpected Theorem 3 witness params: lattice={(a, s, b)}, k={k}")
            check(counts == exp_s2_counts and sum(counts) == 1152, f"Unexpected S_2 color counts: {counts}")
            check(checked_offsets == 53652, f"Unexpected S_2 forbidden-radius offset count: {checked_offsets}")
            verified_s2_k18 = True

        print(f"  PASS {wf.name}: {prob} <= {k} (N={a*b:,}, exact class counts verified, algebraic HNF + 6-neighbor BFS lift checks passed across {checked_offsets:,} forbidden-radius offsets, sha256={sha256_file(wf)[:16]}...)")

    check(verified_23_k21, "Missing required Theorem 2 witness certifying chi^{2,3}_rho(T) <= 21 on (14,0,28)")
    check(verified_s2_k18, "Missing required Theorem 3 witness certifying chi_{S_2}(T) <= 18 on (24,0,48)")


def check_s2_certs(
    cake_bin: str | None,
    full: bool,
    monolithic_dir: pathlib.Path | None,
    replay_leaves: pathlib.Path | None,
    leaf_limit: int | None,
    jobs: int = 1,
) -> int:
    print("\n[3/5] Auditing Theorem 4: chi_{S_2}(T) >= 13 (164-leaf C&C + cover tautology) & pinned B_7 obstruction (implying chi_{S_2}(T) >= 12)...")
    nv6, cl6, _ = tsc.generate_cnf("tri2q", {"radius": 6}, 10)
    cnf6 = ROOT / "proofs" / "cert_B6_k10_unpinned.cnf"
    check(parse_dimacs(cnf6) == (nv6, cl6), "cert_B6_k10_unpinned.cnf mismatch!")
    print(f"  PASS cert_B6_k10_unpinned.cnf exact regeneration ({nv6} vars, {len(cl6)} clauses)")

    nv7, cl7, _ = ps2.encode_triharness_pinned(7, 11, 6)
    cnf7 = ROOT / "proofs" / "cert_B7_k11_pin6_tri.cnf"
    check(parse_dimacs(cnf7) == (nv7, cl7), "cert_B7_k11_pin6_tri.cnf mismatch!")
    check(ps2._tri_vertices(7)[0] == (0, 0) and [6] in cl7, "Origin pin missing on B7 k=11")
    check(len([c for c in cl7 if len(c) >= 4 and c[:2] == [1, 2]]) == 0, "Origin ALOD dominance leak on B7 k=11")
    print(f"  PASS cert_B7_k11_pin6_tri.cnf exact regeneration & origin-pin soundness ({nv7} vars, {len(cl7)} clauses)")

    b9_dir = ROOT / "proofs" / "b9_k12_pin7"
    nv9, cl9, vm9 = ps2.encode_triharness_pinned(9, 12, 7)
    base9 = b9_dir / "base_B9_k12_pin7.cnf"
    cov9 = b9_dir / "cover_tautology.cnf"
    cov9_blrat = b9_dir / "cover_tautology.blrat"
    man9 = json.loads((b9_dir / "b9_k12_164leaf_manifest.json").read_text(encoding="utf-8"))

    check(parse_dimacs(base9) == (nv9, cl9), "base_B9_k12_pin7.cnf mismatch!")
    check(sha256_file(base9) == man9["base_cnf_sha256"], "base_B9_k12_pin7.cnf hash mismatch!")
    check(len([c for c in cl9 if len(c) >= 4 and c[:2] == [1, 2]]) == 0, "Origin ALOD dominance leak on B9 k=12")
    print(f"  PASS base_B9_k12_pin7.cnf exact regeneration & origin-pin soundness ({nv9} vars, {len(cl9)} clauses)")

    cov_nv, cov_cl = parse_dimacs(cov9)
    check(cov_nv == nv9 and cov_cl[:len(cl9)] == cl9, "cover_tautology.cnf prefix != base_B9_k12_pin7.cnf!")
    extra_neg_cubes = {tuple(sorted(c)) for c in cov_cl[len(cl9):]}
    manifest_neg_cubes = {
        tuple(sorted(-vm9[(x, y, c)] for x, y, c in leaf["cube"]))
        for leaf in man9["leaves"]
    }
    check(len(extra_neg_cubes) == 164 and extra_neg_cubes == manifest_neg_cubes, "B9 cube coverage mismatch!")
    print("  PASS 164/164 B9 C&C leaf cube formulas match cover_tautology.cnf 1-to-1 (0 missing)")

    replayed = 0
    if cake_bin:
        ok_cov, msg_cov = run_cake_lpr(cake_bin, cov9, cov9_blrat)
        check(ok_cov, f"cake_lpr failed on B9 cover_tautology.blrat: {msg_cov}")
        replayed += 1
        print(f"  PASS cake_lpr B9 cover_tautology.blrat ({cov9_blrat.stat().st_size} bytes): {msg_cov}")
    else:
        print("  NOT REPLAYED: cake_lpr not supplied (B9 cover_tautology.blrat unchecked)")

    if full:
        check(bool(cake_bin), "--full requires --cake-lpr")
        check(
            monolithic_dir is not None and monolithic_dir.exists(),
            "--full requires --monolithic-dir pointing to Zenodo monolithic proofs or monolithic_blrat_proofs.tar",
        )
        with tempfile.TemporaryDirectory() as td:
            b7_blrat = resolve_monolithic_proof(monolithic_dir, "cert_B7_k11_pin6_tri.blrat", pathlib.Path(td))
            check(sha256_file(b7_blrat) == B7_BLRAT_SHA256, f"Hash mismatch: {b7_blrat}")
            ok7, msg7 = run_cake_lpr(cake_bin, cnf7, b7_blrat)
            check(ok7, f"cake_lpr failed on cert_B7_k11_pin6_tri.blrat: {msg7}")
            replayed += 1
            print(f"  PASS cake_lpr FULL replay cert_B7_k11_pin6_tri.blrat ({b7_blrat.stat().st_size / (1024*1024):.1f} MiB): {msg7}")

    if replay_leaves is not None:
        check(bool(cake_bin), "--replay-leaves requires --cake-lpr")
        check(replay_leaves.exists(), f"--replay-leaves path not found: {replay_leaves}")
        replayed += replay_cnc_leaves(
            cake_bin, base9, nv9, len(cl9), vm9, man9["leaves"], replay_leaves, 164, leaf_limit, "B9 k=12", "blrat_sha256", jobs=jobs
        )
    else:
        print("  NOTE 164 B9 leaf proofs NOT replayed in this run (pass --replay-leaves <dir> to replay all 164 leaves)")
    return replayed


def check_finite_balls(
    cake_bin: str | None,
    full: bool,
    monolithic_dir: pathlib.Path | None,
    replay_leaves: pathlib.Path | None,
    leaf_limit: int | None,
    jobs: int = 1,
) -> int:
    print("\n[4/5] Auditing Theorem 5: exact chi_{S_2}(B_r^T(0)) = 1, 3, 6, 8, 9, 10, 11, 12 (r=0..7)...")
    fb_dir = ROOT / "proofs" / "finite_balls_s2"
    summary = json.loads((fb_dir / "finite_balls_summary.json").read_text(encoding="utf-8"))

    def verify_ball_witness(path: pathlib.Path, exp_r: int, exp_k: int) -> None:
        w = json.loads(path.read_text(encoding="utf-8"))
        col: dict[tuple[int, int], int] = {}
        for entry in w["coloring"]:
            check(isinstance(entry, list) and len(entry) == 3, f"{path.name}: malformed coloring entry {entry!r}")
            x = require_int(entry[0], f"{path.name}:x")
            y = require_int(entry[1], f"{path.name}:y")
            c = require_int(entry[2], f"{path.name}:c")
            check((x, y) not in col, f"{path.name}: duplicate vertex {(x, y)}")
            col[(x, y)] = c
        verts = set(col.keys())
        check(verts == set(ps2._tri_vertices(exp_r)), f"{path.name}: vertex set mismatch")
        # Independent Checker 1: pairwise algebraic axial metric
        pts = list(col.items())
        for i, (u, cu) in enumerate(pts):
            check(1 <= cu <= exp_k, f"{path.name}: color {cu} out of range 1..{exp_k}")
            th = 1 if cu <= 2 else cu - 1
            for v, cv in pts[i + 1:]:
                if cu == cv:
                    dx, dy = u[0] - v[0], u[1] - v[1]
                    check(max(abs(dx), abs(dy), abs(dx + dy)) > th, f"{path.name}: algebraic distance conflict")
        # Independent Checker 2: induced-subgraph 6-neighbor BFS graph distance on B_r^T(0)
        for u, cu in pts:
            th = 1 if cu <= 2 else cu - 1
            seen = {u: 0}
            q: deque[tuple[int, int]] = deque([u])
            while q:
                cx, cy = q.popleft()
                d = seen[(cx, cy)]
                if d >= th:
                    continue
                for dx, dy in TRI_STEPS:
                    nxt = (cx + dx, cy + dy)
                    if nxt in verts and nxt not in seen:
                        seen[nxt] = d + 1
                        check(col[nxt] != cu, f"{path.name}: induced-BFS conflict at dist {d + 1}")
                        q.append(nxt)

    expected_radii = [0, 1, 2, 3, 4, 5, 6, 7]
    rows_by_r = {require_int(row["radius"], "finite_balls_summary:radius"): row for row in summary["exact_table"]}
    check(sorted(rows_by_r.keys()) == expected_radii, f"Unexpected finite-ball radii: {sorted(rows_by_r.keys())}")

    seq = []
    replayed_mono = 0
    replayed_b7_leaves = 0
    regenerated = 0
    for r in expected_radii:
        row = rows_by_r[r]
        k = require_int(row["exact_chi_s2"], f"finite_balls_summary:r={r}:exact_chi_s2")
        seq.append(k)
        verify_ball_witness(fb_dir / row["witness_file"], r, k)
        uc = row.get("unsat_cert")
        if r == 0:
            continue
        check(uc is not None, f"Missing required unsat_cert entry for radius r={r}")
        unsat_k = require_int(row["unsat_k"], f"finite_balls_summary:r={r}:unsat_k")
        check(unsat_k == k - 1, f"Unexpected unsat_k={unsat_k} for r={r}, k={k}")
        mode = uc["mode"]

        if r <= 6:
            expected_mode = "pure_direct" if r <= 4 else "triharness"
            check(mode == expected_mode, f"Unexpected finite-ball mode '{mode}' for r={r} (expected '{expected_mode}')")
            cnf_p = fb_dir / f"B{r}_k{unsat_k}_{mode}.cnf"
            check(sha256_file(cnf_p) == uc["cnf_sha256"], f"CNF sha256 mismatch for {cnf_p.name}")

            if mode == "pure_direct":
                exp_nv, exp_cl = tqc.encode_direct("tri2q", tqc.tri_ball_vertices(r), unsat_k)
            else:
                exp_nv, exp_cl, _ = tsc.generate_cnf("tri2q", {"radius": r}, unsat_k)
            check(parse_dimacs(cnf_p) == (exp_nv, exp_cl), f"{cnf_p.name} mismatch against independent {mode} generator!")
            regenerated += 1

            in_repo_blrat = fb_dir / f"B{r}_k{unsat_k}_{mode}.blrat"
            if r in (1, 2):
                if cake_bin:
                    check(in_repo_blrat.exists(), f"Missing required in-repo proof {in_repo_blrat}")
                    check(sha256_file(in_repo_blrat) == uc["blrat_sha256"], f"Hash mismatch: {in_repo_blrat}")
                    ok, msg = run_cake_lpr(cake_bin, cnf_p, in_repo_blrat)
                    check(ok, f"cake_lpr failed on {in_repo_blrat.name}: {msg}")
                    replayed_mono += 1
            elif cake_bin and in_repo_blrat.exists():
                check(sha256_file(in_repo_blrat) == uc["blrat_sha256"], f"Hash mismatch: {in_repo_blrat}")
                ok, msg = run_cake_lpr(cake_bin, cnf_p, in_repo_blrat)
                check(ok, f"cake_lpr failed on {in_repo_blrat.name}: {msg}")
                replayed_mono += 1
            elif full:
                check(bool(cake_bin) and monolithic_dir is not None and monolithic_dir.exists(), "--full requires valid --cake-lpr and --monolithic-dir")
                with tempfile.TemporaryDirectory() as td:
                    rel_blrat = f"finite_balls_s2/B{r}_k{unsat_k}_{mode}.blrat"
                    ext_blrat = resolve_monolithic_proof(monolithic_dir, rel_blrat, pathlib.Path(td))
                    check(sha256_file(ext_blrat) == uc["blrat_sha256"], f"Hash mismatch: {rel_blrat}")
                    ok, msg = run_cake_lpr(cake_bin, cnf_p, ext_blrat)
                    check(ok, f"cake_lpr failed on {rel_blrat}: {msg}")
                    replayed_mono += 1
        else:
            # r == 7 exact 37-leaf unpinned triharness C&C certificate
            check(mode == "triharness_cnc", f"Unexpected finite-ball mode '{mode}' for r=7 (expected 'triharness_cnc')")
            b7_dir = fb_dir / "B7_k11_exact"
            base7 = b7_dir / "base_B7_k11_unpinned.cnf"
            cov7 = b7_dir / "cover_tautology.cnf"
            cov7_blrat = b7_dir / "cover_tautology.blrat"
            man7 = json.loads((b7_dir / "manifest_B7_k11_exact.json").read_text(encoding="utf-8"))

            exp_nv7, exp_cl7, vm7 = tsc.generate_cnf("tri2q", {"radius": 7}, 11)
            check(parse_dimacs(base7) == (exp_nv7, exp_cl7), "base_B7_k11_unpinned.cnf mismatch against triharness_synth_codex(r=7,k=11)!")
            check(sha256_file(base7) == uc["base_cnf_sha256"] == man7["base_cnf_sha256"], "base_B7_k11_unpinned.cnf hash mismatch!")
            regenerated += 1

            cov7_nv, cov7_cl = parse_dimacs(cov7)
            check(cov7_nv == exp_nv7 and cov7_cl[:len(exp_cl7)] == exp_cl7, "B7 cover_tautology.cnf prefix mismatch!")
            extra7 = {tuple(sorted(c)) for c in cov7_cl[len(exp_cl7):]}
            man7_cubes = {tuple(sorted(-vm7[(x, y, c)] for x, y, c in lf["cube"])) for lf in man7["leaves"]}
            check(len(extra7) == 37 and extra7 == man7_cubes, "B7 37-leaf cube coverage mismatch!")
            print(f"  PASS base_B7_k11_unpinned.cnf exact regeneration ({exp_nv7} vars, {len(exp_cl7)} clauses) & 37/37 cube cover match")

            if cake_bin:
                check(sha256_file(cov7_blrat) == uc["cover_blrat_sha256"] == man7["cover_tautology"]["blrat_sha256"], "B7 cover_tautology.blrat hash mismatch!")
                ok_c7, msg_c7 = run_cake_lpr(cake_bin, cov7, cov7_blrat)
                check(ok_c7, f"cake_lpr failed on B7 cover_tautology.blrat: {msg_c7}")
                replayed_mono += 1
                print(f"  PASS cake_lpr B7 cover_tautology.blrat ({cov7_blrat.stat().st_size} bytes): {msg_c7}")
            else:
                print("  NOT REPLAYED: cake_lpr not supplied (B7 cover_tautology.blrat unchecked)")

            if replay_leaves is not None:
                check(bool(cake_bin), "--replay-leaves requires --cake-lpr")
                replayed_b7_leaves += replay_cnc_leaves(
                    cake_bin, base7, exp_nv7, len(exp_cl7), vm7, man7["leaves"], replay_leaves, 37, leaf_limit, "B7 k=11", "raw_blrat_sha256", jobs=jobs
                )
            else:
                print("  NOTE 37 B7 leaf proofs NOT replayed in this run (pass --replay-leaves <dir> to replay all 37 leaves)")

    if full:
        check(replayed_mono == 7, f"--full required 7/7 finite-ball proofs (B1..B6 + B7 cover), got {replayed_mono}")
    check(seq == [1, 3, 6, 8, 9, 10, 11, 12], f"Unexpected sequence: {seq}")
    print(f"  PASS exact finite ball sequence r=0..7: {seq} (8/8 SAT witnesses checked via algebraic + BFS checkers; {regenerated}/7 CNFs independently regenerated & hash-matched; {replayed_mono}/7 monolithic+cover proofs & {replayed_b7_leaves} B7 leaves replayed in this run)")
    return replayed_mono + replayed_b7_leaves


def check_benchmark_data() -> None:
    print("\n[5/5] Auditing exploratory benchmark JSON integrity (Milestone 1 + Phase 3B)...")
    v2_dir = ROOT / "benchmark" / "phase3_v2"
    m1_ctrl = json.loads((v2_dir / "m1_ctrl.json").read_text(encoding="utf-8"))
    m1_tri = json.loads((v2_dir / "m1_tri.json").read_text(encoding="utf-8"))
    ctrl_ho = [sum(1 for x in row["heldout"] if x["status"].endswith("VERIFIED")) for row in m1_ctrl]
    tri_ho = [sum(1 for x in row["heldout"] if x["status"].endswith("VERIFIED")) for row in m1_tri]
    check(ctrl_ho == [5, 5, 5], f"Unexpected M1 ctrl solved: {ctrl_ho}")
    check(tri_ho == [6, 5, 5], f"Unexpected M1 tri solved: {tri_ho}")

    p3_expected = {
        "torus_dn": (0, 5),
        "cyl_strip": (5, 5),
        "density_miss": (5, 5),
        "hex_pack": (5, 5),
    }
    ctrl_tot, tri_tot = sum(ctrl_ho), sum(tri_ho)
    for fam, (ec, et) in p3_expected.items():
        rows = json.loads((v2_dir / f"{fam}.json").read_text(encoding="utf-8"))
        by_enc = {r["encoder"]: sum(1 for x in r["heldout"] if x["status"].endswith("VERIFIED")) for r in rows}
        c_arm = next(v for k, v in by_enc.items() if k.startswith("ctrl_"))
        t_arm = next(v for k, v in by_enc.items() if k.startswith("tri_"))
        check((c_arm, t_arm) == (ec, et), f"{fam} mismatch: got {(c_arm, t_arm)}, exp {(ec, et)}")
        ctrl_tot += c_arm
        tri_tot += t_arm

    check((ctrl_tot, tri_tot) == (30, 36), f"Aggregate mismatch: {(ctrl_tot, tri_tot)}")
    print(f"  PASS M1 3x3 (CaDiCaL 3.1.0): controls {ctrl_ho} vs triharness {tri_ho}")
    print(f"  PASS Phase 3B 4 families + M1 aggregate (under strict evaluator): {tri_tot}/38 vs {ctrl_tot}/38 (see benchmark/BENCHMARK_REPORT.md for format-normalized 36/38 vs 35/38 sensitivity)")


def main() -> int:
    if not __debug__:
        raise SystemExit("VERIFY FAILED: refusing to run under optimized Python (-O/-OO); re-run without -O.")

    ap = argparse.ArgumentParser(description="Verify all formally checked proofs, witnesses, and benchmark artifacts.")
    ap.add_argument("--cake-lpr", default=shutil.which("cake_lpr"), help="Path to cake_lpr binary")
    ap.add_argument("--full", action="store_true", help="Strict full monolithic check: require --cake-lpr and replay B7 pinned + B1..B6 + both C&C covers")
    ap.add_argument("--monolithic-dir", type=pathlib.Path, default=None, help="Directory holding monolithic_blrat_proofs.tar or its extracted contents")
    ap.add_argument("--replay-leaves", type=pathlib.Path, default=None, help="Directory holding b9_k12_leaves_b{1,2}.tar and b7_k11_exact_leaves.tar (or extracted dirs)")
    ap.add_argument("--leaf-limit", type=int, default=None, help="Optional cap per C&C suite on number of leaves to replay (for smoke testing)")
    ap.add_argument("--jobs", type=int, default=1, help="Parallel worker count for C&C leaf replay (default: 1)")
    args = ap.parse_args()

    if args.full and args.replay_leaves and not args.leaf_limit:
        mode_label = "FULL STRICT AUDIT"
    elif args.full and args.replay_leaves and args.leaf_limit:
        mode_label = f"FULL MONOLITHIC + PARTIAL LEAF AUDIT (limit={args.leaf_limit}/suite)"
    elif args.full:
        mode_label = "FULL MONOLITHIC AUDIT (C&C leaves not replayed)"
    else:
        mode_label = "PARTIAL QUICK AUDIT"

    print(f"=== TRIANGULAR-GRID PACKING CERTIFICATES: {mode_label} ===")
    n_replayed = 0
    n_replayed += check_shot23(args.cake_lpr)
    check_witnesses()
    n_replayed += check_s2_certs(args.cake_lpr, args.full, args.monolithic_dir, args.replay_leaves, args.leaf_limit, jobs=args.jobs)
    n_replayed += check_finite_balls(args.cake_lpr, args.full, args.monolithic_dir, args.replay_leaves, args.leaf_limit, jobs=args.jobs)
    check_benchmark_data()
    print(f"\n{mode_label} PASSED (cake_lpr proofs replayed in this run: {n_replayed}).")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
