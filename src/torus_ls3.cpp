// torus_ls3.cpp: Upgraded incremental Tabu + 2-Step Ejection Chain + Plateau Kick
// for periodic packing / 2-quasi-packing / (d,n)-packing colorings of T/Lambda.
// Specifically engineered to break `conflicts = 1..4` plateaus on N=200..900 tori!
#include <algorithm>
#include <chrono>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <random>
#include <vector>

using namespace std;

static inline int tri_dist(int dx, int dy) {
    int a = abs(dx), b = abs(dy), c = abs(dx + dy);
    return max(a, max(b, c));
}

static inline void reduce_pt(int x, int y, int a, int s, int b, int &rx, int &ry) {
    int q = (y >= 0) ? (y / b) : -((-y + b - 1) / b);
    ry = y - q * b;
    int t = x - q * s;
    rx = ((t % a) + a) % a;
}

int main(int argc, char **argv) {
    if (argc < 9) {
        cerr << "Usage: torus_ls3 a s b seed max_steps max_sec out_json th_1 th_2 ... th_k\n";
        return 2;
    }
    int a = atoi(argv[1]), s = atoi(argv[2]), b = atoi(argv[3]);
    uint64_t seed = strtoull(argv[4], nullptr, 10);
    int64_t max_steps = strtoll(argv[5], nullptr, 10);
    double max_sec = atof(argv[6]);
    string out_json = argv[7];
    int k = argc - 8;
    vector<int> th(k + 1, 0);
    for (int c = 1; c <= k; ++c) th[c] = atoi(argv[7 + c]);
    auto t_start = chrono::steady_clock::now();
    s = ((s % a) + a) % a;
    int N = a * b;

    // Exact lambda1
    int lam1 = min(tri_dist(a, 0), min(tri_dist(s, b), tri_dist(s - a, b)));
    int mc2 = lam1 / b + 1;
    for (int c2 = -mc2; c2 <= mc2; ++c2) {
        int y = c2 * b;
        if (abs(y) > lam1) continue;
        int lo = (-lam1 - c2 * s) / a - 2, hi = (lam1 - c2 * s) / a + 2;
        for (int c1 = lo; c1 <= hi; ++c1) {
            if (c1 == 0 && c2 == 0) continue;
            int d = tri_dist(c1 * a + c2 * s, y);
            if (d < lam1) lam1 = d;
        }
    }

    vector<int> usable;
    for (int c = 1; c <= k; ++c) if (th[c] < lam1) usable.push_back(c);
    int U = (int)usable.size();
    if (U == 0) return 1;

    // Precompute neighbor lists for each distinct threshold value
    int max_th = 0;
    for (int c : usable) max_th = max(max_th, th[c]);
    vector<vector<vector<int>>> adj_by_th(max_th + 1);
    for (int t = 1; t <= max_th; ++t) {
        bool needed = false;
        for (int c : usable) if (th[c] == t) needed = true;
        if (!needed && t != 2) continue;
        adj_by_th[t].resize(N);
        vector<pair<int, int>> offs;
        for (int dx = -t; dx <= t; ++dx)
            for (int dy = -t; dy <= t; ++dy) {
                if (dx == 0 && dy == 0) continue;
                if (tri_dist(dx, dy) <= t) offs.push_back({dx, dy});
            }
        for (int vy = 0; vy < b; ++vy) {
            for (int vx = 0; vx < a; ++vx) {
                int u = vy * a + vx;
                vector<int> nbs;
                for (auto [dx, dy] : offs) {
                    int rx, ry;
                    reduce_pt(vx + dx, vy + dy, a, s, b, rx, ry);
                    int v = ry * a + rx;
                    if (v != u) nbs.push_back(v);
                }
                sort(nbs.begin(), nbs.end());
                nbs.erase(unique(nbs.begin(), nbs.end()), nbs.end());
                adj_by_th[t][u] = move(nbs);
            }
        }
    }

    mt19937_64 rng(seed);
    vector<int> col(N, 0);                 // index in 0..U-1
    vector<int> cnt(N * U, 0);             // cnt[u*U + ci] = # neighbors of u in adj[th[ci]] having color ci
    int conflicts = 0;

    auto set_col = [&](int u, int nci) {
        int oci = col[u];
        if (oci == nci) return;
        conflicts += cnt[u * U + nci] - cnt[u * U + oci];
        for (int v : adj_by_th[th[usable[oci]]][u]) cnt[v * U + oci]--;
        for (int v : adj_by_th[th[usable[nci]]][u]) cnt[v * U + nci]++;
        col[u] = nci;
    };

    // Greedy lowest-color-first randomized initialization
    vector<int> perm(N);
    for (int i = 0; i < N; ++i) perm[i] = i;
    shuffle(perm.begin(), perm.end(), rng);
    vector<int> init_assigned(N, -1);
    for (int ci = 0; ci < U; ++ci) {
        const auto &adj = adj_by_th[th[usable[ci]]];
        for (int u : perm) {
            if (init_assigned[u] != -1) continue;
            bool ok = true;
            for (int v : adj[u]) if (init_assigned[v] == ci) { ok = false; break; }
            if (ok) init_assigned[u] = ci;
        }
    }
    for (int u = 0; u < N; ++u) col[u] = (init_assigned[u] >= 0) ? init_assigned[u] : (rng() % U);
    for (int u = 0; u < N; ++u) {
        int ci = col[u];
        for (int v : adj_by_th[th[usable[ci]]][u]) cnt[v * U + ci]++;
    }
    long long c2_sum = 0;
    for (int u = 0; u < N; ++u) c2_sum += cnt[u * U + col[u]];
    conflicts = (int)(c2_sum / 2);

    int best_conf = conflicts;
    vector<int> best_col = col;
    vector<int64_t> tabu(N * U, 0);
    vector<int> bad;
    bad.reserve(N);
    int64_t last_improve = 0;

    for (int64_t step = 1; step <= max_steps && best_conf > 0; ++step) {
        if ((step & 4095) == 0) {
            double el = chrono::duration<double>(chrono::steady_clock::now() - t_start).count();
            if (el >= max_sec) break;
        }
        bad.clear();
        for (int u = 0; u < N; ++u) if (cnt[u * U + col[u]] > 0) bad.push_back(u);
        if (bad.empty()) { best_conf = 0; best_col = col; break; }

        // 1. Ejection-chain exact 2-move repair whenever conflicts <= 6!
        if (conflicts <= 6 && (step & 31) == 0) {
            bool improved = false;
            for (int u : bad) {
                int oci = col[u];
                int cur_c = cnt[u * U + oci];
                for (int c2 = 0; c2 < U && !improved; ++c2) {
                    if (c2 == oci) continue;
                    int c2_blk = cnt[u * U + c2];
                    if (c2_blk == 0) {
                        set_col(u, c2);
                        improved = true;
                        break;
                    }
                    if (c2_blk == 1) {
                        // Find the unique blocker v of c2 in adj[th[c2]][u]
                        int blk = -1;
                        for (int v : adj_by_th[th[usable[c2]]][u]) {
                            if (col[v] == c2) { blk = v; break; }
                        }
                        if (blk >= 0) {
                            // Tentatively move u -> c2, then check if blk has a color with < cur_c conflicts!
                            set_col(u, c2);
                            int best_v_c = -1, best_v_cnt = cur_c;
                            for (int c3 = 0; c3 < U; ++c3) {
                                if (c3 == c2) continue;
                                int vc = cnt[blk * U + c3];
                                if (vc < best_v_cnt) {
                                    best_v_cnt = vc;
                                    best_v_c = c3;
                                    if (vc == 0) break;
                                }
                            }
                            if (best_v_c >= 0) {
                                set_col(blk, best_v_c);
                                improved = true;
                                break;
                            } else {
                                set_col(u, oci); // undo
                            }
                        }
                    }
                }
                if (improved) break;
            }
            if (improved) {
                if (conflicts < best_conf) {
                    best_conf = conflicts;
                    best_col = col;
                    last_improve = step;
                }
                continue;
            }
        }

        // 2. Plateau basin-escape kick if stuck for 200k steps
        if (step - last_improve > 200000) {
            // Restore best_col and apply a targeted radius-2 perturbation around a random bad vertex!
            for (int u = 0; u < N; ++u) set_col(u, best_col[u]);
            bad.clear();
            for (int u = 0; u < N; ++u) if (cnt[u * U + col[u]] > 0) bad.push_back(u);
            if (!bad.empty()) {
                int center = bad[rng() % bad.size()];
                const auto &ball = adj_by_th[min(max_th, 2)][center];
                vector<int> patch = ball;
                patch.push_back(center);
                for (int v : patch) {
                    // Pick a random low-conflict alternative color
                    int best_c = rng() % U, bc = 999;
                    for (int t = 0; t < 6; ++t) {
                        int c = rng() % U;
                        if (c != col[v] && cnt[v * U + c] < bc) { bc = cnt[v * U + c]; best_c = c; }
                    }
                    set_col(v, best_c);
                    tabu[v * U + best_c] = step + 10;
                }
            }
            last_improve = step;
            continue;
        }

        // 3. Standard incremental TabuCol with low-color tie-breaking & aspiration
        int best_u = -1, best_nc = -1;
        int best_score = 1e9;
        int n_ties = 0;
        for (int u : bad) {
            int oci = col[u];
            int oc = cnt[u * U + oci];
            for (int nci = 0; nci < U; ++nci) {
                if (nci == oci) continue;
                int delta = cnt[u * U + nci] - oc;
                int new_conf = conflicts + delta;
                bool is_tabu = (tabu[u * U + nci] > step);
                if (is_tabu && new_conf >= best_conf) continue;
                int score = delta * 32 + (nci - oci); // gentle low-color preference on ties
                if (score < best_score) {
                    best_score = score;
                    best_u = u;
                    best_nc = nci;
                    n_ties = 1;
                } else if (score == best_score) {
                    n_ties++;
                    if ((int)(rng() % n_ties) == 0) {
                        best_u = u;
                        best_nc = nci;
                    }
                }
            }
        }
        if (best_u < 0) {
            best_u = bad[rng() % bad.size()];
            best_nc = rng() % U;
            if (best_nc == col[best_u]) best_nc = (best_nc + 1) % U;
        }
        int oci = col[best_u];
        int tenure = 7 + (int)(conflicts * 0.6) + (int)(rng() % 10);
        tabu[best_u * U + oci] = step + tenure;
        set_col(best_u, best_nc);

        if (conflicts < best_conf) {
            best_conf = conflicts;
            best_col = col;
            last_improve = step;
        }

        // 4. Periodic greedy color-lowering pass to free high-color capacity
        if ((step & 65535) == 0) {
            for (int u = 0; u < N; ++u) {
                int oci2 = col[u];
                if (cnt[u * U + oci2] == 0 && oci2 > 0) {
                    for (int lc = 0; lc < oci2; ++lc) {
                        if (cnt[u * U + lc] == 0) { set_col(u, lc); break; }
                    }
                }
            }
        }
    }

    ofstream out(out_json);
    out << "{\"a\":" << a << ",\"s\":" << s << ",\"b\":" << b
        << ",\"N\":" << N << ",\"lambda1\":" << lam1 << ",\"k\":" << k
        << ",\"conflicts\":" << best_conf << ",\"coloring\":[";
    for (int u = 0; u < N; ++u) {
        if (u) out << ",";
        out << "[" << (u % a) << "," << (u / a) << "," << usable[best_col[u]] << "]";
    }
    out << "]}\n";
    printf("LS3_DONE conf=%d N=%d lam1=%d k=%d\n", best_conf, N, lam1, k);
    return (best_conf == 0) ? 0 : 1;
}
