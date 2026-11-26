#!/usr/bin/env python3
"""Standard packing k-coloring of the cylindrical strip C_m x P_n as CNF (stdlib only).

Soundness. Exact one-hot colors plus exact distance conflicts make every model decode
(min true color per vertex) to a valid packing coloring. Conversely, take a valid coloring
of minimum color sum: it uses a color prefix 1..T (T <= m*n), meets every dominance clause,
and holds color 1 in both end columns. Apply the column mirror, a row rotation and the row
reflection chosen in _symmetry_breaking, then relabel the interchangeable singleton colors
(>= diam) in decreasing order of row-major vertex index. No step changes the color sum, so
the result with exact auxiliary values satisfies every clause.
"""
from __future__ import annotations

import sys

_SEG_MIN_T = 4          # colors >= this share cyclic column-block OR variables
_PAIRWISE_AMO_MAX = 6   # AMO size up to which pairwise clauses are used


class _CylStripEncoder:
    def __init__(self, m: int, n: int, k: int) -> None:
        self.m, self.n, self.k = m, n, k
        self.N = m * n
        self.K = min(k, self.N)              # live colors
        self.diam = m // 2 + n - 1
        self.cap = min(self.K, self.diam)    # reflection lex compares min(color, cap)
        self.nvars = self.N * k
        self.clauses: list[list[int]] = []
        self.var_map: dict[tuple[int, int, int], int] = {
            (r, c, t): self.x(r, c, t)
            for r in range(m) for c in range(n) for t in range(1, k + 1)
        }
        self.used: dict[int, int] = {}                     # used[t] <-> color t used
        self.le: dict[tuple[int, int, int], int] = {}      # le[(r,c,t)] <-> color(r,c) <= t
        self._blocks: dict[tuple[int, int, int, int], int] = {}
        self._wholes: dict[tuple[int, int], int] = {}

    def new(self) -> int:
        self.nvars += 1
        return self.nvars

    def x(self, r: int, c: int, t: int) -> int:
        return ((r % self.m) * self.n + c) * self.k + t

    def build(self):
        self._dead_colors()
        self._vertex_constraints()
        self._color_usage()
        for t in range(1, self.K + 1):
            self._conflicts(t)
        self._singleton_order()
        for t in range(1, self.K):
            self._dominance(t)
        self._end_columns()
        self._symmetry_breaking()
        return self.nvars, self.clauses, self.var_map

    # ---- colors above m*n never appear in a sum-minimal coloring -------------
    def _dead_colors(self) -> None:
        for t in range(self.K + 1, self.k + 1):
            for r in range(self.m):
                for c in range(self.n):
                    self.clauses.append([-self.x(r, c, t)])

    # ---- per-vertex ALO + order ladder (exact AMO, le variables) -------------
    def _vertex_constraints(self) -> None:
        K = self.K
        for r in range(self.m):
            for c in range(self.n):
                xs = [self.x(r, c, t) for t in range(1, K + 1)]
                self.clauses.append(xs)
                prev = xs[0]
                self.le[(r, c, 1)] = prev
                for t in range(2, K + 1):
                    xt = xs[t - 1]
                    self.clauses.append([-prev, -xt])
                    if t < K:
                        y = self.new()
                        self.clauses += [[-xt, y], [-prev, y], [-y, prev, xt]]
                        self.le[(r, c, t)] = y
                        prev = y

    # ---- color usage flags; used colors form a prefix in sum-minimal colorings
    def _color_usage(self) -> None:
        cells = [(r, c) for r in range(self.m) for c in range(self.n)]
        for t in range(1, self.K + 1):
            u = self.new()
            self.used[t] = u
            lits = [self.x(r, c, t) for r, c in cells]
            self.clauses += [[-v, u] for v in lits]
            self.clauses.append([-u] + lits)
        for t in range(1, self.K):
            self.clauses.append([-self.used[t + 1], self.used[t]])
        self.clauses.append([self.used[1]])

    # ---- cyclic column blocks: blk(t,j,c,r) <-> OR x[(r..r+2^j-1) mod m, c, t]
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
        """Literals whose OR is exactly: some vertex in cyclic rows s..s+length-1 of column c has color t."""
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
        """Rows within cyclic distance h of r0 in column c."""
        if 2 * h + 1 >= self.m:
            return self._seg(t, c, 0, self.m)
        return self._seg(t, c, r0 - h, 2 * h + 1)

    def _amo(self, lits: list[int]) -> None:
        size = len(lits)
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

    # ---- exact distance conflicts ------------------------------------------
    def _conflicts(self, t: int) -> None:
        m, n = self.m, self.n
        if t >= self.diam:  # every pair of distinct vertices is within distance t
            self._amo([self.x(r, c, t) for r in range(m) for c in range(n)])
            return
        pairwise = t < _SEG_MIN_T
        seen: set[tuple[int, int]] = set()
        fwd = min(t, m // 2)
        for r0 in range(m):
            for c0 in range(n):
                xv = self.x(r0, c0, t)
                # same column: forward rows r0+1..r0+fwd; other columns: only to the right
                lits = self._seg(t, c0, r0 + 1, fwd)
                for dc in range(1, min(t, n - 1 - c0) + 1):
                    lits.extend(self._window(t, c0 + dc, r0, t - dc))
                for lit in lits:
                    if pairwise:
                        key = (xv, lit) if xv < lit else (lit, xv)
                        if key in seen:
                            continue
                        seen.add(key)
                    self.clauses.append([-xv, -lit])

    # ---- singleton colors (>= diam) are interchangeable: order by vertex index
    def _singleton_order(self) -> None:
        """Color t+1 (t >= diam) sits at a lower row-major index than color t."""
        lo, hi, N, n = self.diam, self.K, self.N, self.n
        if hi <= lo:
            return

        def lit(i: int, t: int) -> int:
            return self.x(i // n, i % n, t)

        # color lo+j needs j singleton vertices of larger index
        for t in range(lo + 1, hi + 1):
            for i in range(max(0, N - (t - lo)), N):
                self.clauses.append([-lit(i, t)])
        for t in range(lo, hi):
            suf = [0] * N                      # suf[i] <-> color t at some index >= i
            nxt = lit(N - 1, t)
            suf[N - 1] = nxt
            for i in range(N - 2, -1, -1):
                xv, s = lit(i, t), self.new()
                self.clauses += [[-xv, s], [-nxt, s], [-s, xv, nxt]]
                suf[i] = nxt = s
            for i in range(N - 1):
                self.clauses.append([-lit(i, t + 1), suf[i + 1]])

    # ---- local sum-minimality dominance ------------------------------------
    def _dominance(self, t: int) -> None:
        """c(v) <= t, or some u != v with d(u,v) <= t has color t (else recolor v to t)."""
        m, n = self.m, self.n
        for r0 in range(m):
            for c0 in range(n):
                cl = [self.le[(r0, c0, t)]]
                if t >= self.diam:
                    cl.append(self.used[t])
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

    # ---- each end column holds color 1 (else its inner neighbor column is all 1s)
    def _end_columns(self) -> None:
        cols = [0] if self.n == 1 else [0, self.n - 1]
        for c in cols:
            self.clauses.append([self.x(r, c, 1) for r in range(self.m)])

    # ---- symmetry breaking (D_m x Z_2) -------------------------------------
    def _symmetry_breaking(self) -> None:
        """T = max used color. Mirror so the color-T vertices sit in columns [a, n-1-a];
        rotate a color-T vertex of column a to row 0 (for T >= diam: the singleton with the
        least min(c, n-1-c), which is then the lowest-index singleton); reflect (fixes row 0)
        so capped colors of column a rows 1..h are >=_lex rows m-1..m-h."""
        m, n, K = self.m, self.n, self.K
        half = (n - 1) // 2
        prefix: dict[tuple[int, int], int] = {}  # (t,c) <-> OR_{c'<=c} x[0,c',t]
        for t in range(1, K + 1):
            prev = self.x(0, 0, t)
            prefix[(t, 0)] = prev
            for c in range(1, half + 1):
                cur, xc = self.new(), self.x(0, c, t)
                self.clauses += [[-prev, cur], [-xc, cur], [-cur, prev, xc]]
                prefix[(t, c)] = prev = cur
        D = self.cap
        anchor = [self.new() for _ in range(half + 1)] if D >= 2 else []
        for t in range(1, K + 1):
            guard = [self.used[t + 1]] if t < K else []  # active only when t is max used
            for r in range(m):
                for c in range(n):
                    tgt = min(c, n - 1 - c)
                    if r == 0 and c == tgt:
                        continue
                    self.clauses.append(guard + [-self.x(r, c, t), prefix[(t, tgt)]])
            for a, q in enumerate(anchor):
                cl = guard + [-self.x(0, a, t)]
                if a:
                    cl.append(prefix[(t, a - 1)])
                self.clauses.append(cl + [q])
        h = (m - 1) // 2
        for a, q in enumerate(anchor):
            for i in range(1, h + 1):
                top, bot = i, m - i
                for s in range(1, D):  # min(c(top),D) >= min(c(bot),D)
                    self.clauses.append([-q, -self.le[(top, a, s)], self.le[(bot, a, s)]])
                if i < h:
                    nq = self.new()  # prefix equal through row i
                    for s in range(1, D):
                        self.clauses.append([-q, -self.x(top, a, s), -self.x(bot, a, s), nq])
                    self.clauses.append(
                        [-q, self.le[(top, a, D - 1)], self.le[(bot, a, D - 1)], nq])
                    q = nq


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
    out = [f"p cnf {nv} {len(cls)}"] + [" ".join(map(str, c)) + " 0" for c in cls]
    sys.stdout.write("\n".join(out) + "\n")
    return 0


if __name__ == "__main__":
    sys.exit(_main(sys.argv))
