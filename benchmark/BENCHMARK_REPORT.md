# Exploratory Technical Report: Multi-Family vs. Single-Family AI SAT-Encoding Synthesis

This companion technical report documents the frozen-protocol SAT-encoding synthesis experiments that produced `src/triharness_synth_codex.py`. It is intentionally separated from the pure-mathematics manuscript (`paper/main.tex`) because two of the five evaluation families saturated at 5/5 across all arms and one family (`torus_dn`) exhibited a critical format-gate sensitivity documented transparently below.

## Key Methodological Caveats (Read First)

1. **Locally frozen protocol, not externally preregistered:** Task specs (`ENCODER_SPEC.md`, `phase3_v2/suites/*.json`) were frozen on disk prior to runs, not deposited in an external timestamped registry.
2. **Critical `torus_dn` format-gate sensitivity (36/38 vs 30/38 raw → 36/38 vs 35/38 normalized):**
   - Under the original strict evaluator (`phase3_v2/eval_v2.py:43-51`), any empty clause `[]` was rejected as `FORMAT_ERROR`, even though an empty clause is valid DIMACS for a trivially unsatisfiable formula and the task prompt did not forbid it.
   - `ctrl_codex_synth` returned an empty clause on two calibration instances (`s_4x4_12_k5`, `s_5x5_12_k6`) where its capacity bound correctly proved UNSAT, causing a format-gate disqualification (`0/5` held-out evaluated).
   - `tri_codex_synth` and `neon_p1` applied the same capacity-bound shortcut spelled as two contradictory unit clauses `[1], [-1]`, passing the evaluator and earning `UNSAT_CAKE_VERIFIED` (`5/5` in `0.01s`). Note that `cake_lpr` on `[1], [-1]` only certifies $x \land \neg x$, not the underlying torus constraints.
   - **Independent diagnostic replay (accepting valid DIMACS empty clauses):** Replaying `ctrl_codex_synth` with empty clauses permitted passed all 4/4 calibration cases (2 SAT witnesses + 2 `cake_lpr` UNSAT proofs) and solved all **5/5** held-out cases (`cake_lpr` verified).
   - **Resulting sensitivity:** Raw strict-evaluator aggregate is **36/38 vs 30/38** (`7/7` vs `6/7` calibration passes); format-normalized aggregate is **36/38 vs 35/38** (`7/7` vs `7/7` passes). Do **not** cite `torus_dn` as a "soundness rescue"—it was a format-gate rejection.
3. **Matched call budget & solver notes:** Each synthesized arm used 4 frontier model calls (3 blind proposals + 1 blind synthesizer; equal call count, not equal token count). Milestone 1 (`tri2q + rect`) used `lrat-check` (including in the CaDiCaL 3.1.0 `--modelalllits=true` rerun), and its `2/6` direct baseline came from an earlier `60s` calibration run (`90s` cap for evaluated arms). One synthesis prompt on Milestone 1 (`prompt_synth_tri.md`) inadvertently referenced a proposal family name.

---

## Full Results Across All 5 Families (7 Matched Control-vs-Triharness Pairs, 38 Arm-Evaluations)

All Phase 3B and symmetric Milestone 1 runs below used `CaDiCaL 3.1.0 --modelalllits=true` (`cake_lpr` on Phase 3B; `lrat-check` on Milestone 1).

| Family (Synthesizer, Per-Instance Cap) | Direct Baseline | Same-Family Control | 3-Family Triharness | Notes |
|---|---:|---|---|---|
| **M1: `tri2q + rect`** (Codex, 90s) | 2/6 *(60s cal)* | `ctrl_codex`: 8/8 cal, **5/6** (21.74s) | `tri_codex`: 8/8 cal, **6/6** (109.14s) | Only arm solving `B_6, k=10` (80.36s solve / 86.13s total) across all 6 symmetric arms |
| **M1: `tri2q + rect`** (Claude, 90s) | 2/6 *(60s cal)* | `ctrl_claude`: 8/8 cal, **5/6** (30.24s) | `tri_claude`: 8/8 cal, **5/6** (135.92s) | `tri_claude` solved 6/6 on CaDiCaL 1.7.4 (178.7s) but hit 90s cap on 3.1.0 |
| **M1: `tri2q + rect`** (Gemini, 90s) | 2/6 *(60s cal)* | `ctrl_gemini`: 8/8 cal, **5/6** (27.23s) | `tri_gemini`: 8/8 cal, **5/6** (29.88s) | Tie (5/6 vs 5/6) |
| **P3: `torus_dn`** (Codex, 30s) | 2/5 | `ctrl_codex`: **FORMAT_ERROR** raw (**0/5**); **5/5** if empty clause allowed | `tri_codex`: 4/4 cal, **5/5** (0.01s*) | Format-gate artifact (*both use capacity shortcut; `claude_p1` solved 5/5 in 3.98s without shortcut) |
| **P3: `cyl_strip`** (Claude, 30s) | 2/5 | `ctrl_claude`: 4/4 cal, **5/5** (18.34s) | `tri_claude`: 4/4 cal, **5/5** (21.20s) | Tie on solved; single-family Claude faster |
| **P3: `density_miss`** (Claude, 30s) | 5/5 | `ctrl_claude`: 4/4 cal, **5/5** (0.12s) | `tri_claude`: 4/4 cal, **5/5** (0.11s) | Saturated easy suite |
| **P3: `hex_pack`** (Codex, 30s) | 5/5 | `ctrl_codex`: 4/4 cal, **5/5** (0.74s) | `tri_codex`: 4/4 cal, **5/5** (0.74s) | Saturated easy suite |
| **Aggregate (raw strict evaluator)** | — | 6/7 cal pass, **30/38** (78.9%) | **7/7** cal pass, **36/38** (94.7%) | Driven by `torus_dn` format rule (+5) and M1 `B_6, k=10` (+1) |
| **Aggregate (format-normalized)** | — | **7/7** cal pass, **35/38** (92.1%) | **7/7** cal pass, **36/38** (94.7%) | **+1** net difference (single instance `B_6, k=10`, 80.36s vs 90s cap) |

### Practical Engineering Output (Out-of-Distribution Generalization)
Even though the exploratory benchmark does **not** yet support a strong statistical claim that 3-family synthesis beats 1-family synthesis across domains, the winning Milestone 1 encoder (`triharness_synth_codex.py`) delivered concrete engineering value on the math theorems:
- On origin-pinned $B_7^{\mathcal{T}}(0), k=11, c(0,0)=6$, `encode_triharness_pinned` solved in **30.16 s** (+ **8.19 s** `cake_lpr` check, 209.8 MB / 200.1 MiB binary LRAT), whereas the direct $D_6$-broken encoder hit its **150 s** timeout cap.
- That encoder powered the full 164-leaf `cake_lpr` cube-and-conquer certification of $\chi_{S_2}(\mathcal{T}) \ge 13$.

### Reproducing the Six-Arm Milestone 1 Rerun & Frozen Snapshot Note
- **Frozen snapshot note:** `benchmark/encoders/triharness_synth_codex.py` and `benchmark/phase3_v2/encoders/m1/triharness_synth_codex.py` are preserved verbatim as frozen benchmark snapshots; `src/triharness_synth_codex.py` carries only a 2-line updated module docstring synced to the $\Phi(c)$ potential proof and emits identical CNF clauses.
- **Building `lrat-check` and rerunning Milestone 1:** Compile the bundled C++17 LRAT checker and invoke `benchmark/eval_encoder.py` (configurable via `EVAL_SCRATCH_DIR`, `CADICAL_BIN`, `LRAT_CHECK_BIN`, and `EVAL_OUT_JSON`):

```bash
g++ -O3 -std=c++17 src/lrat_check.cpp -o lrat-check
LRAT_CHECK_BIN=$PWD/lrat-check EVAL_OUT_JSON=/tmp/m1_rerun.json \
  python3 benchmark/eval_encoder.py \
    benchmark/phase3_v2/encoders/m1/ctrl_codex_synth.py \
    benchmark/phase3_v2/encoders/m1/ctrl_claude_synth.py \
    benchmark/phase3_v2/encoders/m1/ctrl_neon_synth.py \
    benchmark/phase3_v2/encoders/m1/triharness_synth_codex.py \
    benchmark/phase3_v2/encoders/m1/triharness_synth_claude.py \
    benchmark/phase3_v2/encoders/m1/triharness_synth_neon.py
```

## Requirements for a Future Rigorous Study (Separate `cs.AI` Work)
Before making any general benchmark claim on multi-family synthesis, a follow-up study must:
1. Accept valid DIMACS empty clauses and score pre-solving/trivial-UNSAT emissions separately from full SAT encodings.
2. Provide independent ground-truth labels for all held-out instances and calibrate difficulty so suites do not saturate at 5/5.
3. Add a matched **4-turn single-model iterative refinement** control arm alongside 3-blind-proposal controls, run $\ge 3$ seeds across 6–8 unseen families, pin exact model IDs and prompts, and deposit an external timestamped preregistration hash prior to the first model call.
