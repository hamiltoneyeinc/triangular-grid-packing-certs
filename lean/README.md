# Lean verification

Lean proves the periodic upper bounds of 21 for (2,3) and 18 for S2. It also proves the eight S2 upper bounds for balls of radii 0 through 7.

The kernel replays the RUP steps of `shot23_R5_v31.lrat` against the exact archived DIMACS clauses. The stock LRAT checker stalled during kernel reduction. The RUP checker proves each addition from its listed premises.

`chi_23_tri_ge_15` uses the refutation to find a missed translate. The proof counts those misses and the color classes in finite coordinate boxes.

Run `lake build` with Lean 4.33.1. Run `lake env lean AxiomAudit.lean` to audit the exported theorems.
