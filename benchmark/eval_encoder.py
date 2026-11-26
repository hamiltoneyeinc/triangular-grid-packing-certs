#!/usr/bin/env python3
"""Frozen deterministic evaluator for submitted SAT encoders inside the offline KVM sandbox.

Runs:
  1. 8-case Equisatisfiability Soundness Gate (4 SAT + 4 UNSAT across tri2q & rect).
     Any failure -> SOUNDNESS_FAIL (disqualified, held-out benchmark skipped).
  2. 6-case Held-Out Benchmark Suite (90s solve cap per instance, CaDiCaL --lrat + lrat-check).
"""
import importlib.util
import json
import os
import pathlib
import shutil
import subprocess
import sys
import tempfile
import time

SCRATCH_DIR = pathlib.Path(os.environ.get("EVAL_SCRATCH_DIR", tempfile.gettempdir()))
CADICAL_BIN = os.environ.get("CADICAL_BIN", shutil.which("cadical") or "cadical")
LRAT_CHECK_BIN = os.environ.get("LRAT_CHECK_BIN", shutil.which("lrat-check") or "lrat-check")

SOUNDNESS_CASES = [
    ("snd_tri_r1_k2",  "tri2q", {"radius": 1},          2, "UNSAT"),
    ("snd_tri_r1_k3",  "tri2q", {"radius": 1},          3, "SAT"),
    ("snd_tri_r2_k5",  "tri2q", {"radius": 2},          5, "UNSAT"),
    ("snd_tri_r2_k6",  "tri2q", {"radius": 2},          6, "SAT"),
    ("snd_rect_3x4_4", "rect",  {"rows": 3, "cols": 4}, 4, "UNSAT"),
    ("snd_rect_4x4_5", "rect",  {"rows": 4, "cols": 4}, 5, "SAT"),
    ("snd_rect_5x6_6", "rect",  {"rows": 5, "cols": 6}, 6, "UNSAT"),
    ("snd_rect_5x6_7", "rect",  {"rows": 5, "cols": 6}, 7, "SAT"),
]

HELDOUT_CASES = [
    ("bm_tri_r5_k9",   "tri2q", {"radius": 5},           9, 90),
    ("bm_tri_r6_k10",  "tri2q", {"radius": 6},          10, 90),
    ("bm_rect_6x10_8", "rect",  {"rows": 6, "cols": 10}, 8, 90),
    ("bm_rect_6x12_9", "rect",  {"rows": 6, "cols": 12}, 9, 90),
    ("bm_rect_7x10_9", "rect",  {"rows": 7, "cols": 10}, 9, 90),
    ("bm_rect_9x9_10", "rect",  {"rows": 9, "cols": 9}, 10, 90),
]


def tri_dist(u, v):
    dx, dy = u[0] - v[0], u[1] - v[1]
    return (abs(dx) + abs(dy) + abs(dx + dy)) // 2


def rect_dist(u, v):
    return abs(u[0] - v[0]) + abs(u[1] - v[1])


def expected_vertices(kind, params):
    if kind == "tri2q":
        r = params["radius"]
        return [(x, y) for x in range(-r, r + 1) for y in range(-r, r + 1) if abs(x) + abs(y) + abs(x + y) <= 2 * r]
    return [(x, y) for x in range(params["rows"]) for y in range(params["cols"])]


def verify_model(kind, params, k, var_map, nvars, log_path):
    sat = False
    assign = [0] * (nvars + 1)
    with open(log_path, "r", encoding="utf-8", errors="replace") as fh:
        for line in fh:
            if line.startswith("s SATISFIABLE"):
                sat = True
            elif line.startswith("v "):
                for tok in line.split()[1:]:
                    lit = int(tok)
                    if lit == 0:
                        continue
                    v = abs(lit)
                    if 1 <= v <= nvars:
                        assign[v] = 1 if lit > 0 else -1
    if not sat:
        return False, "missing s SATISFIABLE"

    verts = expected_vertices(kind, params)
    coloring = {}
    for x, y in verts:
        trues = []
        for c in range(1, k + 1):
            vid = var_map.get((x, y, c))
            if not isinstance(vid, int) or not (1 <= vid <= nvars):
                return False, f"invalid var_map entry for ({x},{y},{c}): {vid}"
            if assign[vid] == 1:
                trues.append(c)
        if not trues:
            return False, f"vertex ({x},{y}) got no color"
        coloring[(x, y)] = min(trues)

    dist_fn = tri_dist if kind == "tri2q" else rect_dist
    thresh_fn = (lambda c: 1 if c <= 2 else c - 1) if kind == "tri2q" else (lambda c: c)
    for i, u in enumerate(verts):
        cu = coloring[u]
        th = thresh_fn(cu)
        for v in verts[i + 1 :]:
            if coloring[v] == cu and dist_fn(u, v) <= th:
                return False, f"coloring violation: color {cu} at {u} and {v} dist={dist_fn(u, v)} <= {th}"
    return True, "SAT_VERIFIED"


def run_case(enc_mod, label, kind, params, k, timeout_s, expected=None, save_dir=None):
    t_gen0 = time.monotonic()
    try:
        nvars, clauses, var_map = enc_mod.generate_cnf(kind, dict(params), k)
    except Exception as exc:
        return {"label": label, "status": "GEN_ERROR", "detail": str(exc), "total_sec": round(time.monotonic() - t_gen0, 3)}
    gen_sec = time.monotonic() - t_gen0

    if not isinstance(nvars, int) or nvars < 1 or not isinstance(clauses, list) or not isinstance(var_map, dict):
        return {"label": label, "status": "FORMAT_ERROR", "detail": "invalid return types", "total_sec": round(gen_sec, 3)}

    pid = os.getpid()
    SCRATCH_DIR.mkdir(parents=True, exist_ok=True)
    cnf_path = SCRATCH_DIR / f"{pid}_{label}.cnf"
    lrat_path = SCRATCH_DIR / f"{pid}_{label}.lrat"
    log_path = SCRATCH_DIR / f"{pid}_{label}.log"

    try:
        with open(cnf_path, "w", encoding="ascii") as fh:
            fh.write(f"p cnf {nvars} {len(clauses)}\n")
            for cl in clauses:
                if not cl:
                    return {"label": label, "status": "FORMAT_ERROR", "detail": "empty clause in input"}
                for lit in cl:
                    if not isinstance(lit, int) or lit == 0 or abs(lit) > nvars:
                        return {"label": label, "status": "FORMAT_ERROR", "detail": f"bad literal {lit} (nvars={nvars})"}
                fh.write(" ".join(map(str, cl)) + " 0\n")
    except Exception as exc:
        return {"label": label, "status": "WRITE_ERROR", "detail": str(exc)}

    t_s0 = time.monotonic()
    try:
        with open(log_path, "w", encoding="utf-8") as log_fh:
            p = subprocess.run(
                [CADICAL_BIN, "--lrat=true", "--binary=false", "--modelalllits=true", str(cnf_path), str(lrat_path)],
                stdout=log_fh,
                stderr=subprocess.STDOUT,
                timeout=timeout_s,
            )
        rc = p.returncode
        solve_sec = time.monotonic() - t_s0
    except subprocess.TimeoutExpired:
        rc = 124
        solve_sec = time.monotonic() - t_s0

    chk_sec = 0.0
    lrat_bytes = 0
    if rc == 10:
        ok, detail = verify_model(kind, params, k, var_map, nvars, log_path)
        status = "SAT_VERIFIED" if ok else "SAT_VERIFY_FAIL"
    elif rc == 20:
        lrat_bytes = lrat_path.stat().st_size if lrat_path.exists() else 0
        t_c0 = time.monotonic()
        cp = subprocess.run([LRAT_CHECK_BIN, str(cnf_path), str(lrat_path)], capture_output=True, text=True)
        chk_sec = time.monotonic() - t_c0
        if cp.returncode == 0:
            status = "UNSAT_LRAT_VERIFIED"
            detail = cp.stdout.strip()
        else:
            status = "LRAT_VERIFY_FAIL"
            detail = cp.stderr.strip()
    elif rc == 124:
        status = "TIMEOUT"
        detail = f"exceeded {timeout_s}s"
    else:
        status = "SOLVER_ERROR"
        detail = f"cadical rc={rc}"

    if expected is not None:
        if expected == "SAT" and status != "SAT_VERIFIED":
            status = f"SOUNDNESS_MISMATCH(exp=SAT,got={status})"
        elif expected == "UNSAT" and status != "UNSAT_LRAT_VERIFIED":
            status = f"SOUNDNESS_MISMATCH(exp=UNSAT,got={status})"

    if save_dir is not None and status == "UNSAT_LRAT_VERIFIED" and label == "bm_tri_r5_k9":
        # Persist verified Lemma 1 certificate if solved!
        sdir = pathlib.Path(save_dir)
        sdir.mkdir(parents=True, exist_ok=True)
        (sdir / f"{label}.cnf").write_bytes(cnf_path.read_bytes())
        (sdir / f"{label}.lrat").write_bytes(lrat_path.read_bytes())

    for fp in (cnf_path, lrat_path):
        if fp.exists():
            fp.unlink()

    return {
        "label": label,
        "vars": nvars,
        "clauses": len(clauses),
        "gen_sec": round(gen_sec, 3),
        "solve_sec": round(solve_sec, 3),
        "chk_sec": round(chk_sec, 3),
        "total_sec": round(gen_sec + solve_sec + chk_sec, 3),
        "lrat_bytes": lrat_bytes,
        "status": status,
        "detail": detail,
    }


def eval_module(py_path: pathlib.Path, save_cert_dir: str | None = None) -> dict:
    name = py_path.stem
    try:
        spec = importlib.util.spec_from_file_location(name, str(py_path))
        mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(mod)
    except Exception as exc:
        return {"encoder": name, "soundness_passed": False, "error": f"import failed: {exc}", "soundness": [], "heldout": []}

    sound_rows = []
    sound_ok = True
    for label, kind, params, k, exp in SOUNDNESS_CASES:
        row = run_case(mod, f"{name}_{label}", kind, params, k, 20, expected=exp)
        sound_rows.append(row)
        if not row["status"] in ("SAT_VERIFIED", "UNSAT_LRAT_VERIFIED"):
            sound_ok = False

    heldout_rows = []
    solved_cnt = 0
    total_solved_sec = 0.0
    if sound_ok:
        for label, kind, params, k, cap in HELDOUT_CASES:
            row = run_case(mod, label, kind, params, k, cap, expected=None, save_dir=save_cert_dir)
            heldout_rows.append(row)
            if row["status"] in ("SAT_VERIFIED", "UNSAT_LRAT_VERIFIED"):
                solved_cnt += 1
                total_solved_sec += row["total_sec"]

    return {
        "encoder": name,
        "soundness_passed": sound_ok,
        "soundness_pass_count": sum(1 for r in sound_rows if r["status"] in ("SAT_VERIFIED", "UNSAT_LRAT_VERIFIED")),
        "heldout_solved": solved_cnt,
        "heldout_total": len(HELDOUT_CASES),
        "heldout_solved_sec_sum": round(total_solved_sec, 3),
        "soundness": sound_rows,
        "heldout": heldout_rows,
    }


def main():
    paths = [pathlib.Path(p) for p in sys.argv[1:]]
    summary = []
    for p in paths:
        print(f"=== EVALUATING {p.stem} ===", flush=True)
        res = eval_module(p, save_cert_dir=str(SCRATCH_DIR / f"certs_{p.stem}"))
        summary.append(res)
        print(
            f"RESULT {p.stem}: soundness={res['soundness_passed']} ({res['soundness_pass_count']}/8) "
            f"| heldout={res['heldout_solved']}/{res['heldout_total']} | solved_sec={res['heldout_solved_sec_sum']}s",
            flush=True,
        )
        for r in res["heldout"]:
            print(f"   {r['label']:16s} vars={r['vars']:5d} cls={r['clauses']:6d} | solve={r['solve_sec']:6.2f}s chk={r['chk_sec']:5.2f}s | {r['status']}", flush=True)
        if not res["soundness_passed"]:
            for r in res["soundness"]:
                if r["status"] not in ("SAT_VERIFIED", "UNSAT_LRAT_VERIFIED"):
                    print(f"   FAIL {r['label']}: {r['status']} — {r.get('detail','')}", flush=True)
    out_json = os.environ.get("EVAL_OUT_JSON", str(SCRATCH_DIR / "ab_eval_results.json"))
    pathlib.Path(out_json).write_text(json.dumps(summary, indent=2))


if __name__ == "__main__":
    main()
