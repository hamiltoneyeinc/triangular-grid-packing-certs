# Improved Machine-Checked Bounds for $(2,3)$-Packing and $2$-Quasi-Packing Colorings of the Infinite Triangular Grid

**Author:** Christopher Hamilton (Independent Researcher, ORCID [0009-0007-5367-8615](https://orcid.org/0009-0007-5367-8615))  
**Contact:** `christopherhamiltonresearch@gmail.com`  
**Zenodo DOI (`v1.2.0`):** [`10.5281/zenodo.25334749`](https://doi.org/10.5281/zenodo.25334749) (Concept DOI: [`10.5281/zenodo.24570795`](https://doi.org/10.5281/zenodo.24570795); previous `v1.1.0`: [`10.5281/zenodo.24755030`](https://doi.org/10.5281/zenodo.24755030); `v1.0.0`: [`10.5281/zenodo.24570796`](https://doi.org/10.5281/zenodo.24570796))  
**Preprint PDF (15 pages, v1.2.0):** [`paper/main.pdf`](paper/main.pdf) (SHA-256 `2568f2c1b0a5d77e019d850e6600d4c84a64de4c5961d0fa4f7a954ed52a90a5`; [LaTeX source](paper/main.tex), [bibliography](paper/references.bib), [figure script](paper/make_figures.py))  
**Trusted-Base & Literature Audit:** [`AUDIT.md`](AUDIT.md)

## Abstract

An S-packing coloring assigns colors to the vertices of a graph so that any two vertices of color i lie at distance greater than s_i. We study two such problems on the infinite triangular grid T, whose classical packing chromatic number is infinite. For (2,3)-packing colorings, we tighten the known range 14 <= chi^{2,3}_rho(T) <= 24 on both sides, to 15 <= chi^{2,3}_rho(T) <= 21. The lower bound combines five tiles, a small formula refuted without symmetry breaking, and exact counting, and it already holds on a finite ball of radius 5403. The upper bound is an explicit periodic coloring. For 2-quasi-packing colorings, with S_2=(1,1,2,3,4,...), an explicit periodic coloring lowers the upper bound to chi_{S_2}(T) <= 18. The best earlier value was 25, reported without certificates. We also certify chi_{S_2}(T) >= 13 through 164 cases, and we determine the exact values 1,3,6,8,9,10,11,12 on the balls of radius 0 to 7. The verified checker cake_lpr accepts all 212 proof files. A Lean 4 package with 30 audited theorems proves both (2,3) bounds and every S_2 upper bound. The S_2 lower bounds beyond radius 4 also depend on a soundness proof for the encoding, written by hand. Han, Zheng and Zhang reported a stronger lower bound of 14, without a certificate.

## Summary of Verified Mathematical Results

| Problem | Prior Literature | Verified Result Here | Artifact | Checker / Lean 4 |
|---|---:|---:|---|---|
| $(2,3)$-packing lower bound $\chi^{2,3}_\rho(\mathcal{T})$ | $\ge 14$ (Korže, Markuš & Vesel, 2019) | **$\chi^{2,3}_\rho(\mathcal{T}) \ge 15$** | [`proofs/shot23_R5_v31.blrat`](proofs/shot23_R5_v31.blrat) (24 KB, in repo) | Lean 4 (`chi_23_tri_ge_15`, infinite grid) + `cake_lpr` + exact $B_{5403}$ proof |
| $(2,3)$-packing upper bound $\chi^{2,3}_\rho(\mathcal{T})$ | $\le 24$ (Korže, Markuš & Vesel, 2019) | **$\chi^{2,3}_\rho(\mathcal{T}) \le 21$** | [`proofs/witnesses/tri_23_packing_k21_H14_0_28.json`](proofs/witnesses/tri_23_packing_k21_H14_0_28.json) (in repo) | Lean 4 (`chi_23_tri_le_21`) + two independent lift checkers ($14 \times 28$, 22,236 offsets) |
| $2$-quasi-packing upper bound $\chi_{S_2}(\mathcal{T})$ | $\le 33$ (Grochowski & Junosza-Szaniawski, 2025); $\le 25$ uncertified (Han, Zheng & Zhang, 2025) | **$\chi_{S_2}(\mathcal{T}) \le 18$** *(-7 colors)* | [`proofs/witnesses/tri_s2_packing_k18_H24_0_48.json`](proofs/witnesses/tri_s2_packing_k18_H24_0_48.json) (in repo) | Lean 4 (`chi_S2_tri_le_18`) + two independent lift checkers ($24 \times 48$, 53,652 offsets) |
| $2$-quasi-packing lower bound $\chi_{S_2}(\mathcal{T})$ | $\ge 11$ (Grochowski & Junosza-Szaniawski, 2025); uncertified $\ge 14$ (Han, Zheng & Zhang, 2025) | **$\chi_{S_2}(\mathcal{T}) \ge 13$** *(independent `cake_lpr` certificate)* | `b9_k12_leaves_b{1,2}.tar` (5.201 GB on [Zenodo](https://doi.org/10.5281/zenodo.24570795)) + [`proofs/b9_k12_pin7/cover_tautology.blrat`](proofs/b9_k12_pin7/cover_tautology.blrat) (71 KB, in repo) | `cake_lpr` (164/164 leaves + cover tautology) + Proposition 1 (not in Lean) |
| Exact finite-ball sequence $\chi_{S_2}(B_r^{\mathcal{T}}(0))$ | — | **`1, 3, 6, 8, 9, 10, 11, 12`** ($r = 0..7$) | [`proofs/finite_balls_s2/`](proofs/finite_balls_s2/) + `b7_k11_exact_leaves.tar` on [Zenodo](https://doi.org/10.5281/zenodo.24570795) | Lean 4 (all 8 upper bounds) + two Python checkers + `cake_lpr` (lower bounds; $r \ge 5$ via Corollary 1) |

## Lean 4 Kernel Package (`lean/`, Zero Mathlib)

The standalone pure Lean 4 (`v4.33.1`, `Init` + `Std` only — zero Mathlib, zero `sorry`, zero `native_decide`, standard axioms `[propext, Classical.choice, Quot.sound]` only; **30 audited theorems** recorded in [`lean/AXIOM_AUDIT.txt`](lean/AXIOM_AUDIT.txt); `15,257` total lines, including `14,009` in generated [`lean/TriangularPackingCerts/Shot23Data.lean`](lean/TriangularPackingCerts/Shot23Data.lean)) proves:
- `chi_23_tri_ge_15` via kernel-checked RUP replay of all 566 addition steps of `shot23_R5_v31.lrat` and coordinate-box counting on $[-100{,}000, 100{,}000]^2$ (infinite grid; Lean does not prove the sharper finite $B_{5403}$ statement);
- `chi_23_tri_le_21`, `chi_S2_tri_le_18`, and all eight finite-ball upper bounds `chi_S2_B0_le_1` through `chi_S2_B7_le_12`.
- None of the $\chi_{S_2}$ lower bounds are formalized in Lean; beyond radius 4 they depend on the written soundness arguments of Proposition 1 / Corollary 1.

## Independent Verification & Manuscript Build (Python `3.10+`)

```bash
# 1. In-repo cryptographic integrity (32 files) and quick audit (without --cake-lpr, skips LRAT replay)
sha256sum -c --strict proofs/MANIFEST.sha256
python3 verify_all.py --cake-lpr /path/to/cake_lpr

# 2. Full strict audit (11 monolithic/in-repo proofs; requires monolithic_blrat_proofs.tar from Zenodo)
python3 verify_all.py --cake-lpr /path/to/cake_lpr --full --monolithic-dir /path/to/zenodo_tars

# 3. Complete end-to-end replay of all 212 cake_lpr proofs (requires all 4 Zenodo .tar archives, 8.41 GB)
python3 verify_all.py --cake-lpr /path/to/cake_lpr --full --monolithic-dir /path/to/zenodo_tars --replay-leaves /path/to/zenodo_tars --jobs 4

# 4. Lean 4 kernel build and axiom audit
(cd lean && lake build && lake env lean AxiomAudit.lean)

# 5. Independent C++17 ASCII LRAT checker for Lemma 3
g++ -O3 -std=c++17 src/lrat_check.cpp -o lrat-check
./lrat-check proofs/shot23_R5.cnf proofs/shot23_R5_v31.lrat

# 6. Pure vector figures (requires matplotlib with Liberation Sans and DejaVu Sans) and deterministic PDF
python3 paper/make_figures.py
(export SOURCE_DATE_EPOCH=1797465600 && make -C paper)
```

### Zenodo Proof Archives (8.41 GB, Unchanged Across v1.0.0–v1.2.0)

Download the four `.tar` proof archives together with the Zenodo release's top-level `SHA256SUMS` file from [Zenodo (`10.5281/zenodo.25334749` / Concept `10.5281/zenodo.24570795`)](https://doi.org/10.5281/zenodo.24570795), and verify the whole downloaded archives before running `--full` or `--replay-leaves`:

```bash
sha256sum -c --ignore-missing SHA256SUMS
```

| File | Size | SHA-256 Prefix | Contents |
|---|---:|---|---|
| `monolithic_blrat_proofs.tar` | 578.5 MB | `62db85eb...21830a` | `cert_B7_k11_pin6_tri.blrat` + `B3..B6` binary LRATs |
| `b9_k12_leaves_b1.tar` | 3.833 GB | `d4dce457...a284a0` | `B9 k=12` C&C leaf binary LRATs (batch 1, `b1/leaf_*.blrat.gz`) |
| `b9_k12_leaves_b2.tar` | 1.368 GB | `07621ab3...8a43ae` | `B9 k=12` C&C leaf binary LRATs (batch 2, `b2/leaf_*.blrat.gz`) |
| `b7_k11_exact_leaves.tar` | 2.630 GB | `12deff27...11f299` | 37 `B7 k=11` C&C leaf binary LRATs |
| `SHA256SUMS` (on Zenodo) | 465 B | — | Full 64-character SHA-256 digests for the whole Zenodo archive files |

Full 64-character SHA-256 checksums for all in-repo, monolithic, and leaf proofs are recorded in [`proofs/MANIFEST.sha256`](proofs/MANIFEST.sha256), [`proofs/ZENODO_MONOLITHIC.sha256`](proofs/ZENODO_MONOLITHIC.sha256), [`proofs/b9_k12_pin7/b9_k12_164leaf_manifest.json`](proofs/b9_k12_pin7/b9_k12_164leaf_manifest.json), and [`proofs/finite_balls_s2/B7_k11_exact/manifest_B7_k11_exact.json`](proofs/finite_balls_s2/B7_k11_exact/manifest_B7_k11_exact.json).

## Exploratory AI SAT-Encoder Synthesis Notes

The optimized encoder [`src/triharness_synth_codex.py`](src/triharness_synth_codex.py) was synthesized during an exploratory multi-model SAT-encoding study documented separately in [`benchmark/BENCHMARK_REPORT.md`](benchmark/BENCHMARK_REPORT.md). No mathematical result in [`paper/main.pdf`](paper/main.pdf) depends on that exploratory benchmark.

## Release History

- **v1.2.0** (2026-12-17, `10.5281/zenodo.25334749`): Upgrades `paper/main.pdf` to Rule 18 house style (15 pages, two pure vector figures via `paper/make_figures.py`), documents all 30 audited Lean 4 theorems in Section 5 / Table 6, and records all forensic corrections in Table 8 while preserving all v1.1.0 proofs, witnesses, Lean sources, scripts, and the four Zenodo proof archives byte-for-byte.
- **v1.1.0** (2026-11-30, `10.5281/zenodo.24755030`): Added standalone pure Lean 4 package (`lean/TriangularPackingCerts`, 30 audited theorems).
- **v1.0.0** (2026-11-27, `10.5281/zenodo.24570796`): Initial release with all 212 `cake_lpr` proofs, witnesses, verifier, and companion preprint.

## Licenses & Contact

- **Software, verification code, and Lean 4 package (`src/`, `lean/`, `benchmark/`, `verify_all.py`, `paper/make_figures.py`):** MIT License ([`LICENSE`](LICENSE)).
- **Preprint text (`paper/`), proof certificates, witnesses, manifests (`proofs/`), and Zenodo archive:** Creative Commons Attribution 4.0 International ([`LICENSE-CC-BY-4.0.txt`](LICENSE-CC-BY-4.0.txt)).
- **Contact:** Christopher Hamilton (`christopherhamiltonresearch@gmail.com`).

## Citation (BibTeX)

```bibtex
@dataset{hamilton2026triangularpacking,
  author    = {Hamilton, Christopher},
  title     = {Improved Machine-Checked Bounds for $(2,3)$-Packing and $2$-Quasi-Packing Colorings of the Infinite Triangular Grid},
  year      = {2026},
  version   = {1.2.0},
  publisher = {Zenodo},
  doi       = {10.5281/zenodo.25334749},
  url       = {https://github.com/hamiltoneyeinc/triangular-grid-packing-certs}
}
```
