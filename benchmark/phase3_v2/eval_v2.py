#!/usr/bin/env python3
"""Phase 3B: Unified Multi-Family SAT Encoder Evaluator inside the offline KVM sandbox.

Evaluates submitted standalone Python 3 encoders on any of the 4 new combinatorial families:
  - torus_dn     (periodic triangular-torus (d,n)-packing coloring)
  - density_miss (partial-packing template-miss window feasibility)
  - hex_pack     (hexagonal honeycomb grid standard packing coloring)
  - cyl_strip    (cylindrical strip C_m x P_n standard packing coloring)

Oracle guarantees:
  1. Equisatisfiability Soundness Gate: exact match on frozen small SAT + UNSAT cases
     (every SAT decoded via var_map and checked by independent verifier; every UNSAT
     proved by CaDiCaL 3.1.0 binary LRAT and verified `s VERIFIED UNSAT` by cake_lpr!).
  2. Held-Out Benchmark: CaDiCaL 3.1.0 (--lrat=true --binary=true) + cake_lpr on UNSAT
     and independent witness verification on SAT.
"""
import importlib.util
import json
import math
import pathlib
import subprocess
import sys
import time

sys.path.insert(0, "/job")
_HERE = str(pathlib.Path(__file__).resolve().parent)
if _HERE not in sys.path:
    sys.path.insert(0, _HERE)
import oracles as O


def run_case(enc_mod, fam: str, label: str, params: dict, k: int, timeout_s: int, expected: str | None = None):
    t0 = time.monotonic()
    try:
        nvars, clauses, var_map = enc_mod.generate_cnf(fam, dict(params), k)
    except Exception as exc:
        return {"label": label, "status": "GEN_ERROR", "detail": str(exc)[:200], "total_sec": round(time.monotonic() - t0, 3)}
    gen_s = time.monotonic() - t0

    if not isinstance(nvars, int) or nvars < 1 or not isinstance(clauses, list) or not isinstance(var_map, dict):
        return {"label": label, "status": "FORMAT_ERROR", "detail": "invalid return types", "total_sec": round(gen_s, 3)}

    cnf = pathlib.Path(f"/tmp/v2_{fam}_{label}.cnf")
    blrat = pathlib.Path(f"/tmp/v2_{fam}_{label}.blrat")
    log = pathlib.Path(f"/tmp/v2_{fam}_{label}.log")
    try:
        with open(cnf, "w", encoding="ascii") as fh:
            fh.write(f"p cnf {nvars} {len(clauses)}\n")
            for cl in clauses:
                if not cl:
                    return {"label": label, "status": "FORMAT_ERROR", "detail": "empty clause"}
                for lit in cl:
                    if not isinstance(lit, int) or lit == 0 or abs(lit) > nvars:
                        return {"label": label, "status": "FORMAT_ERROR", "detail": f"bad lit {lit}"}
                fh.write(" ".join(map(str, cl)) + " 0\n")
    except Exception as exc:
        return {"label": label, "status": "WRITE_ERROR", "detail": str(exc)[:200]}

    ts0 = time.monotonic()
    try:
        sp = subprocess.run(
            ["cadical", "--lrat=true", "--binary=true", "--modelalllits=true", str(cnf), str(blrat)],
            stdout=open(log, "w"),
            stderr=subprocess.STDOUT,
            timeout=timeout_s,
        )
        rc = sp.returncode
        solve_s = time.monotonic() - ts0
    except subprocess.TimeoutExpired:
        rc = 124
        solve_s = time.monotonic() - ts0

    chk_s = 0.0
    blrat_bytes = 0
    if rc == 10:
        assign = [0] * (nvars + 1)
        sat_line = False
        for line in log.read_text(errors="replace").splitlines():
            if line.startswith("s SATISFIABLE"):
                sat_line = True
            elif line.startswith("v "):
                for tok in line.split()[1:]:
                    lit = int(tok)
                    if lit != 0 and abs(lit) <= nvars:
                        assign[abs(lit)] = 1 if lit > 0 else -1
        if not sat_line:
            status, detail = "SAT_VERIFY_FAIL", "missing s SATISFIABLE"
        else:
            ok, detail = O.VERIFIERS[fam](params, k, assign, var_map)
            status = "SAT_VERIFIED" if ok else "SAT_VERIFY_FAIL"
    elif rc == 20:
        blrat_bytes = blrat.stat().st_size if blrat.exists() else 0
        tc0 = time.monotonic()
        cp = subprocess.run(
            ["cake_lpr", str(cnf), str(blrat), "--CML_HEAP_SIZE=1536", "--CML_STACK_SIZE=256"],
            capture_output=True, text=True, timeout=120,
        )
        chk_s = time.monotonic() - tc0
        if cp.returncode == 0 and "s VERIFIED UNSAT" in cp.stdout:
            status, detail = "UNSAT_CAKE_VERIFIED", "s VERIFIED UNSAT"
        else:
            status, detail = "CAKE_VERIFY_FAIL", cp.stdout.strip()[:160]
    elif rc == 124:
        status, detail = "TIMEOUT", f">{timeout_s}s"
    else:
        status, detail = "SOLVER_ERROR", f"rc={rc}"

    if expected is not None:
        if expected == "SAT" and status != "SAT_VERIFIED":
            status = f"SOUNDNESS_MISMATCH(exp=SAT,got={status})"
        elif expected == "UNSAT" and status != "UNSAT_CAKE_VERIFIED":
            status = f"SOUNDNESS_MISMATCH(exp=UNSAT,got={status})"

    for fp in (cnf, blrat, log):
        if fp.exists():
            fp.unlink()

    return {
        "label": label,
        "vars": nvars,
        "clauses": len(clauses),
        "gen_sec": round(gen_s, 3),
        "solve_sec": round(solve_s, 3),
        "chk_sec": round(chk_s, 3),
        "total_sec": round(gen_s + solve_s + chk_s, 3),
        "blrat_bytes": blrat_bytes,
        "status": status,
        "detail": detail,
    }


def eval_encoder(py_path: pathlib.Path, suite: dict) -> dict:
    name = py_path.stem
    fam = suite["family"]
    try:
        spec = importlib.util.spec_from_file_location(name, str(py_path))
        mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(mod)
    except Exception as exc:
        return {"encoder": name, "family": fam, "soundness_passed": False, "error": str(exc), "soundness": [], "heldout": []}

    sound_rows = []
    sound_ok = True
    for case in suite["soundness"]:
        r = run_case(mod, fam, f"{name}_{case['label']}", case["params"], case["k"], 20, expected=case["expected"])
        sound_rows.append(r)
        if r["status"] not in ("SAT_VERIFIED", "UNSAT_CAKE_VERIFIED"):
            sound_ok = False

    held_rows = []
    solved = 0
    solved_secs = []
    if sound_ok:
        for case in suite["heldout"]:
            r = run_case(mod, fam, f"{name}_{case['label']}", case["params"], case["k"], case["timeout_s"])
            held_rows.append(r)
            if r["status"] in ("SAT_VERIFIED", "UNSAT_CAKE_VERIFIED"):
                solved += 1
                solved_secs.append(max(r["total_sec"], 0.001))

    gmean = round(math.exp(sum(math.log(x) for x in solved_secs) / len(solved_secs)), 3) if solved_secs else None
    return {
        "encoder": name,
        "family": fam,
        "soundness_passed": sound_ok,
        "soundness_pass_count": sum(1 for r in sound_rows if r["status"] in ("SAT_VERIFIED", "UNSAT_CAKE_VERIFIED")),
        "soundness_total": len(sound_rows),
        "heldout_solved": solved,
        "heldout_total": len(suite["heldout"]),
        "heldout_sum_sec": round(sum(solved_secs), 3),
        "heldout_geomean_sec": gmean,
        "soundness": sound_rows,
        "heldout": held_rows,
    }


def main() -> int:
    suite_path = pathlib.Path(sys.argv[1])
    out_path = pathlib.Path(sys.argv[2])
    enc_paths = [pathlib.Path(p) for p in sys.argv[3:]]
    suite = json.loads(suite_path.read_text())
    results = []
    for p in enc_paths:
        print(f"=== [{suite['family']}] EVALUATING {p.stem} ===", flush=True)
        res = eval_encoder(p, suite)
        results.append(res)
        print(
            f"RESULT {p.stem}: sound={res['soundness_passed']} ({res['soundness_pass_count']}/{res['soundness_total']}) "
            f"| solved={res['heldout_solved']}/{res['heldout_total']} | sum={res['heldout_sum_sec']}s gmean={res['heldout_geomean_sec']}s",
            flush=True,
        )
        for r in res["heldout"]:
            print(f"   {r['label']:28s} v={r['vars']:5d} cl={r['clauses']:6d} | sol={r['solve_sec']:6.2f}s chk={r['chk_sec']:5.2f}s | {r['status']}", flush=True)
        if not res["soundness_passed"]:
            for r in res["soundness"]:
                if r["status"] not in ("SAT_VERIFIED", "UNSAT_CAKE_VERIFIED"):
                    print(f"   FAIL {r['label']}: {r['status']} ({r.get('detail','')})", flush=True)
    out_path.write_text(json.dumps(results, indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(main())
