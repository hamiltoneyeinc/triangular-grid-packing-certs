"""Packing k-colouring CNF encoder for the cylindrical strip C_m x P_n.

Vertex (r, c): 0 <= r < m (cyclic rows), 0 <= c < n (open columns).
d((r1,c1),(r2,c2)) = min(|r1-r2|, m-|r1-r2|) + |c1-c2|.
Colour class t: distinct members must be at distance > t.

Equisatisfiability:
  1. Distance clauses are exact. Each clause is implied by the packing rule
     once auxiliary variables equal their intended ORs, and every pair at
     distance <= t is excluded by at least one clause.
  2. Recolour-down: if c(v) > t and no other vertex within distance t has
     colour t, recolouring v to t keeps a valid colouring and lowers the
     colour sum. Fixed points exist whenever a colouring exists, and the
     fixed-point set F is closed under every graph automorphism.
  3. Symmetry breaking maps a member of F by a rotation, reflection or
     column mirror; each step preserves the earlier steps. No step uses
     bipartiteness, so odd m is covered.
SAT side: only ALO + distance clauses matter for decoding (min true colour).
"""

from __future__ import annotations

BLOCK_MIN_T = 5    # colours below this use plain pairwise clauses
SEQ_AMO_MIN = 7    # whole-graph cliques of at least this size use a sequential counter
DOM_MAX_T = 10     # dominance clauses for t <= this (any truncation stays sound)
LEX_LEN = 3        # prefix length of the lexicographic symmetry-breaking compares


def generate_cnf(family: str, params: dict, k: int) -> tuple[int, list[list[int]], dict]:
    if family != "cyl_strip":
        raise ValueError("unsupported family: %r" % (family,))
    m = int(params["rows"])
    n = int(params["cols"])
    k = int(k)
    if m < 3 or n < 1 or k < 1:
        raise ValueError("cyl_strip needs rows >= 3, cols >= 1, k >= 1")
    return _Encoder(m, n, k).build()


class _Encoder:
    def __init__(self, m: int, n: int, k: int):
        self.m, self.n, self.k = m, n, k
        self.nvars = m * n * k
        self.clauses: list[list[int]] = []
        self._offsets: dict[int, list[tuple[int, int]]] = {}
        self._row_ranges = None
        self._col_ranges = None

    # ------------------------------------------------------------ basics
    def x(self, r: int, c: int, t: int) -> int:
        return (r * self.n + c) * self.k + t

    def fresh(self) -> int:
        self.nvars += 1
        return self.nvars

    def rho(self, r1: int, r2: int) -> int:
        d = abs(r1 - r2)
        return min(d, self.m - d)

    def dist(self, u, w) -> int:
        return self.rho(u[0], w[0]) + abs(u[1] - w[1])

    def row_offsets(self, t: int):
        """Distinct cyclic row offsets with their row distance <= t."""
        offs = self._offsets.get(t)
        if offs is None:
            offs = [(0, 0)]
            for d in range(1, min(t, self.m // 2) + 1):
                offs.append((d, d))
                if 2 * d != self.m:
                    offs.append((self.m - d, d))
            self._offsets[t] = offs
        return offs

    def ball(self, r: int, c: int, t: int):
        """Every vertex other than (r, c) at distance <= t, each once."""
        for off, dr in self.row_offsets(t):
            r2 = (r + off) % self.m
            rem = t - dr
            for c2 in range(max(0, c - rem), min(self.n - 1, c + rem) + 1):
                if off or c2 != c:
                    yield r2, c2

    # ------------------------------------------------------------ build
    def build(self):
        m, n, k = self.m, self.n, self.k
        var_map = {}
        for r in range(m):
            for c in range(n):
                for t in range(1, k + 1):
                    var_map[(r, c, t)] = self.x(r, c, t)
                self.clauses.append([self.x(r, c, t) for t in range(1, k + 1)])
        for t in range(1, k + 1):
            self.distance_clauses(t)
        self.dominance_clauses()
        self.symmetry_breaking()
        return self.nvars, self.clauses, var_map

    # ------------------------------------------------- distance constraints
    def distance_clauses(self, t: int) -> None:
        m, n = self.m, self.n
        if t >= m // 2 + n - 1:  # graph diameter <= t: colour t is a clique on all vertices
            lits = [self.x(r, c, t) for r in range(m) for c in range(n)]
            if len(lits) >= SEQ_AMO_MIN:
                self.amo_sequential(lits)
            else:
                self.pairwise(t)
        elif t < BLOCK_MIN_T:
            self.pairwise(t)
        else:
            self.blocks(t)

    def pairwise(self, t: int) -> None:
        n, k = self.n, self.k
        add = self.clauses.append
        for r in range(self.m):
            for c in range(n):
                iu = r * n + c
                xu = iu * k + t
                for r2, c2 in self.ball(r, c, t):
                    iw = r2 * n + c2
                    if iw > iu:
                        add([-xu, -(iw * k + t)])

    def amo_sequential(self, lits: list[int]) -> None:
        add = self.clauses.append
        p = len(lits)
        s = [self.fresh() for _ in range(p - 1)]
        add([-lits[0], s[0]])
        for i in range(1, p - 1):
            add([-lits[i], s[i]])
            add([-s[i - 1], s[i]])
            add([-lits[i], -s[i - 1]])
        add([-lits[p - 1], -s[p - 2]])

    @staticmethod
    def _chunk_ranges(chunks, metric):
        lo, hi = [], []
        for a_set in chunks:
            lrow, hrow = [], []
            for b_set in chunks:
                ds = [metric(a, b) for a in a_set for b in b_set]
                lrow.append(min(ds))
                hrow.append(max(ds))
            lo.append(lrow)
            hi.append(hrow)
        return lo, hi

    def blocks(self, t: int) -> None:
        """Disjoint 2x2 blocks B with y_B >= OR x_u (x_u -> y_B).

        Block distances are separable (row part + column part), so block
        min/max distances come from per-axis chunk ranges.
          * dmax(B1,B2) <= t        -> (-y1 | -y2)   sound: blocks are disjoint.
          * w within t of all of B1 -> (-y1 | -x_w)  sound: w not in B1.
          * otherwise               -> exact pairwise clauses.
        """
        m, n, k = self.m, self.n, self.k
        add = self.clauses.append
        rch = [tuple(range(i, min(i + 2, m))) for i in range(0, m, 2)]
        cch = [tuple(range(j, min(j + 2, n))) for j in range(0, n, 2)]
        if self._row_ranges is None:
            self._row_ranges = self._chunk_ranges(rch, self.rho)
            self._col_ranges = self._chunk_ranges(cch, lambda a, b: abs(a - b))
        rmin, rmax = self._row_ranges
        cmin, cmax = self._col_ranges
        R, C = len(rch), len(cch)
        near_r = [[i2 for i2 in range(R) if rmin[i][i2] <= t] for i in range(R)]
        near_c = [[j2 for j2 in range(C) if cmin[j][j2] <= t] for j in range(C)]
        cells = {(i, j): [(r, c) for r in rch[i] for c in cch[j]]
                 for i in range(R) for j in range(C)}
        ylit: dict = {}

        def y(b):
            lit = ylit.get(b)
            if lit is None:
                cs = cells[b]
                if len(cs) == 1:
                    lit = self.x(cs[0][0], cs[0][1], t)
                else:
                    lit = self.fresh()
                    for r, c in cs:
                        add([-self.x(r, c, t), lit])
                ylit[b] = lit
            return lit

        for i in range(R):
            for j in range(C):
                b1 = (i, j)
                cs = cells[b1]
                for a in range(len(cs)):
                    xa = self.x(cs[a][0], cs[a][1], t)
                    for bb in range(a + 1, len(cs)):
                        if self.dist(cs[a], cs[bb]) <= t:
                            add([-xa, -self.x(cs[bb][0], cs[bb][1], t)])
                for i2 in near_r[i]:
                    for j2 in near_c[j]:
                        b2 = (i2, j2)
                        if b2 <= b1 or rmin[i][i2] + cmin[j][j2] > t:
                            continue
                        if rmax[i][i2] + cmax[j][j2] <= t:
                            add([-y(b1), -y(b2)])
                        else:
                            self._partial(t, cells[b1], cells[b2],
                                          lambda b=b1: y(b), lambda b=b2: y(b))

    def _partial(self, t, cs1, cs2, y1, y2) -> None:
        x, dist, add = self.x, self.dist, self.clauses.append
        done2 = set()
        for w in cs2:
            if all(dist(u, w) <= t for u in cs1):
                add([-y1(), -x(w[0], w[1], t)])
                done2.add(w)
        rest2 = [w for w in cs2 if w not in done2]
        if not rest2:
            return
        for u in cs1:
            near = [w for w in rest2 if dist(u, w) <= t]
            if not near:
                continue
            xu = x(u[0], u[1], t)
            if len(near) > 1 and all(dist(u, w) <= t for w in cs2):
                add([-y2(), -xu])
            else:
                for w in near:
                    add([-xu, -x(w[0], w[1], t)])

    # ------------------------------------------------------------ dominance
    def dominance_clauses(self) -> None:
        """Recolour-down fixed point: c(v) <= t, or some u != v with
        d(u, v) <= t has colour t."""
        for t in range(1, min(self.k - 1, DOM_MAX_T) + 1):
            for r in range(self.m):
                for c in range(self.n):
                    lits = [self.x(r, c, s) for s in range(1, t + 1)]
                    lits.extend(self.x(r2, c2, t) for r2, c2 in self.ball(r, c, t))
                    self.clauses.append(lits)

    # ---------------------------------------------------- symmetry breaking
    def order_vars(self, r: int, c: int) -> dict:
        """g[s] <-> colour(r, c) >= s, for s = 2..k (exact definition)."""
        k, add = self.k, self.clauses.append
        g = {s: self.fresh() for s in range(2, k + 1)}
        for s in range(2, k + 1):
            add([-self.x(r, c, s), g[s]])
            if s < k:
                add([-g[s + 1], g[s]])
                add([-g[s], self.x(r, c, s), g[s + 1]])
            else:
                add([-g[s], self.x(r, c, s)])
        return g

    def geq(self, g: dict, r: int, c: int, guard=()) -> None:
        """colour(anchor of g) >= colour(r, c), optionally under a guard."""
        for s in range(2, self.k + 1):
            self.clauses.append(list(guard) + [-self.x(r, c, s), g[s]])

    def lex_geq(self, pairs) -> None:
        """(f(a1), f(a2), ...) >=lex (f(b1), f(b2), ...).

        eq_i is forced true when all earlier pairs are equal; one-hot
        assignments with eq set exactly satisfy every clause."""
        prev = None
        for idx, (a, b) in enumerate(pairs):
            guard = () if prev is None else (-prev,)
            self.geq(self.order_vars(*a), b[0], b[1], guard)
            if idx == len(pairs) - 1:
                break
            eq = self.fresh()
            for s in range(1, self.k + 1):
                self.clauses.append(list(guard) + [-self.x(a[0], a[1], s),
                                                   -self.x(b[0], b[1], s), eq])
            prev = eq

    def symmetry_breaking(self) -> None:
        """Orbit representatives inside the automorphism-closed set F.

        Step 1 (rotation; n even also column mirror): row 0 of the anchor
          column holds the maximum colour over the anchor column(s).
        Step 2 (row reflection r -> -r, fixes row 0 and every column):
          lex compare of rows i and m-i in the anchor column.
        Step 3 (n odd >= 3, column mirror fixes the middle column pointwise):
          lex compare of columns col-1 and col+1.
        """
        m, n, k = self.m, self.n, self.k
        if k < 2:
            return
        if n % 2:
            col = n // 2
            anchor_cols = (col,)
        else:
            col = n // 2 - 1
            anchor_cols = (col, col + 1)
        g = self.order_vars(0, col)
        for r in range(m):
            for c in anchor_cols:
                if (r, c) != (0, col):
                    self.geq(g, r, c)
        self.lex_geq([((i, col), (m - i, col))
                      for i in range(1, LEX_LEN + 1) if i < m - i])
        if n % 2 and n >= 3:
            rows = [0, 1, m - 1][:LEX_LEN]
            self.lex_geq([((r, col - 1), (r, col + 1)) for r in rows])
