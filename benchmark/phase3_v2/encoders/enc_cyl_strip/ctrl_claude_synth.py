#!/usr/bin/env python3
"""Standard packing k-coloring of the cylindrical strip C_m x P_n as CNF (stdlib only).

Vertices (r, c): 0 <= r < m (cyclic rows), 0 <= c < n (open columns).
d((r1,c1),(r2,c2)) = min(|r1-r2|, m-|r1-r2|) + |c1-c2|.
Color class t: distinct members must be at distance > t.

Soundness for every m >= 3, n >= 1, k >= 1 (no bipartiteness is used):
  * Model -> coloring: ALO per vertex plus exact conflict coverage. Every pair at
    distance <= t with both colored t is excluded by a binary clause, directly or
    through an OR-block variable that the other endpoint implies. So the minimum
    true color per vertex gives a valid packing coloring.
  * Coloring -> model: take a valid coloring with minimum color sum. No vertex
    can move down to a color t that has no other vertex within distance t
    (dominance clauses), so the used colors are a prefix 1..T. This set of
    colorings is closed under every automorphism. Then:
      1. mirror the columns and rotate the rows so that a color-T vertex of
         minimum edge distance a = min(c, n-1-c) sits at (0, a);
      2. reflect the rows (fixes row 0 and every column) so that column a,
         rows 1..h, is lex >= rows m-1..m-h (colors compared as values);
      3. if n is odd and a is the middle column (so every color-T vertex is in
         it), mirror the columns (fixes the middle column pointwise) so that
         column a-1 is lex >= column a+1.
    Each step keeps the earlier ones. With every auxiliary variable at its
    exact meaning, the result satisfies every clause.
"""
from __future__ import annotations

import sys

_SEG_MIN_T = 4          # colors >= this use shared cyclic column-block OR variables
_PAIRWISE_AMO_MAX = 6   # whole-graph AMO up to this size is pairwise


class _CylStripEncoder:
    def __init__(self, m: int, n: int, k: int) -> None:
        self.m, self.n, self.k = m, n, k
        self.nvars = m * n * k
        self.clauses: list[list[int]] = []
        self.var_map: dict[tuple[int, int, int], int] = {
            (r, c, t): self.x(r, c, t)
            for r in range(m) for c in range(n) for t in range(1, k + 1)
        }
        self.diam = m // 2 + n - 1
        self.used: dict[int, int] = {}                     # used[t] <-> color t used
        self.le: dict[tuple[int, int, int], int] = {}      # le[(r,c,t)] <-> color(r,c) <= t
        self._blocks: dict[tuple[int, int, int, int], int] = {}
        self._wholes: dict[tuple[int, int], int] = {}

    # ---- basics -----------------------------------------------------------------
    def new(self) -> int:
        self.nvars += 1
        return self.nvars

    def x(self, r: int, c: int, t: int) -> int:
        return ((r % self.m) * self.n + c) * self.k + t

    def build(self):
        self._color_usage()
        self._vertex_constraints()
        for t in range(1, self.k + 1):
            self._conflicts(t)
        for t in range(1, self.k):
            self._dominance(t)
        self._symmetry_breaking()
        return self.nvars, self.clauses, self.var_map

    # ---- per vertex: ALO + order ladder (AMO, exact le[] variables) ---------------
    def _vertex_constraints(self) -> None:
        m, n, k = self.m, self.n, self.k
        for r in range(m):
            for c in range(n):
                xs = [self.x(r, c, t) for t in range(1, k + 1)]
                self.clauses.append(list(xs))
                prev = xs[0]
                self.le[(r, c, 1)] = prev
                for t in range(2, k + 1):
                    xt = xs[t - 1]
                    self.clauses.append([-prev, -xt])
                    if t < k:
                        y = self.new()
                        self.clauses += [[-xt, y], [-prev, y], [-y, prev, xt]]
                        self.le[(r, c, t)] = y
                        prev = y

    # ---- color usage flags (prefix property holds for sum-minimal colorings) ------
    def _color_usage(self) -> None:
        m, n, k = self.m, self.n, self.k
        for t in range(1, k + 1):
            u = self.new()
            self.used[t] = u
            cls = [self.x(r, c, t) for r in range(m) for c in range(n)]
            for xv in cls:
                self.clauses.append([-xv, u])
            self.clauses.append([-u] + cls)
        for t in range(1, k):
            self.clauses.append([-self.used[t + 1], self.used[t]])
        self.clauses.append([self.used[1]])

    # ---- cyclic column blocks: blk(t,j,c,r) <-> OR x[(r..r+2^j-1) mod m, c, t] ----
    def _block(self, t: int, j: int, c: int, r: int) -> int:
        r %= self.m
        if j == 0:
            return self.x(r, c, t)
        key = (t, j, c, r)
        v = self._blocks.get(key)
        if v is None:
            a = self._block(t, j - 1, c, r)
            b = self._block(t, j - 1, c, r + (1 << (j - 1)))
            v = self.new()
            self.clauses += [[-a, v], [-b, v], [-v, a, b]]
            self._blocks[key] = v
        return v

    def _whole(self, t: int, c: int) -> int:
        key = (t, c)
        v = self._wholes.get(key)
        if v is None:
            m = self.m
            j = m.bit_length() - 1
            size = 1 << j
            a = self._block(t, j, c, 0)
            if size == m:
                v = a
            else:
                b = self._block(t, j, c, m - size)
                v = self.new()
                self.clauses += [[-a, v], [-b, v], [-v, a, b]]
            self._wholes[key] = v
        return v

    def _seg(self, t: int, c: int, s: int, length: int) -> list[int]:
        """Fresh literal list whose OR is exactly: some vertex in cyclic rows
        s..s+length-1 (1 <= length <= m) of column c has color t."""
        if t < _SEG_MIN_T:
            return [self.x(s + i, c, t) for i in range(length)]
        if length == self.m:
            return [self._whole(t, c)]
        j = length.bit_length() - 1
        size = 1 << j
        first = self._block(t, j, c, s)
        if size == length:
            return [first]
        return [first, self._block(t, j, c, s + length - size)]

    def _window(self, t: int, c: int, r0: int, h: int) -> list[int]:
        """Rows of column c within cyclic row distance h of r0."""
        if 2 * h + 1 >= self.m:
            return self._seg(t, c, 0, self.m)
        return self._seg(t, c, r0 - h, 2 * h + 1)

    def _amo(self, lits: list[int]) -> None:
        size = len(lits)
        if size <= 1:
            return
        if size <= _PAIRWISE_AMO_MAX:
            for i in range(size):
                for j in range(i + 1, size):
                    self.clauses.append([-lits[i], -lits[j]])
            return
        s_prev = self.new()
        self.clauses.append([-lits[0], s_prev])
        for i in range(1, size - 1):
            s = self.new()
            self.clauses += [[-lits[i], s], [-s_prev, s], [-lits[i], -s_prev]]
            s_prev = s
        self.clauses.append([-lits[size - 1], -s_prev])

    # ---- exact distance conflicts -----------------------------------------------
    def _conflicts(self, t: int) -> None:
        m, n = self.m, self.n
        if t >= self.diam:  # every pair of distinct vertices is within distance t
            self._amo([self.x(r, c, t) for r in range(m) for c in range(n)])
            return
        pairwise = t < _SEG_MIN_T
        fwd = min(t, m // 2)
        for r0 in range(m):
            for c0 in range(n):
                xv = self.x(r0, c0, t)
                # same column: forward offsets 1..fwd; other columns: only to the right
                if pairwise:
                    lits = [self.x(r0 + d, c0, t) for d in range(1, fwd + 1)
                            if 2 * d != m or r0 < d]
                else:
                    lits = self._seg(t, c0, r0 + 1, fwd)
                for dc in range(1, min(t, n - 1 - c0) + 1):
                    lits += self._window(t, c0 + dc, r0, t - dc)
                for lit in lits:
                    self.clauses.append([-xv, -lit])

    # ---- sum-minimality dominance (ALOD) ------------------------------------------
    def _dominance(self, t: int) -> None:
        """color(v) <= t, or some u != v with d(u, v) <= t has color t."""
        m, n = self.m, self.n
        for r0 in range(m):
            for c0 in range(n):
                cl = [self.le[(r0, c0, t)]]
                if t >= self.diam:
                    cl.append(self.used[t])  # x(v,t) itself already implies le(v,t)
                else:
                    if 2 * t + 1 >= m:
                        cl += self._seg(t, c0, r0 + 1, m - 1)
                    else:
                        cl += self._seg(t, c0, r0 + 1, t)
                        cl += self._seg(t, c0, r0 - t, t)
                    for dc in range(1, t + 1):
                        if c0 - dc >= 0:
                            cl += self._window(t, c0 - dc, r0, t - dc)
                        if c0 + dc < n:
                            cl += self._window(t, c0 + dc, r0, t - dc)
                self.clauses.append(cl)

    # ---- symmetry breaking (D_m x Z_2) ----------------------------------------------
    def _lex_geq(self, q: int, pairs: list) -> None:
        """Under literal q: (color(p1), color(p2), ...) >=lex (color(p1'), color(p2'), ...)."""
        k = self.k
        last = len(pairs) - 1
        for idx, ((ra, ca), (rb, cb)) in enumerate(pairs):
            for s in range(2, k + 1):
                self.clauses.append([-q, -self.x(rb, cb, s), -self.le[(ra, ca, s - 1)]])
            if idx < last:
                nq = self.new()
                for s in range(1, k + 1):
                    self.clauses.append([-q, -self.x(ra, ca, s), -self.x(rb, cb, s), nq])
                q = nq

    def _symmetry_breaking(self) -> None:
        m, n, k = self.m, self.n, self.k
        half = (n - 1) // 2
        # prefix[(t, c)] <-> OR_{c' <= c} x[0, c', t]
        prefix: dict[tuple[int, int], int] = {}
        for t in range(1, k + 1):
            prev = self.x(0, 0, t)
            prefix[(t, 0)] = prev
            for c in range(1, half + 1):
                cur, xc = self.new(), self.x(0, c, t)
                self.clauses += [[-prev, cur], [-xc, cur], [-cur, prev, xc]]
                prefix[(t, c)] = prev = cur
        # Step 1: T = max used color; a color-T vertex of minimum edge distance a at (0, a).
        anchor = [self.new() for _ in range(half + 1)]  # anchor[a] <= "anchor column is a"
        for t in range(1, k + 1):
            guard = [self.used[t + 1]] if t < k else []  # active only when t is max used
            for r in range(m):
                for c in range(n):
                    tgt = min(c, n - 1 - c)
                    if r == 0 and c == tgt:
                        continue
                    self.clauses.append(guard + [-self.x(r, c, t), prefix[(t, tgt)]])
            for a in range(half + 1):
                cl = guard + [-self.x(0, a, t)]
                if a:
                    cl.append(prefix[(t, a - 1)])
                cl.append(anchor[a])
                self.clauses.append(cl)
        # Step 2: row reflection r -> -r fixes row 0 and columns; lex on anchor column.
        h = (m - 1) // 2
        for a in range(half + 1):
            self._lex_geq(anchor[a], [((i, a), (m - i, a)) for i in range(1, h + 1)])
        # Step 3: n odd, middle-column anchor: column mirror fixes steps 1-2.
        if n % 2 == 1 and n >= 3:
            rows = [0]
            for i in range(1, m // 2 + 1):
                rows.append(i)
                if m - i != i:
                    rows.append(m - i)
            self._lex_geq(anchor[half], [((r, half - 1), (r, half + 1)) for r in rows])


def generate_cnf(family: str, params: dict, k: int) -> tuple[int, list[list[int]], dict]:
    if family != "cyl_strip":
        raise ValueError(f"unsupported family: {family!r}")
    m, n, k = int(params["rows"]), int(params["cols"]), int(k)
    if m < 3 or n < 1 or k < 1:
        raise ValueError("cyl_strip requires rows >= 3, cols >= 1, k >= 1")
    return _CylStripEncoder(m, n, k).build()


def _main(argv: list[str]) -> int:
    if len(argv) != 4:
        sys.stderr.write("usage: cyl_strip.py ROWS COLS K > out.cnf\n")
        return 2
    nv, cls, _ = generate_cnf("cyl_strip", {"rows": int(argv[1]), "cols": int(argv[2])}, int(argv[3]))
    out = sys.stdout
    out.write(f"p cnf {nv} {len(cls)}\n")
    for clause in cls:
        out.write(" ".join(map(str, clause)) + " 0\n")
    return 0


if __name__ == "__main__":
    sys.exit(_main(sys.argv))
