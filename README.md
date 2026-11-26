# Improved Machine-Checked Bounds for $(2,3)$-Packing and $2$-Quasi-Packing Colorings of the Infinite Triangular Grid

This repository contains the standalone generators, formulas, formally verified proof certificates (`cake_lpr`), explicit periodic coloring witnesses, exact finite-ball sequence proofs, C++17 torus local-search solvers, and third-party verification suite accompanying our preprint on packing colorings of the infinite triangular grid $\mathcal{T}$.

## Summary of Verified Mathematical Results

| Problem | Prior Literature | Verified Result Here | Artifact | Checker |
|---|---:|---:|---|---|
| $(2,3)$-packing lower bound $\chi^{2,3}_\rho(\mathcal{T})$ | $\ge 14$ (Korže, Markuš & Vesel, 2019) | **$\chi^{2,3}_\rho(\mathcal{T}) \ge 15$** | `proofs/shot23_R5_v31.blrat` (24 KB, in repo) | `cake_lpr` (`s VERIFIED UNSAT`) + exact $B_{5403}$ proof |
| $(2,3)$-packing upper bound $\chi^{2,3}_\rho(\mathcal{T})$ | $\le 24$ (Korže, Markuš & Vesel, 2019) | **$\chi^{2,3}_\rho(\mathcal{T}) \le 21$** | `proofs/witnesses/tri_23_packing_k21_H14_0_28.json` (in repo) | Two independent verifiers: algebraic HNF + 6-neighbor BFS ($14 \times 28$, $N=392$, 22,236 offsets) |
| $2$-quasi-packing upper bound $\chi_{S_2}(\mathcal{T})$ | $\le 33$ (Grochowski & Junosza-Szaniawski, 2025); $\le 25$ uncertified (Han, Zheng & Zhang, 2025) | **$\chi_{S_2}(\mathcal{T}) \le 18$** *(-7 colors)* | `proofs/witnesses/tri_s2_packing_k18_H24_0_48.json` (in repo) | Two independent verifiers: algebraic HNF + 6-neighbor BFS ($24 \times 48$, $N=1{,}152$, 53,652 offsets) |
| $2$-quasi-packing lower bound $\chi_{S_2}(\mathcal{T})$ | $\ge 11$ (Grochowski & Junosza-Szaniawski, 2025); uncertified $\ge 14$ (Han, Zheng & Zhang, 2025) | **$\chi_{S_2}(\mathcal{T}) \ge 13$** *(independent `cake_lpr` certificate)* | `b9_k12_leaves_b{1,2}.tar` (5.201 GB / 4.84 GiB on Zenodo) + `proofs/b9_k12_pin7/cover_tautology.blrat` (71 KB, in repo) | `cake_lpr` (164/164 leaves + cover tautology `s VERIFIED UNSAT`) |
| Exact finite-ball sequence $\chi_{S_2}(B_r^{\mathcal{T}}(0))$ | — | **`1, 3, 6, 8, 9, 10, 11, 12`** ($r = 0..7$) | `proofs/finite_balls_s2/` (all 8 witnesses + CNFs + `B7` 37-leaf cover + `b7_k11_exact_leaves.tar` on Zenodo) | Two independent coloring checkers (algebraic + induced BFS) + `cake_lpr` |

Combined, these results tighten $(2,3)$-packing coloring of $\mathcal{T}$ on both sides from $[14, 24]$ (width 10) to **$[15, 21]$** (width 6). For $2$-quasi-packing coloring of $\mathcal{T}$, the new artifacts establish **$[13, 18]$** (lower bound chained to `cake_lpr`, upper bound checked directly from the explicit periodic coloring), and combining the new upper bound with Han, Zheng, and Zhang's reported lower bound narrows the open interval to **$[14, 18]$** (width 4; vs. published $[11, 33]$).

## Independent Verification (Quick & Full Strict Modes)

Requires Python 3.10+ (standard library only) and `cake_lpr` (the HOL4/CakeML-verified LRAT checker by Tan, Heule & Myreen; upstream source and build instructions at [github.com/tanyongkiam/cake_lpr](https://github.com/tanyongkiam/cake_lpr)).

1. **Partial quick audit (all in-repo artifacts — zero downloads required):**

```bash
python3 verify_all.py --cake-lpr /path/to/cake_lpr
```

This regenerates `shot23_R5.cnf`, `cert_B6`, `cert_B7`, `base_B9`, and all 7 finite-ball lower-bound CNFs (`B1..B7`) clause-for-clause, checks exact finite double-counting at $M=5397$ (`|Q|=87,399,019`, `|U|=87,496,201`, `|W|=87,334,261`), replays `cake_lpr` on the 24 KB binary and 56 KB ASCII `shot23_R5` proofs plus a negative tamper test, verifies both best-known periodic colorings via algebraic HNF and 6-neighbor BFS checkers (`k=21` across 22,236 offsets and `k=18` across 53,652 offsets), confirms 164/164 `B9` and 37/37 `B7` C&C cube covers + replays `cake_lpr` on both in-repo cover tautologies (`71 KB` + `17.4 KB`), verifies all 8 finite-ball colorings (`B0..B7`) + replays required `B1`/`B2` proofs, and validates the exploratory benchmark JSON files.

2. **Full strict replay of monolithic Zenodo proofs (`cert_B7_k11_pin6_tri.blrat` + `B3..B6` finite balls; reads directly from `monolithic_blrat_proofs.tar` or an unpacked directory, failing closed if any file or hash is missing):**

```bash
python3 verify_all.py --cake-lpr /path/to/cake_lpr --full --monolithic-dir /path/to/zenodo_tars_dir
```

3. **Full strict replay of ALL 212 `cake_lpr` proofs — monolithic proofs (`B7` pinned + `B1..B6`), both covers, `shot23`, plus all 164 `B9 k=12` leaves and all 37 `B7 k=11` leaves (checks CNF, compressed `.blrat.gz`, and decompressed `.blrat` hashes; pass `--jobs N` for multi-core replay):**

```bash
python3 verify_all.py --cake-lpr /path/to/cake_lpr --full --monolithic-dir /path/to/zenodo_tars_dir --replay-leaves /path/to/zenodo_tars_dir --jobs 4
```

## Five Formally Checked Mathematical Results

### 1. New Lower Bound: $\chi^{2,3}_\rho(\mathcal{T}) \ge 15$
Five explicit diameter-bounded tiles $A_2, \dots, A_6$ on $\mathcal{T}$ (sizes $7, 12, 19, 27, 37$) give a naive 14-color coverage sum of $177{,}445/177{,}156 \approx 1.001631$. A direct, symmetry-breaking-free 294-variable, 3,518-clause SAT formula (`proofs/shot23_R5.cnf`) proved UNSAT by CaDiCaL 3.1.0 (`proofs/shot23_R5_v31.blrat`, 24 KB, `cake_lpr` verified) forces at least one miss per 91-center ball $B_5^{\mathcal{T}}(0)$ for every disjoint $(2,3)$ color pair, giving an explicit finite contradiction on $B_{5403}^{\mathcal{T}}(0)$ (margin $13{,}887{,}547/1{,}151{,}514 > 12.06$) with zero periodicity or limit assumptions.

### 2. New Upper Bound: $\chi^{2,3}_\rho(\mathcal{T}) \le 21$
On the periodic triangular torus $\mathcal{T} / (14\mathbb{Z} \times 28\mathbb{Z})$ ($N = 392$ vertices, shortest lattice vector $\lambda_1 = 14 > s_{21} = 8$), tabu local search (`src/torus_ls2_plus.cpp`) found an explicit 21-coloring (`proofs/witnesses/tri_23_packing_k21_H14_0_28.json`). Two independent infinite-lift verifiers confirm 392/392 vertices colored and 0 conflicts across all 22,236 forbidden-radius directed offsets.

### 3. New Upper Bound: $\chi_{S_2}(\mathcal{T}) \le 18$
On the periodic triangular torus $\mathcal{T} / (24\mathbb{Z} \times 48\mathbb{Z})$ ($N = 1{,}152$ vertices, $\lambda_1 = 24 > s_{18} = 17$), pre-assigning the two independent-set cosets $(x - y) \equiv 1, 2 \pmod 3$ to colors $1$ and $2$ ($384$ vertices each) and running coset-reduced tabu search (`src/torus_ls2_coset.cpp`) found an explicit 18-coloring (`proofs/witnesses/tri_s2_packing_k18_H24_0_48.json`), improving Han–Zheng–Zhang's 25 by seven colors and Grochowski–Junosza-Szaniawski's 33 by fifteen colors. Both independent lift verifiers (algebraic HNF and 6-neighbor BFS) confirm 1,152/1,152 vertices colored and 0 conflicts across all 53,652 forbidden-radius directed offsets.

### 4. Independent `cake_lpr` Proof of $\chi_{S_2}(\mathcal{T}) \ge 13$
For $2$-quasi-packing colorings ($S_2 = (1,1,2,3,4,\dots)$), we certify origin-pinned $B_9^{\mathcal{T}}(0), k=12, c(0,0)=7$ (9,692 vars, 55,647 clauses) via a 164-leaf cube-and-conquer split (`proofs/b9_k12_pin7/`). All 164 leaf subproblems passed CaDiCaL 3.1.0 + `cake_lpr` (sum of per-leaf wall times: 3,076.9 s solve, 389.94 s check; 13.434 GB raw / 5.201 GB gzipped in two collision-free Zenodo tar archives), and the cover tautology $F \land \bigwedge_{j=1}^{164} (\neg L_j)$ is verified UNSAT by `cake_lpr` (`cover_tautology.blrat`, 71 KB, in repo). See `AUDIT.md` and `paper/main.tex` for the complete soundness proofs of Proposition 1 (pinned, $k \ge 6$) and Corollary 1 (unpinned finite balls).

### 5. Exact Finite-Ball Sequence $\chi_{S_2}(B_r^{\mathcal{T}}(0))$ ($r = 0..7$)

| Radius $r$ | Vertices $|B_r^{\mathcal{T}}(0)|$ | Exact $\chi_{S_2}(B_r^{\mathcal{T}}(0))$ | SAT Witness | UNSAT `cake_lpr` Certificate ($k-1$) |
|---:|---:|---:|---|---|
| 0 | 1 | **1** | `B0_k1_witness.json` | Trivial |
| 1 | 7 | **3** | `B1_k3_witness.json` | `B1_k2_pure_direct.blrat` (73 B, in repo) |
| 2 | 19 | **6** | `B2_k6_witness.json` | `B2_k5_pure_direct.blrat` (10 KB, in repo) |
| 3 | 37 | **8** | `B3_k8_witness.json` | `B3_k7_pure_direct.blrat` (3.4 MB, Zenodo) |
| 4 | 61 | **9** | `B4_k9_witness.json` | `B4_k8_pure_direct.blrat` (63.4 MB, Zenodo) |
| 5 | 91 | **10** | `B5_k10_witness.json` | `B5_k9_triharness.blrat` (24.1 MB, Zenodo) |
| 6 | 127 | **11** | `B6_k11_witness.json` | `B6_k10_triharness.blrat` (277.8 MB, Zenodo) |
| 7 | 169 | **12** | `B7_k12_witness.json` | `B7_k11_exact` 37-leaf C&C (`17.4 KB` cover in repo; `2.630 GB` gz leaves on Zenodo) |

## Exploratory AI SAT-Encoder Synthesis Notes

The optimized encoder `src/triharness_synth_codex.py` was synthesized during an exploratory multi-model SAT-encoding study. Because that study is exploratory (locally frozen protocol, two saturated suites, and a format-gate sensitivity on `torus_dn` where accepting valid DIMACS empty clauses narrows the aggregate from 36/38 vs 30/38 to **36/38 vs 35/38**), it is documented separately in [`benchmark/BENCHMARK_REPORT.md`](benchmark/BENCHMARK_REPORT.md) and excluded from the pure-mathematics claims in `paper/main.tex`.

## Repository Layout

- `verify_all.py`: Fail-closed independent auditor supporting quick in-repo checks, strict `--full`, and `--replay-leaves` for all 164 `B9` + 37 `B7` leaves.
- `AUDIT.md`: Line-by-line trusted-base audit, tamper tests, and primary-source citation audit (OpenAlex, Semantic Scholar, Crossref).
- `paper/main.tex`, `paper/references.bib`: Pure-mathematics + formal-verification LaTeX manuscript.
- `benchmark/BENCHMARK_REPORT.md`: Separate exploratory AI SAT-encoding synthesis report, specs, encoders, and raw results.
- `src/`: Standalone generators, encoders, cube-and-conquer driver, finite-ball certifier, torus verifier, C++17 tabu torus solvers (`torus_ls2_coset.cpp`, `torus_ls2_plus.cpp`, `torus_ls3.cpp`), and C++17 LRAT checker (`lrat_check.cpp`).
- `proofs/`: Lightweight CNFs, 24 KB binary + 56 KB ASCII `shot23_R5` proofs, explicit `k=21` and `k=18` periodic witnesses, `B9` 71 KB + `B7` 17.4 KB cover tautology proofs and collision-free leaf manifests, all 8 finite-ball witnesses, `MANIFEST.sha256`, and `ZENODO_MONOLITHIC.sha256`.

## Citation & License

See `CITATION.cff`. Code is released under the MIT License (`LICENSE`); preprint text and proof artifacts are released under CC-BY-4.0.
