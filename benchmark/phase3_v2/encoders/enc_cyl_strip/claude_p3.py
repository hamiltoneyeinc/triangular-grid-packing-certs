#!/usr/bin/env python3
"""Standard packing k-coloring CNF encoder for the cylindrical strip C_m x P_n.

Family "cyl_strip": vertices (r, c), 0 <= r < m (cyclic), 0 <= c < n (open).
d((r1,c1),(r2,c2)) = min(|r1-r2|, m-|r1-r2|) + |c1-c2|; same-color-t vertices
must be at distance > t.

Equisatisfiability argument (any m >= 3, n >= 1, k >= 1; no bipartiteness used):
  * Every SAT model decodes validly: exactly-one + complete conflict coverage.
  * If a valid coloring exists: reduce it (recolor v from s to t < s while no
    other vertex within distance t has color t; the color sum strictly drops),
    rotate + column-mirror so the color-k vertex of minimal edge distance sits
    at (0, e_min), then apply r -> -r if needed for the lex constraint.  All
    three layers are automorphism-invariant in the needed order, so the result
    satisfies every clause with auxiliaries set to their intended values.
"""
import sys

DIRECT_MAX_T = 3          # colors <= this use plain pairwise conflicts
DOM_MAX_LEN = 128         # dominance clauses longer than this are skipped
LEX_CAP = 512             # prefix length of the reflection lex-leader
PAIRWISE_AMO_MAX_K = 8    # per-vertex AMO: pairwise up to this k, else sequential


def _ceil_div(a, b):
    return -(-a // b)


class _CylStrip:
    def __init__(self, m, n, k):
        self.m, self.n, self.k = m, n, k
        self.half = m // 2
        self.N = m * n
        self.nvars = self.N * k
        self.clauses = []

    # ---- variables and metric -------------------------------------------
    def x(self, v, t):
        return v * self.k + t

    def new_var(self):
        self.nvars += 1
        return self.nvars

    def rdist(self, r1, r2):
        d = abs(r1 - r2)
        return d if 2 * d <= self.m else self.m - d

    def dist(self, u, w):
        ur, uc = divmod(u, self.n)
        wr, wc = divmod(w, self.n)
        return self.rdist(ur, wr) + abs(uc - wc)

    def ball(self, v, t):
        """All u != v with d(u, v) <= t, each listed once."""
        m, n = self.m, self.n
        r, c = divmod(v, n)
        out = []
        for dr in range(min(t, self.half) + 1):
            span = t - dr
            lo, hi = max(0, c - span), min(n - 1, c + span)
            rows = [(r + dr) % m]
            other = (r - dr) % m
            if other != rows[0]:
                rows.append(other)
            for rr in rows:
                base = rr * n
                for cc in range(lo, hi + 1):
                    u = base + cc
                    if u != v:
                        out.append(u)
        return out

    # ---- AMO helper -----------------------------------------------------
    def seq_amo(self, lits, want_top):
        """Sequential-counter AMO; with want_top returns a literal >= OR(lits)."""
        if len(lits) == 1:
            return lits[0] if want_top else None
        prev = lits[0]
        last = len(lits) - 1
        for i in range(1, len(lits)):
            xi = lits[i]
            self.clauses.append([-xi, -prev])
            if i == last and not want_top:
                break
            p = self.new_var()
            self.clauses.append([-prev, p])
            self.clauses.append([-xi, p])
            prev = p
        return prev if want_top else None

    # ---- layer 1: exactly one color per vertex --------------------------
    def vertex_constraints(self):
        k = self.k
        for v in range(self.N):
            lits = [self.x(v, t) for t in range(1, k + 1)]
            self.clauses.append(lits)
            if k <= PAIRWISE_AMO_MAX_K:
                for i in range(k):
                    for j in range(i + 1, k):
                        self.clauses.append([-lits[i], -lits[j]])
            else:
                self.seq_amo(lits, False)

    # ---- layer 2a: direct conflicts -------------------------------------
    def direct_color(self, t):
        for v in range(self.N):
            nv = -self.x(v, t)
            for u in self.ball(v, t):
                if u > v:
                    self.clauses.append([nv, -self.x(u, t)])

    # ---- layer 2b: bounded-diameter block encoding ----------------------
    @staticmethod
    def chunks(length, size):
        p = _ceil_div(length, size)
        q, rem = divmod(length, p)
        out, start = [], 0
        for i in range(p):
            ln = q + (1 if i < rem else 0)
            out.append(list(range(start, start + ln)))
            start += ln
        return out

    def choose_shape(self, t):
        best = None
        for a in range(1, self.m + 1):
            rdiam = min(a - 1, self.half)
            b = t - rdiam + 1
            if b < 1:
                break
            b = min(b, self.n)
            key = (_ceil_div(self.m, a) * _ceil_div(self.n, b), abs(a - b), a)
            if best is None or key < best[0]:
                best = (key, a, b)
        return best[1], best[2]

    def bde_color(self, t):
        m, n, cl = self.m, self.n, self.clauses
        a, b = self.choose_shape(t)
        R, C = self.chunks(m, a), self.chunks(n, b)
        rmax = [[max(self.rdist(r, q) for q in Ri) for r in range(m)] for Ri in R]
        rmin = [[min(self.rdist(r, q) for q in Ri) for r in range(m)] for Ri in R]
        cmax = [[max(abs(c - Cj[0]), abs(c - Cj[-1])) for c in range(n)] for Cj in C]
        cmin = [[(Cj[0] - c) if c < Cj[0] else ((c - Cj[-1]) if c > Cj[-1] else 0)
                 for c in range(n)] for Cj in C]
        nr, nc = len(R), len(C)
        RMAX = [[max(rmax[i2][r] for r in R[i]) for i2 in range(nr)] for i in range(nr)]
        RMIN = [[min(rmin[i2][r] for r in R[i]) for i2 in range(nr)] for i in range(nr)]
        CMAX = [[max(cmax[j2][c] for c in C[j]) for j2 in range(nc)] for j in range(nc)]
        CMIN = [[min(cmin[j2][c] for c in C[j]) for j2 in range(nc)] for j in range(nc)]

        blocks = []
        for i, Ri in enumerate(R):
            for j, Cj in enumerate(C):
                if RMAX[i][i] + CMAX[j][j] > t:
                    raise AssertionError("block diameter exceeds color")
                members = [r * n + c for r in Ri for c in Cj]
                lits = [self.x(v, t) for v in members]
                if len(lits) == 1:
                    y = lits[0]
                else:
                    y = self.seq_amo(lits, True)
                    cl.append([-y] + lits)
                blocks.append((i, j, members, y))

        for p in range(len(blocks)):
            i, j, B1, y1 = blocks[p]
            for q in range(p + 1, len(blocks)):
                i2, j2, B2, y2 = blocks[q]
                if RMIN[i][i2] + CMIN[j][j2] > t:
                    continue
                if RMAX[i][i2] + CMAX[j][j2] <= t:
                    cl.append([-y1, -y2])
                    continue
                rest2 = []
                for w in B2:
                    wr, wc = divmod(w, n)
                    if rmax[i][wr] + cmax[j][wc] <= t:
                        cl.append([-y1, -self.x(w, t)])
                    else:
                        rest2.append(w)
                rest1 = []
                for u in B1:
                    ur, uc = divmod(u, n)
                    if rmax[i2][ur] + cmax[j2][uc] <= t:
                        cl.append([-y2, -self.x(u, t)])
                    else:
                        rest1.append(u)
                for u in rest1:
                    xu = -self.x(u, t)
                    for w in rest2:
                        if self.dist(u, w) <= t:
                            cl.append([xu, -self.x(w, t)])
        return blocks, rmax, rmin, cmax, cmin

    # ---- layer 3: reduced-coloring dominance ----------------------------
    def dominance(self, t, bde):
        n = self.n
        for v in range(self.N):
            lits = [self.x(v, s) for s in range(1, t + 1)]
            if bde is None:
                lits.extend(self.x(u, t) for u in self.ball(v, t))
            else:
                blocks, rmax, rmin, cmax, cmin = bde
                vr, vc = divmod(v, n)
                for i, j, members, y in blocks:
                    if rmin[i][vr] + cmin[j][vc] > t:
                        continue
                    contains = rmin[i][vr] == 0 and cmin[j][vc] == 0
                    if not contains and rmax[i][vr] + cmax[j][vc] <= t:
                        lits.append(y)
                        continue
                    for u in members:
                        if u != v and self.dist(u, v) <= t:
                            lits.append(self.x(u, t))
            if t <= DIRECT_MAX_T or len(lits) <= DOM_MAX_LEN:
                self.clauses.append(lits)

    # ---- layer 4: rotation + column-mirror anchor on color k ------------
    def anchor(self):
        k, n = self.k, self.n
        for u in range(self.N):
            ur, uc = divmod(u, n)
            e = min(uc, n - 1 - uc)
            if ur == 0 and uc <= e:
                continue
            self.clauses.append([-self.x(u, k)] + [self.x(c, k) for c in range(e + 1)])

    # ---- layer 5: row reflection r -> -r, prefix lex-leader -------------
    def reflection_lex(self):
        m, n, k = self.m, self.n, self.k
        h = (m - 1) // 2
        pairs = []
        for t in range(k, 0, -1):
            for r in range(1, h + 1):
                for c in range(n):
                    if len(pairs) < LEX_CAP:
                        pairs.append((self.x(r * n + c, t), self.x((m - r) * n + c, t)))
        cl = self.clauses
        prev = None
        for idx, (a, b) in enumerate(pairs):
            guard = [] if prev is None else [-prev]
            cl.append(guard + [-a, b])
            if idx == len(pairs) - 1:
                break
            e = self.new_var()
            cl.append(guard + [-a, e])
            cl.append(guard + [b, e])
            prev = e

    # ---- assembly -------------------------------------------------------
    def build(self):
        m, n, k = self.m, self.n, self.k
        self.vertex_constraints()
        for t in range(1, k + 1):
            if t <= DIRECT_MAX_T:
                self.direct_color(t)
                bde = None
            else:
                bde = self.bde_color(t)
            if t < k:
                self.dominance(t, bde)
        self.anchor()
        self.reflection_lex()
        var_map = {(r, c, t): self.x(r * n + c, t)
                   for r in range(m) for c in range(n) for t in range(1, k + 1)}
        return self.nvars, self.clauses, var_map


def generate_cnf(family: str, params: dict, k: int) -> tuple:
    if family != "cyl_strip":
        raise ValueError("unsupported family: %r" % (family,))
    m, n, k = int(params["rows"]), int(params["cols"]), int(k)
    if m < 3 or n < 1 or k < 1:
        raise ValueError("cyl_strip needs rows >= 3, cols >= 1, k >= 1")
    return _CylStrip(m, n, k).build()


def _main(argv):
    if len(argv) != 4:
        sys.stderr.write("usage: %s ROWS COLS K > out.cnf\n" % argv[0])
        return 2
    nvars, clauses, _ = generate_cnf(
        "cyl_strip", {"rows": int(argv[1]), "cols": int(argv[2])}, int(argv[3]))
    out = sys.stdout
    out.write("p cnf %d %d\n" % (nvars, len(clauses)))
    for clause in clauses:
        out.write(" ".join(map(str, clause)) + " 0\n")
    return 0


if __name__ == "__main__":
    sys.exit(_main(sys.argv))
