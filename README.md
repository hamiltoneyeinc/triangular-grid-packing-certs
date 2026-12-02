# Improved Machine-Checked Bounds for $(2,3)$-Packing and $2$-Quasi-Packing Colorings of the Infinite Triangular Grid

[![Preprint PDF](https://img.shields.io/badge/Preprint-paper%2Fmain.pdf-b31b1b.svg)](paper/main.pdf)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24570795.svg)](https://doi.org/10.5281/zenodo.24570795)
[![Code License: MIT](https://img.shields.io/badge/Code_License-MIT-blue.svg)](LICENSE)
[![Paper & Proofs: CC BY 4.0](https://img.shields.io/badge/Paper_%26_Proofs-CC_BY_4.0-lightgrey.svg)](LICENSE-CC-BY-4.0.txt)

**Author:** Christopher Hamilton (`christopherhamiltonresearch@gmail.com`)  
**Preprint:** [`paper/main.pdf`](paper/main.pdf) (8 pages; LaTeX source in [`paper/main.tex`](paper/main.tex))  
**Proof Archive (8.41 GB / 7.83 GiB, 212 `cake_lpr` proofs):** [doi:10.5281/zenodo.24570795](https://doi.org/10.5281/zenodo.24570795)  
**Trusted-Base & Literature Audit:** [`AUDIT.md`](AUDIT.md)

This repository contains the preprint, standalone CNF generators, formally verified proof certificates (`cake_lpr`), explicit periodic coloring witnesses, exact finite-ball sequence proofs, C++17 torus local-search solvers, independent C++17 LRAT checker, and third-party verification suite for packing colorings of the infinite triangular grid $`\mathcal{T}`$.

---

## Abstract

> We establish three improved, machine-checked bounds and formal proof certificates for packing colorings of the infinite triangular grid $`\mathcal{T}`$. First, we tighten both sides of $`14 \le \chi^{2,3}_\rho(\mathcal{T}) \le 24`$ (Korže, Markuš, and Vesel, 2019) to $`15 \le \chi^{2,3}_\rho(\mathcal{T}) \le 21`$. For $`\chi^{2,3}_\rho(\mathcal{T}) \ge 15`$, five explicit tiles, a symmetry-breaking-free 294-variable, 3,518-clause SAT refutation (`24 KB` binary LRAT checked by `cake_lpr`), and exact rational double-counting give a contradiction on $`B_{5403}^{\mathcal{T}}(0)`$ without periodicity assumptions. For $`\chi^{2,3}_\rho(\mathcal{T}) \le 21`$, an explicit periodic coloring on $`\mathcal{T} / (14\mathbb{Z} \times 28\mathbb{Z})`$ ($`N = 392`$, $`\lambda_1 = 14 > s_{21} = 8`$) passes two independent lift checkers across 22,236 offsets. Second, for 2-quasi-packing colorings ($`S_2 = (1, 1, 2, 3, 4, \dots)`$, where Grochowski and Junosza-Szaniawski proved $`11 \le \chi_{S_2}(\mathcal{T}) \le 33`$ and Han, Zheng, and Zhang reported uncertified SAT bounds $`14 \le \chi_{S_2}(\mathcal{T}) \le 25`$), we lower the upper bound by seven colors to $`\chi_{S_2}(\mathcal{T}) \le 18`$ via an explicit periodic coloring on $`\mathcal{T} / (24\mathbb{Z} \times 48\mathbb{Z})`$ ($`N = 1{,}152`$, $`\lambda_1 = 24 > s_{18} = 17`$, checked across 53,652 offsets), establishing $`[13, 18]`$ from our verified artifacts and $`[14, 18]`$ with Han, Zheng, and Zhang's reported lower bound. We also provide an independent `cake_lpr`-verified 164-leaf cube-and-conquer proof of $`\chi_{S_2}(\mathcal{T}) \ge 13`$ (plus a `71 KB` cover proof) and prove soundness of the $`\Phi`$-minimizing $`D_6 \times \mathbb{Z}_2`$ encoding. Third, we certify the exact finite-ball sequence $`\chi_{S_2}(B_r^{\mathcal{T}}(0)) = 1, 3, 6, 8, 9, 10, 11, 12`$ for $`r = 0, \dots, 7`$ ($`B_7`$ via a 37-leaf `cake_lpr` proof and `17.4 KB` cover). All generators, formulas, witnesses, proofs, and a verifier accompany this paper.

---

## Summary of Verified Mathematical Results

| Problem | Prior Literature | Verified Result Here | Artifact | Checker |
|---|---:|---:|---|---|
| $`(2,3)`$-packing lower bound $`\chi^{2,3}_\rho(\mathcal{T})`$ | $`\ge 14`$ (Korže, Markuš & Vesel, 2019) | **$`\chi^{2,3}_\rho(\mathcal{T}) \ge 15`$** | [`proofs/shot23_R5_v31.blrat`](proofs/shot23_R5_v31.blrat) (24 KB, in repo) | `cake_lpr` (`s VERIFIED UNSAT`) + exact $`B_{5403}`$ proof |
| $`(2,3)`$-packing upper bound $`\chi^{2,3}_\rho(\mathcal{T})`$ | $`\le 24`$ (Korže, Markuš & Vesel, 2019) | **$`\chi^{2,3}_\rho(\mathcal{T}) \le 21`$** | [`proofs/witnesses/tri_23_packing_k21_H14_0_28.json`](proofs/witnesses/tri_23_packing_k21_H14_0_28.json) (in repo) | Two independent verifiers: algebraic HNF + 6-neighbor BFS ($`14 \times 28`$, $`N=392`$, 22,236 offsets) |
| $`2`$-quasi-packing upper bound $`\chi_{S_2}(\mathcal{T})`$ | $`\le 33`$ (Grochowski & Junosza-Szaniawski, 2025); $`\le 25`$ uncertified (Han, Zheng & Zhang, 2025) | **$`\chi_{S_2}(\mathcal{T}) \le 18`$** *(-7 colors)* | [`proofs/witnesses/tri_s2_packing_k18_H24_0_48.json`](proofs/witnesses/tri_s2_packing_k18_H24_0_48.json) (in repo) | Two independent verifiers: algebraic HNF + 6-neighbor BFS ($`24 \times 48`$, $`N=1{,}152`$, 53,652 offsets) |
| $`2`$-quasi-packing lower bound $`\chi_{S_2}(\mathcal{T})`$ | $`\ge 11`$ (Grochowski & Junosza-Szaniawski, 2025); uncertified $`\ge 14`$ (Han, Zheng & Zhang, 2025) | **$`\chi_{S_2}(\mathcal{T}) \ge 13`$** *(independent `cake_lpr` certificate)* | `b9_k12_leaves_b{1,2}.tar` (5.201 GB / 4.84 GiB on [Zenodo](https://doi.org/10.5281/zenodo.24570795)) + [`proofs/b9_k12_pin7/cover_tautology.blrat`](proofs/b9_k12_pin7/cover_tautology.blrat) (71 KB, in repo) | `cake_lpr` (164/164 leaves + cover tautology `s VERIFIED UNSAT`) |
| Exact finite-ball sequence $`\chi_{S_2}(B_r^{\mathcal{T}}(0))`$ | — | **`1, 3, 6, 8, 9, 10, 11, 12`** ($`r = 0..7`$) | [`proofs/finite_balls_s2/`](proofs/finite_balls_s2/) (all 8 witnesses + CNFs + `B7` 37-leaf cover + `b7_k11_exact_leaves.tar` on [Zenodo](https://doi.org/10.5281/zenodo.24570795)) | Two independent coloring checkers (algebraic + induced BFS) + `cake_lpr` |

Combined, these results tighten $`(2,3)`$-packing coloring of $`\mathcal{T}`$ on both sides from $`[14, 24]`$ (width 10) to **$`[15, 21]`$** (width 6). For $`2`$-quasi-packing coloring of $`\mathcal{T}`$, the new artifacts establish **$`[13, 18]`$** (lower bound chained to `cake_lpr`, upper bound checked directly from the explicit periodic coloring), and combining the new upper bound with Han, Zheng, and Zhang's reported lower bound narrows the open interval to **$`[14, 18]`$** (width 4; vs. published $`[11, 33]`$).

---

## Independent Verification (Quick & Full Strict Modes)

Requires Python 3.10+ (standard library only) and `cake_lpr` (the HOL4/CakeML-verified LRAT checker by Tan, Heule & Myreen; upstream source and build instructions at [github.com/tanyongkiam/cake_lpr](https://github.com/tanyongkiam/cake_lpr)).

### 1. In-Repo Integrity & Partial Quick Audit (Zero Downloads Required)

```bash
sha256sum -c --strict proofs/MANIFEST.sha256
python3 verify_all.py --cake-lpr /path/to/cake_lpr
```

*(Without `--cake-lpr`, `python3 verify_all.py` still regenerates all CNFs clause-for-clause, verifies exact finite arithmetic on $`B_{5403}`$, runs both independent lift checkers on the $`k=21`$ and $`k=18`$ periodic witnesses, checks all 8 finite-ball witnesses, verifies both C&C cube covers 1-to-1, and validates the benchmark JSONs. For a zero-dependency ASCII LRAT check of Theorem 1 without installing `cake_lpr`, compile and run the bundled C++17 checker: `g++ -O3 -std=c++17 src/lrat_check.cpp -o lrat-check && ./lrat-check proofs/shot23_R5.cnf proofs/shot23_R5_v31.lrat`.)*

With `--cake-lpr`, quick mode replays all 6 in-repo `cake_lpr` proofs (`shot23_R5_v31.blrat`, `shot23_R5_v31.lrat`, `B9` cover `71 KB`, `B7` cover `17.4 KB`, `B1`, and `B2`) plus a negative tamper test confirming `cake_lpr` rejects a truncated proof.

### 2. Full Strict Replay of Monolithic Zenodo Proofs (11 `cake_lpr` Proofs)

Download the large binary LRAT archives from [Zenodo (doi:10.5281/zenodo.24570795)](https://doi.org/10.5281/zenodo.24570795) and verify their SHA-256 checksums against `SHA256SUMS`, then run:

```bash
python3 verify_all.py --cake-lpr /path/to/cake_lpr --full --monolithic-dir /path/to/zenodo_tars_dir
```

This streams directly from `monolithic_blrat_proofs.tar` (or an unpacked directory), failing closed if any file or SHA-256 hash is missing, and replays `cert_B7_k11_pin6_tri.blrat` + `B3..B6` alongside all 6 in-repo proofs.

### 3. Complete End-to-End Replay of All 212 `cake_lpr` Proofs

Replays all monolithic proofs (`B7` pinned + `B1..B6`), both cover tautologies, both `shot23` proofs, all 164 `B9 k=12` leaves, and all 37 `B7 k=11` leaves (verifying CNF, compressed `.blrat.gz`, and decompressed `.blrat` SHA-256 hashes for every leaf):

```bash
python3 verify_all.py \
  --cake-lpr /path/to/cake_lpr \
  --full \
  --monolithic-dir /path/to/zenodo_tars_dir \
  --replay-leaves /path/to/zenodo_tars_dir \
  --jobs 4
```

### Zenodo Archive Contents ([doi:10.5281/zenodo.24570795](https://doi.org/10.5281/zenodo.24570795))

| File | Size | SHA-256 | Contents |
|---|---:|---|---|
| `triangular-grid-packing-certs-v1.0.0.zip` | 1.55 MB | `e29c5972...a7c429` | Tagged `v1.0.0` repository snapshot |
| `monolithic_blrat_proofs.tar` | 578.5 MB | `62db85eb...21830a` | `cert_B7_k11_pin6_tri.blrat` + `B3..B6` binary LRATs |
| `b9_k12_leaves_b1.tar` | 3.833 GB | `d4dce457...a284a0` | `B9 k=12` C&C leaf binary LRATs (batch 1, `b1/leaf_*.blrat.gz`) |
| `b9_k12_leaves_b2.tar` | 1.368 GB | `07621ab3...8a43ae` | `B9 k=12` C&C leaf binary LRATs (batch 2, `b2/leaf_*.blrat.gz`) |
| `b7_k11_exact_leaves.tar` | 2.630 GB | `12deff27...11f299` | 37 `B7 k=11` C&C leaf binary LRATs |
| `SHA256SUMS` | 465 B | — | Full SHA-256 checksum manifest for all 5 archives above |

*(Total Zenodo deposit: 8.412 GB / 7.834 GiB across 6 files; full 64-character SHA-256 checksums for all monolithic and leaf proofs are recorded in [`proofs/ZENODO_MONOLITHIC.sha256`](proofs/ZENODO_MONOLITHIC.sha256), [`proofs/b9_k12_pin7/b9_k12_164leaf_manifest.json`](proofs/b9_k12_pin7/b9_k12_164leaf_manifest.json), and [`proofs/finite_balls_s2/B7_k11_exact/manifest_B7_k11_exact.json`](proofs/finite_balls_s2/B7_k11_exact/manifest_B7_k11_exact.json).)*

### Building the Preprint PDF & C++17 Tools

```bash
# Rebuild paper/main.pdf from LaTeX source (requires pdflatex + bibtex)
make -C paper

# Compile bundled C++17 LRAT checker and torus local-search solvers
g++ -O3 -std=c++17 src/lrat_check.cpp -o lrat-check
g++ -O3 -std=c++17 src/torus_ls2_plus.cpp -o torus_ls2_plus
g++ -O3 -std=c++17 src/torus_ls2_coset.cpp -o torus_ls2_coset
g++ -O3 -std=c++17 src/torus_ls3.cpp -o torus_ls3
```

---

## Five Formally Checked Mathematical Results

### 1. New Lower Bound: $`\chi^{2,3}_\rho(\mathcal{T}) \ge 15`$
Five explicit diameter-bounded tiles $`A_2, \dots, A_6`$ on $`\mathcal{T}`$ (sizes 7, 12, 19, 27, 37) give a naive 14-color coverage sum of $`177{,}445/177{,}156 \approx 1.001631`$. A direct, symmetry-breaking-free 294-variable, 3,518-clause SAT formula ([`proofs/shot23_R5.cnf`](proofs/shot23_R5.cnf)) proved UNSAT by CaDiCaL 3.1.0 ([`proofs/shot23_R5_v31.blrat`](proofs/shot23_R5_v31.blrat), 24,073 bytes, `cake_lpr` verified) forces at least one miss per 91-center ball $`B_5^{\mathcal{T}}(0)`$ for every disjoint $`(2,3)`$ color pair, giving an explicit finite contradiction on $`B_{5403}^{\mathcal{T}}(0)`$ (margin $`13{,}887{,}547/1{,}151{,}514 > 12.06`$) with zero periodicity or limit assumptions.

### 2. New Upper Bound: $`\chi^{2,3}_\rho(\mathcal{T}) \le 21`$
On the periodic triangular torus $`\mathcal{T} / (14\mathbb{Z} \times 28\mathbb{Z})`$ ($`N = 392`$ vertices, shortest lattice vector $`\lambda_1 = 14 > s_{21} = 8`$), tabu local search ([`src/torus_ls2_plus.cpp`](src/torus_ls2_plus.cpp)) found an explicit 21-coloring ([`proofs/witnesses/tri_23_packing_k21_H14_0_28.json`](proofs/witnesses/tri_23_packing_k21_H14_0_28.json)). Two independent infinite-lift verifiers confirm 392/392 vertices colored and 0 conflicts across all 22,236 forbidden-radius directed offsets.

### 3. New Upper Bound: $`\chi_{S_2}(\mathcal{T}) \le 18`$
On the periodic triangular torus $`\mathcal{T} / (24\mathbb{Z} \times 48\mathbb{Z})`$ ($`N = 1{,}152`$ vertices, $`\lambda_1 = 24 > s_{18} = 17`$), pre-assigning the two independent-set cosets $`(x - y) \equiv 1, 2 \pmod 3`$ to colors 1 and 2 (384 vertices each) and running coset-reduced tabu search ([`src/torus_ls2_coset.cpp`](src/torus_ls2_coset.cpp)) found an explicit 18-coloring ([`proofs/witnesses/tri_s2_packing_k18_H24_0_48.json`](proofs/witnesses/tri_s2_packing_k18_H24_0_48.json)), improving Han–Zheng–Zhang's 25 by seven colors and Grochowski–Junosza-Szaniawski's 33 by fifteen colors. Both independent lift verifiers (algebraic HNF and 6-neighbor BFS) confirm 1,152/1,152 vertices colored and 0 conflicts across all 53,652 forbidden-radius directed offsets.

### 4. Independent `cake_lpr` Proof of $`\chi_{S_2}(\mathcal{T}) \ge 13`$
For 2-quasi-packing colorings with $`S_2 = (1, 1, 2, 3, 4, \dots)`$, we certify origin-pinned $`B_9^{\mathcal{T}}(0), k=12, c(0,0)=7`$ (9,692 vars, 55,647 clauses) via a 164-leaf cube-and-conquer split ([`proofs/b9_k12_pin7/`](proofs/b9_k12_pin7/)). All 164 leaf subproblems passed CaDiCaL 3.1.0 + `cake_lpr` (sum of per-leaf wall times: 3,076.9 s solve, 389.94 s check; 13.434 GB raw / 5.201 GB gzipped in two collision-free Zenodo tar archives), and the cover tautology $`F \land \bigwedge_{j=1}^{164} (\neg L_j)`$ is verified UNSAT by `cake_lpr` ([`cover_tautology.blrat`](proofs/b9_k12_pin7/cover_tautology.blrat), 71,060 bytes, in repo). See [`AUDIT.md`](AUDIT.md) and [`paper/main.pdf`](paper/main.pdf) for the complete soundness proofs of Proposition 1 (pinned, $`k \ge 6`$) and Corollary 1 (unpinned finite balls).

### 5. Exact Finite-Ball Sequence $`\chi_{S_2}(B_r^{\mathcal{T}}(0))`$ ($`r = 0..7`$)

| Radius $`r`$ | Vertices $`\lvert B_r^{\mathcal{T}}(0) \rvert`$ | Exact $`\chi_{S_2}(B_r^{\mathcal{T}}(0))`$ | SAT Witness | UNSAT `cake_lpr` Certificate ($`k-1`$) |
|---:|---:|---:|---|---|
| 0 | 1 | **1** | `B0_k1_witness.json` | Trivial |
| 1 | 7 | **3** | `B1_k3_witness.json` | `B1_k2_pure_direct.blrat` (73 B, in repo) |
| 2 | 19 | **6** | `B2_k6_witness.json` | `B2_k5_pure_direct.blrat` (10.3 KB, in repo) |
| 3 | 37 | **8** | `B3_k8_witness.json` | `B3_k7_pure_direct.blrat` (3.42 MB, Zenodo) |
| 4 | 61 | **9** | `B4_k9_witness.json` | `B4_k8_pure_direct.blrat` (63.4 MB, Zenodo) |
| 5 | 91 | **10** | `B5_k10_witness.json` | `B5_k9_triharness.blrat` (24.1 MB, Zenodo) |
| 6 | 127 | **11** | `B6_k11_witness.json` | `B6_k10_triharness.blrat` (277.8 MB, Zenodo) |
| 7 | 169 | **12** | `B7_k12_witness.json` | `B7_k11_exact` 37-leaf C&C (`17.4 KB` cover in repo; `2.630 GB` gz leaves on Zenodo) |

---

## Exploratory AI SAT-Encoder Synthesis Notes

The optimized encoder [`src/triharness_synth_codex.py`](src/triharness_synth_codex.py) was synthesized during an exploratory multi-model SAT-encoding study. Because that study is exploratory (locally frozen protocol, two saturated suites, and a format-gate sensitivity on `torus_dn` where accepting valid DIMACS empty clauses narrows the aggregate from 36/38 vs 30/38 to **36/38 vs 35/38**), it is documented separately in [`benchmark/BENCHMARK_REPORT.md`](benchmark/BENCHMARK_REPORT.md) and excluded from the pure-mathematics claims in [`paper/main.pdf`](paper/main.pdf).

---

## Repository Layout

- [`lean/`](lean/): Standalone pure Lean 4 (`v4.33.1`, `Init` + `Std` only — zero Mathlib, zero `sorry`, zero `native_decide`, standard axioms only; **30 audited theorems** in [`lean/AXIOM_AUDIT.txt`](lean/AXIOM_AUDIT.txt)) certifying `chi_23_tri_ge_15` (via kernel-checked RUP replay of `shot23_R5_v31.lrat` and finite coordinate-box counting), `chi_23_tri_le_21`, `chi_S2_tri_le_18`, and all eight finite-ball `S_2` witnesses (`1, 3, 6, 8, 9, 10, 11, 12` for radii `0..7`). Build with `cd lean && lake build && lake env lean AxiomAudit.lean`.
- [`paper/`](paper/): Compiled preprint ([`main.pdf`](paper/main.pdf)), LaTeX source ([`main.tex`](paper/main.tex), [`references.bib`](paper/references.bib)), and reproducible build [`Makefile`](paper/Makefile).
- [`verify_all.py`](verify_all.py): Fail-closed independent auditor supporting quick in-repo checks, strict `--full`, and `--replay-leaves` for all 164 `B9` + 37 `B7` leaves.
- [`AUDIT.md`](AUDIT.md): Line-by-line trusted-base audit, tamper tests, and primary-source citation audit (OpenAlex, Semantic Scholar, Crossref).
- [`src/`](src/): Standalone generators, encoders, cube-and-conquer driver, finite-ball certifier, torus verifier, C++17 tabu torus solvers (`torus_ls2_coset.cpp`, `torus_ls2_plus.cpp`, `torus_ls3.cpp`), and C++17 LRAT checker (`lrat_check.cpp`).
- [`proofs/`](proofs/): All in-repo CNFs, 24 KB binary + 56 KB ASCII `shot23_R5` proofs, explicit `k=21` and `k=18` periodic witnesses, `B9` 71 KB + `B7` 17.4 KB cover tautology proofs and collision-free leaf manifests, all 8 finite-ball witnesses, [`MANIFEST.sha256`](proofs/MANIFEST.sha256) (all 32 in-repo proof/witness files), and [`ZENODO_MONOLITHIC.sha256`](proofs/ZENODO_MONOLITHIC.sha256).
- [`benchmark/`](benchmark/): Separate exploratory AI SAT-encoding synthesis report ([`BENCHMARK_REPORT.md`](benchmark/BENCHMARK_REPORT.md)), specs, frozen encoders, and raw evaluation JSONs/logs.

---

## Citation

If you use these proof certificates, periodic coloring witnesses, or verification scripts, please cite the dataset/software archive (also provided in machine-readable [`CITATION.cff`](CITATION.cff)):

```bibtex
@misc{Hamilton2026,
  author       = {Hamilton, Christopher},
  title        = {Improved Machine-Checked Bounds for $(2,3)$-Packing and $2$-Quasi-Packing Colorings of the Infinite Triangular Grid},
  year         = {2026},
  month        = nov,
  version      = {1.1.0},
  publisher    = {Zenodo},
  doi          = {10.5281/zenodo.24570795},
  url          = {https://github.com/hamiltoneyeinc/triangular-grid-packing-certs}
}
```

## License

- **Software & verification code (`src/`, `verify_all.py`, `benchmark/`):** MIT License ([`LICENSE`](LICENSE)).
- **Preprint text (`paper/`) & proof artifacts (`proofs/`, Zenodo archive):** Creative Commons Attribution 4.0 International ([`LICENSE-CC-BY-4.0.txt`](LICENSE-CC-BY-4.0.txt)).
