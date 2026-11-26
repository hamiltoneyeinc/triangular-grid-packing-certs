"""hex_pack CNF encoder: standard packing k-coloring of the brick-wall honeycomb."""
from collections import deque

ALOD_MAX_COLOR = 6   # dominance clauses for colors 1..min(k-1, this); any subset is sound
LADDER_MIN = 6       # component size from which a complete color class uses a ladder AMO


def _graph(rows: int, cols: int) -> tuple[list[list[int]], list[tuple[int, int]]]:
    n = rows * cols
    adj: list[list[int]] = [[] for _ in range(n)]
    edges: list[tuple[int, int]] = []
    for r in range(rows):
        for c in range(cols):
            u = r * cols + c
            if c + 1 < cols:
                edges.append((u, u + 1))
            if r + 1 < rows and (r + c) % 2 == 0:
                edges.append((u, u + cols))
    for a, b in edges:
        adj[a].append(b)
        adj[b].append(a)
    return adj, edges


def _bounded_bfs(adj: list[list[int]], s: int, depth: int) -> dict[int, int]:
    dist = {s: 0}
    q = deque([s])
    while q:
        u = q.popleft()
        du = dist[u]
        if du == depth:
            continue
        for w in adj[u]:
            if w not in dist:
                dist[w] = du + 1
                q.append(w)
    return dist


def _components(adj: list[list[int]], n: int) -> tuple[list[int], list[int]]:
    comp = [-1] * n
    sizes: list[int] = []
    for s in range(n):
        if comp[s] != -1:
            continue
        cid = len(sizes)
        comp[s] = cid
        q = deque([s])
        size = 0
        while q:
            u = q.popleft()
            size += 1
            for w in adj[u]:
                if comp[w] == -1:
                    comp[w] = cid
                    q.append(w)
        sizes.append(size)
    return comp, sizes


def _automorphisms(rows: int, cols: int, edges: list[tuple[int, int]]) -> list[list[int]]:
    """Candidate rectangle/square symmetries, kept only if they preserve the exact edge set."""
    n = rows * cols
    R, C = rows - 1, cols - 1
    maps = [
        lambda r, c: (r, C - c),
        lambda r, c: (R - r, c),
        lambda r, c: (R - r, C - c),
    ]
    if rows == cols:
        maps += [
            lambda r, c: (c, r),
            lambda r, c: (C - c, R - r),
            lambda r, c: (c, R - r),
            lambda r, c: (C - c, r),
        ]
    eset = {(min(a, b), max(a, b)) for a, b in edges}
    identity = tuple(range(n))
    seen: set[tuple[int, ...]] = set()
    perms: list[list[int]] = []
    for f in maps:
        p: list[int] = []
        ok = True
        for r in range(rows):
            for c in range(cols):
                rr, cc = f(r, c)
                if not (0 <= rr < rows and 0 <= cc < cols):
                    ok = False
                    break
                p.append(rr * cols + cc)
            if not ok:
                break
        if not ok or len(set(p)) != n:
            continue
        tp = tuple(p)
        if tp == identity or tp in seen:
            continue
        if all((min(p[a], p[b]), max(p[a], p[b])) in eset for a, b in edges):
            seen.add(tp)
            perms.append(p)
    return perms


def _amo_ladder(lits: list[int], clauses: list[list[int]], new_var) -> None:
    """Sinz sequential-counter at-most-one."""
    m = len(lits)
    if m <= 1:
        return
    s = [new_var() for _ in range(m - 1)]
    clauses.append([-lits[0], s[0]])
    for i in range(1, m - 1):
        clauses.append([-lits[i], s[i]])
        clauses.append([-s[i - 1], s[i]])
        clauses.append([-lits[i], -s[i - 1]])
    clauses.append([-lits[m - 1], -s[m - 2]])


def _lex_geq(pairs: list[tuple[int, int]], clauses: list[list[int]], new_var) -> None:
    """Encode (a_1..a_m) >=_lex (b_1..b_m); e_i means 'prefix before i is equal'."""
    e = None
    last = len(pairs) - 1
    for i, (a, b) in enumerate(pairs):
        pre = [] if e is None else [-e]
        clauses.append(pre + [a, -b])
        if i == last:
            break
        e2 = new_var()
        clauses.append(pre + [a, e2])
        clauses.append(pre + [-b, e2])
        e = e2


def generate_cnf(family: str, params: dict, k: int) -> tuple[int, list[list[int]], dict]:
    if family != "hex_pack":
        raise ValueError(f"unsupported family: {family!r}")
    rows, cols, k = int(params["rows"]), int(params["cols"]), int(k)
    if rows < 1 or cols < 1 or k < 1:
        raise ValueError("rows, cols and k must be >= 1")

    n = rows * cols
    adj, edges = _graph(rows, cols)

    def x(v: int, t: int) -> int:
        return v * k + t

    var_map = {(r, c, t): x(r * cols + c, t)
               for r in range(rows) for c in range(cols) for t in range(1, k + 1)}
    nvars = n * k
    clauses: list[list[int]] = []

    def new_var() -> int:
        nonlocal nvars
        nvars += 1
        return nvars

    dist = [_bounded_bfs(adj, v, k) for v in range(n)]
    comp, comp_size = _components(adj, n)

    # Component diameter if it is <= k (else None): color t >= diameter is a clique there.
    diam: dict[int, int | None] = {}
    for v in range(n):
        cid = comp[v]
        cur = diam.get(cid, 0)
        if cur is None:
            continue
        diam[cid] = max(cur, max(dist[v].values())) if len(dist[v]) == comp_size[cid] else None
    laddered = {(cid, t) for cid, d in diam.items()
                if d is not None and comp_size[cid] >= LADDER_MIN
                for t in range(max(d, 1), k + 1)}

    # At least one color per vertex.
    for v in range(n):
        clauses.append([x(v, t) for t in range(1, k + 1)])

    # Packing conflicts: same color t forbidden at distance <= t.
    for u in range(n):
        cu = comp[u]
        for w, d in dist[u].items():
            if w <= u:
                continue
            for t in range(d, k + 1):
                if (cu, t) not in laddered:
                    clauses.append([-x(u, t), -x(w, t)])

    # Clique compression for complete color classes on a component.
    members: dict[int, list[int]] = {}
    for v in range(n):
        members.setdefault(comp[v], []).append(v)
    for cid, t in sorted(laddered):
        _amo_ladder([x(v, t) for v in members[cid]], clauses, new_var)

    # ALOD dominance: c(v) <= t, or some other vertex within distance t has color t.
    for t in range(1, min(k - 1, ALOD_MAX_COLOR) + 1):
        for v in range(n):
            cl = [x(v, s) for s in range(1, t + 1)]
            cl += [x(u, t) for u, d in dist[v].items() if 1 <= d <= t]
            clauses.append(cl)

    # Lex-leader symmetry breaking over verified automorphisms, one shared order:
    # colors k..1, vertices row-major; assignment must be >=_lex its image.
    for p in _automorphisms(rows, cols, edges):
        inv = all(p[p[v]] == v for v in range(n))
        pairs = []
        for t in range(k, 0, -1):
            for v in range(n):
                w = p[v]
                if w == v or (inv and w < v):
                    continue
                pairs.append((x(v, t), x(w, t)))
        if pairs:
            _lex_geq(pairs, clauses, new_var)

    return nvars, clauses, var_map


if __name__ == "__main__":
    for rows, cols, k in [(1, 1, 1), (1, 5, 3), (4, 4, 5), (6, 7, 6)]:
        nv, cls, vm = generate_cnf("hex_pack", {"rows": rows, "cols": cols}, k)
        print(f"{rows}x{cols} k={k}: nvars={nv} clauses={len(cls)} mapped={len(vm)}")
