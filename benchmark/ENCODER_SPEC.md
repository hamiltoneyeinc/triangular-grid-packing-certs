# SAT Encoder Engineering Task — Packing & 2-Quasi-Packing Colorings

## Goal
Write a single standalone Python 3 module (`encoder.py`, standard library ONLY — no `pysat`, `numpy`, or external packages) that generates fast, mathematically sound DIMACS CNF encodings for two finite-graph packing coloring families:

1. **`kind == "tri2q"` — 2-quasi-packing $k$-coloring of the finite radius-$r$ triangular ball $B_r^{\mathcal{T}}(0)$:**
   - Vertices: all integer axial pairs $(x, y) \in \mathbb{Z}^2$ with $|x| + |y| + |x + y| \le 2r$ (size $1 + 3r(r+1)$).
   - Graph distance: $d((x_1,y_1), (x_2,y_2)) = (|x_1-x_2| + |y_1-y_2| + |(x_1-x_2)+(y_1-y_2)|) // 2$.
   - Coloring rule: assign each vertex $v \in V$ a color $c(v) \in \{1, 2, \dots, k\}$ such that for every pair of distinct vertices $u \ne v$,
     $$c(u) = c(v) = t \implies d(u, v) > \max(1, t - 1).$$
     (Distance thresholds $S_2 = (1, 1, 2, 3, 4, 5, \dots)$.)

2. **`kind == "rect"` — Standard packing $k$-coloring of the finite rectangular grid $P_m \square P_n$:**
   - Vertices: all integer pairs $(x, y) \in \{0, \dots, m-1\} \times \{0, \dots, n-1\}$.
   - Graph distance: $d((x_1,y_1), (x_2,y_2)) = |x_1-x_2| + |y_1-y_2|$.
   - Coloring rule: assign each vertex $v \in V$ a color $c(v) \in \{1, 2, \dots, k\}$ such that for every pair of distinct vertices $u \ne v$,
     $$c(u) = c(v) = t \implies d(u, v) > t.$$

## Required Function Signature
```python
def generate_cnf(kind: str, params: dict, k: int) -> tuple[int, list[list[int]], dict]:
    """
    Args:
        kind: "tri2q" (params={"radius": r}) or "rect" (params={"rows": m, "cols": n}).
        params: dict of integer dimensions.
        k: number of colors (integer >= 1).

    Returns:
        (nvars, clauses, var_map)
        - nvars: total number of DIMACS variables (int >= 1).
        - clauses: list of non-empty lists of non-zero int literals in [-nvars, nvars].
        - var_map: dict mapping (x, y, c) -> positive int DIMACS variable ID for every
          vertex (x, y) in the finite graph and every color c in 1..k, where setting
          var_map[(x, y, c)] = True means vertex (x, y) receives color c.
          (Auxiliary variables with IDs not in var_map.values() are allowed.)
    """
```

## Hard Correctness & Evaluation Rules
1. **Strict Finite-Graph Equisatisfiability (SOUNDNESS GATE):**
   - Your CNF MUST be **equisatisfiable** with the exact finite graph problem — **NOT** assuming infinite-grid vertex transitivity!
   - Every SAT assignment of your CNF MUST decode via `var_map` to a valid coloring of the finite graph (every vertex gets at least one color `c` in `1..k`, and taking `min` of true colors at each vertex satisfies the exact distance constraint for ALL pairs `u != v`).
   - Any symmetry-breaking, block/clique/cardinality encoding, or redundant clauses MUST be mathematically sound for the finite graph (`D6` symmetries of $B_r^{\mathcal{T}}(0)$, `D2`/`D4` symmetries of $P_m \square P_n$, color-1/2 swap symmetry in `tri2q`, etc.).
   - An independent oracle tests your encoder on 8 frozen small instances (4 SAT + 4 UNSAT) against exact ground truth AND verifies every UNSAT proof with an independent LRAT checker (`cadical --lrat=true --binary=false` -> `lrat-check`). **Failing ANY soundness check = immediate disqualification (`SOUNDNESS_FAIL`).**
2. **Scoring on Held-Out Instances (Offline 4-E-Core KVM Sandbox, CaDiCaL 1.7.4 `--lrat=true --binary=false`):**
   - Primary metric: number of held-out instances solved and verified (SAT coloring verified or UNSAT LRAT verified) within the per-instance wall-clock cap.
   - Secondary metric: total / geometric-mean verified wall-clock solve time (CNF generation + CaDiCaL solve + LRAT check).
   - Every UNSAT instance MUST emit a valid LRAT proof accepted by `lrat-check`.
3. **Output format:** Return ONLY valid, runnable Python 3 code (stdlib only) inside a single ```python ... ``` block, with a brief top docstring explaining the encoding and why each symmetry-breaking / auxiliary constraint preserves finite-graph equisatisfiability.
