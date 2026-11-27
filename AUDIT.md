# Independent Public Audit: Soundness, Proof Verification, and Primary-Source Citation Check

This audit documents every trusted component between the mathematical theorems in [`paper/main.pdf`](paper/main.pdf) ([`paper/main.tex`](paper/main.tex)) and the verified proof files. Every check below can be replayed via `verify_all.py`.

---

## 1. Theorem 1 Audit: $\chi^{2,3}_\rho(\mathcal{T}) \ge 15$

### Trusted Computing Base (Minimal)
The proof of $\chi^{2,3}_\rho(\mathcal{T}) \ge 15$ uses **no symmetry breaking**, **no dominance clauses**, and **no auxiliary Tseitin variables**:
1. Five finite sets $A_2, A_3, A_4, A_5, A_6 \subset \mathbb{Z}^2$ checked for exact diameter ($2..6$) and cardinality ($7, 12, 19, 27, 37$) under $d_{\mathcal{T}}((x_1,y_1),(x_2,y_2)) = \max(|\Delta x|, |\Delta y|, |\Delta x + \Delta y|)$, all contained in $B_3(0)$.
2. A direct 294-variable, 3,518-clause CNF (`proofs/shot23_R5.cnf`) regenerated clause-for-clause by `verify_all.py`.
3. The formally verified HOL4/CakeML checker `cake_lpr` accepting `proofs/shot23_R5_v31.blrat` (24,073 bytes) and `proofs/shot23_R5_v31.lrat` (55,747 bytes).
4. Exact rational finite double-counting at $M = 5397$:
   - $|Q_M| = |B_{5397}(0)| = 87{,}399{,}019$
   - $|U| = |B_{5400}(0)| = 87{,}496{,}201$
   - $|W| = |B_{5395}(0)| = 87{,}334{,}261$
   - $|Q_M| - \left(|U| \cdot \frac{177{,}445}{177{,}156} - |W| \cdot \frac{1}{364}\right) = \frac{13{,}887{,}547}{1{,}151{,}514} \approx 12.06025 > 0$, proving even the isometric finite ball $B_{5403}^{\mathcal{T}}(0)$ admits no $(2,3)$-packing 14-coloring.

---

## 2. Theorems 2 & 3 Audit: $`\chi^{2,3}_\rho(\mathcal{T}) \le 21`$ and $`\chi_{S_2}(\mathcal{T}) \le 18`$

- **Theorem 2 witness ($\chi^{2,3}_\rho(\mathcal{T}) \le 21$):** `proofs/witnesses/tri_23_packing_k21_H14_0_28.json` (392 vertices on $\Lambda = 14\mathbb{Z} \times 28\mathbb{Z}$, shortest nonzero lattice vector $\lambda_1 = 14 > s_{21} = 8$, SHA-256 `1bcea4b61bd30f12...`). Two independent verifiers (algebraic HNF distance in `torus_search.py` and direct 6-neighbor graph BFS in `verify_all.py`) check all 392 fundamental-domain vertices across all 22,236 forbidden-radius directed offsets, confirming 0 conflicts and exact color counts `(56,56,56, 26,24,26, 16,14,16, 14,14,14, 8,8,8, 6,6,6, 6,6,6)` (sum $= 392$).
- **Theorem 3 witness ($\chi_{S_2}(\mathcal{T}) \le 18$):** `proofs/witnesses/tri_s2_packing_k18_H24_0_48.json` (1,152 vertices on $\Lambda = 24\mathbb{Z} \times 48\mathbb{Z}$, shortest nonzero lattice vector $\lambda_1 = 24 > s_{18} = 17$, colors 1 and 2 on cosets $(x - y) \equiv 1, 2 \pmod 3$, SHA-256 `d1a3e7585229e087...`). Two independent verifiers (algebraic HNF and 6-neighbor graph BFS) check all 1,152 fundamental-domain vertices across all 53,652 forbidden-radius directed offsets, confirming 0 conflicts and exact color counts `(384,384, 95,96, 48,30, 24,24, 10,10, 8,8, 6,5, 6,6, 4,4)` (sum $= 1{,}152$).

---

## 3. Theorem 4 Audit: Independent `cake_lpr` Proof of $\chi_{S_2}(\mathcal{T}) \ge 13$

### Encoding Soundness (`Proposition 1` for pinned $k \ge 6$; `Corollary 1` for unpinned $B_5, B_6, B_7$)
1. **Isometric balls (`Lemma 1`):** Monotone $(x, y, x+y)$ shortest paths show $d_{\mathcal{T}[B_r(0)]} = d_{\mathcal{T}}$.
2. **Origin pinning ($c(0,0) = p$, $3 \le p \le k < 2r+1$):** By vertex-transitivity of $\mathcal{T}$ (or recoloring $(0,0)$ if $p$ is absent), any $k$-coloring of $\mathcal{T}$ restricts to a valid $k$-coloring of $B_r^{\mathcal{T}}(0)$ with $c(0,0)=p$.
3. **Spatial-tree conflicts (`_region_conflicts`):** In $\ell_\infty$ coordinates $(x, y, x+y)$, cross-block clauses are emitted only when every cross pair conflicts, with recursive subdivision covering all remaining conflicting pairs.
4. **$\Phi$-minimizing dominance + $D_6 \times \mathbb{Z}_2$ lex-leader symmetry breaking ($k \ge 6$):**
   - Pinned case minimizes $\Phi_p(c) = \sum_{v \ne (0,0)} \max(c(v), 2)$ (origin exempted from ALOD); unpinned case ($B_5, B_6, B_7$) minimizes $\Phi_{\text{all}}(c) = \sum_{v \in B_r} \max(c(v), 2)$ over all vertices.
   - Because $k \ge 6$, all four top ordinary color blocks ($k, k-1, k-2, k-3$) and all central cliques ($k, \dots, 3$) involve strictly colors $\ge 3$, preserving $1 \leftrightarrow 2$ invariance prior to the final `occ_2 >=_lex occ_1` tie-break.
   - Dropping repeated literal pairs $(a, b)$ or $(b, a)$ inside `_lex_prefix` preserves the tied-prefix constraint because $a = b$ already holds on any tied prefix.
   - When all central blocks are empty (unpinned $`B_5, B_6, B_7`$), the earliest-ordinary-block color-$`k`$ guard (the `if not singletons:` block of `_break_symmetry` in `src/triharness_synth_codex.py`) holds by $`D_6`$-maximality of $`V(c)`$.

### Cube-and-Conquer Packaging & Third-Party Replay
1. Base CNF `proofs/b9_k12_pin7/base_B9_k12_pin7.cnf` (9,692 vars, 55,647 clauses, SHA-256 `db3c98e55ec3e05e...`) is regenerated clause-for-clause by `verify_all.py`.
2. All 164 verified leaf proofs are mapped with collision-free archive paths (`b1/leaf_XXXX.blrat.gz` in `b9_k12_leaves_b1.tar`, `b2/leaf_XXXX.blrat.gz` in `b9_k12_leaves_b2.tar`) in `proofs/b9_k12_pin7/b9_k12_164leaf_manifest.json` (total 5.201 GB gzipped / 13.434 GB raw; sum of per-leaf wall times: 3,076.9 s solve, 389.94 s check across the 164 leaves, excluding two timed-out parent cubes from batch 1 subdivided into batch 2).
3. `verify_all.py --cake-lpr ... --replay-leaves <dir>` reconstructs every leaf CNF $F \land L_j$, verifies its exact CNF SHA-256, verifies the compressed `.blrat.gz` member SHA-256 on both tar and extracted paths, decompresses the leaf proof, verifies its decompressed BLRAT SHA-256, and replays `cake_lpr` (upstream source & build instructions: [github.com/tanyongkiam/cake_lpr](https://github.com/tanyongkiam/cake_lpr)).
4. `cover_tautology.cnf` matches all 164 leaf cubes 1-to-1 and passes `cake_lpr` via the in-repo 71 KB `cover_tautology.blrat`.

---

## 4. Theorem 5 Audit: Exact Finite-Ball Sequence $\chi_{S_2}(B_r^{\mathcal{T}}(0))$ ($r = 0..7$)

- Exact sequence **`1, 3, 6, 8, 9, 10, 11, 12`** ($r = 0..7$):
  - All 8 SAT witnesses (`B0..B7`) verified by two independent checkers in `verify_all.py` (pairwise algebraic axial metric and induced-subgraph 6-neighbor BFS).
  - All 7 UNSAT lower-bound CNFs (`B1..B4` pure direct; `B5, B6, B7` unpinned `triharness_synth_codex`, justified by Corollary 1) are regenerated clause-for-clause and hash-checked by `verify_all.py`.
  - `B1, B2` replay in-repo (required fail-closed whenever `--cake-lpr` is supplied); `B3..B6` replay via `verify_all.py --full --monolithic-dir`; `B7` (`37` leaves in `b7_k11_exact_leaves.tar`, 2.630 GB gz / 6.947 GB raw, `1,237.65 s` solve + `179.09 s` check) replays its in-repo `17.4 KB` `cover_tautology.blrat` (32,190 base clauses + 37 negated-cube clauses = 32,227 clauses) in quick mode and all 37 leaves via `--replay-leaves`.

---

## 5. Primary-Source Citation & Priority Audit (Verified 2026-11-26)

- **Korže, Markuš & Vesel (`DOI 10.1016/j.dam.2018.09.018`, *Discrete Appl. Math.* 257, 2019, pp. 353–358):**
  - OpenAlex (3 citations), Semantic Scholar (3 citations), Crossref (2 citations): Brešar et al. (2020) survey (`10.7151/dmgt.2320`), Gözüpek & Peterin (2025) Grundy variant (`10.1016/j.dam.2025.03.024`), Moqa et al. (2025) cylinder packing (`10.1016/j.dam.2025.05.039`).
  - Gastineau–Kheddouci–Togni (2015, `10.26493/1855-3974.436.178`, `arXiv:1505.07781`): 13 post-2018 citations in OpenAlex — zero improvements to $(2,3)$-packing of $\mathcal{T}$.
  - Verdict: Both $`\chi^{2,3}_\rho(\mathcal{T}) \ge 15`$ and $`\chi^{2,3}_\rho(\mathcal{T}) \le 21`$ improve $`14 \le \chi^{2,3}_\rho(\mathcal{T}) \le 24`$ across all checked databases (verified against OpenAlex, Semantic Scholar, and Crossref as of 2026-11-26).
- **Grochowski & Junosza-Szaniawski (`DOI 10.1016/j.disc.2024.114308`, *Discrete Math.* 348(2), 2025):** Proved $11 \le \chi_{S_2}(\mathcal{T}) \le 33$.
- **Han, Zheng & Zhang (`DOI 10.2139/ssrn.5934309`, 2025):** Their SSRN abstract reports uncertified SAT bounds **$14 \le \chi_{S_2}(\mathcal{T}) \le 25$**. Accordingly, Theorem 3 ($\chi_{S_2}(\mathcal{T}) \le 18$) improves the upper bound by 7 colors over Han–Zheng–Zhang (and 15 over Grochowski–Junosza-Szaniawski), while Theorem 4 ($\chi_{S_2}(\mathcal{T}) \ge 13$) is presented accurately as an independent `cake_lpr` certificate-backed lower bound of 13.

---

## 6. Public Release Hygiene & Exploratory Benchmark Transparency

- Exploratory benchmark caveats (locally frozen protocol, `torus_dn` empty-clause format-gate sensitivity shifting raw `36/38 vs 30/38` to normalized `36/38 vs 35/38`, and `cake_lpr` vacuity on `[1], [-1]`) are reported transparently in `benchmark/BENCHMARK_REPORT.md` and kept out of `paper/main.tex`.
- Public text scan confirmed zero personal medical, patient, financial, clinic, or internal host paths in the repository.
