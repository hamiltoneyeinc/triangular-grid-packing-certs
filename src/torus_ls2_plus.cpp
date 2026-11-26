// torus_ls2_plus.cpp: Exact fast O(1) bad_list engine of torus_ls2.cpp + clean wall-clock
// exit (max_sec) + delta*64+th[c] safe scoring + 2-move ejection chain when total_conf <= 6.
// Usage: torus_ls2_plus <a> <s> <b> <seed> <max_steps> <max_sec> <out_json> <th1> ... <thK>
#include <algorithm>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <random>
#include <string>
#include <vector>

static inline int tri_dist(int dx, int dy) {
    int a = std::abs(dx), b = std::abs(dy), c = std::abs(dx + dy);
    return std::max(a, std::max(b, c));
}

static inline int floordiv(int x, int b) {
    int q = x / b;
    int r = x % b;
    if (r < 0) q -= 1;
    return q;
}

struct Torus {
    int a, s, b, n, lambda1;
    std::vector<int> vx, vy;

    Torus(int a_, int s_, int b_) : a(a_), s(((s_ % a_) + a_) % a_), b(b_), n(a_ * b_) {
        vx.resize(n);
        vy.resize(n);
        for (int y = 0; y < b; ++y)
            for (int x = 0; x < a; ++x) {
                int id = y * a + x;
                vx[id] = x;
                vy[id] = y;
            }
        lambda1 = compute_lambda1();
    }

    inline int reduce_id(int x, int y) const {
        int q = floordiv(y, b);
        int ry = y - q * b;
        int rx = (x - q * s) % a;
        if (rx < 0) rx += a;
        return ry * a + rx;
    }

    int compute_lambda1() const {
        int best = std::min(tri_dist(a, 0), std::min(tri_dist(s, b), tri_dist(s - a, b)));
        int max_c2 = best / b + 1;
        for (int c2 = -max_c2; c2 <= max_c2; ++c2) {
            int y = c2 * b;
            if (std::abs(y) > best) continue;
            int lo_c1 = floordiv(-best - c2 * s, a) - 1;
            int hi_c1 = floordiv(best - c2 * s, a) + 1;
            for (int c1 = lo_c1; c1 <= hi_c1; ++c1) {
                if (c1 == 0 && c2 == 0) continue;
                int d = tri_dist(c1 * a + c2 * s, y);
                if (d < best) best = d;
            }
        }
        return best;
    }

    int dist_to_origin(int id) const {
        int dx0 = vx[id], dy0 = vy[id];
        int best = tri_dist(dx0, dy0);
        for (int c2 = -1; c2 <= 1; ++c2) {
            int y = dy0 + c2 * b;
            int c1_near = (int)std::llround((double)(-dx0 - c2 * s) / a);
            for (int c1 = c1_near - 1; c1 <= c1_near + 1; ++c1) {
                int d = tri_dist(dx0 + c1 * a + c2 * s, y);
                if (d < best) best = d;
            }
        }
        int max_c2 = (best + std::abs(dy0)) / b + 1;
        for (int c2 = -max_c2; c2 <= max_c2; ++c2) {
            int y = dy0 + c2 * b;
            if (std::abs(y) > best) continue;
            int lo_c1 = floordiv(-best - dx0 - c2 * s, a) - 1;
            int hi_c1 = floordiv(best - dx0 - c2 * s, a) + 1;
            for (int c1 = lo_c1; c1 <= hi_c1; ++c1) {
                int d = tri_dist(dx0 + c1 * a + c2 * s, y);
                if (d < best) best = d;
            }
        }
        return best;
    }
};

int main(int argc, char** argv) {
    if (argc < 9) {
        std::cerr << "Usage: torus_ls2_plus a s b seed max_steps max_sec out_json th1 [th2 ...]\n";
        return 2;
    }
    int a = std::stoi(argv[1]);
    int s = std::stoi(argv[2]);
    int b = std::stoi(argv[3]);
    uint64_t seed = std::stoull(argv[4]);
    int64_t max_steps = std::stoll(argv[5]);
    double max_sec = std::stod(argv[6]);
    std::string out_json = argv[7];
    std::vector<int> th;
    for (int i = 8; i < argc; ++i) th.push_back(std::stoi(argv[i]));
    int K = (int)th.size();
    auto t_start = std::chrono::steady_clock::now();

    Torus tor(a, s, b);
    int N = tor.n;
    for (int c = 0; c < K; ++c) {
        if (th[c] >= tor.lambda1) {
            std::cerr << "INFEASIBLE_LAMBDA1\n";
            return 3;
        }
    }

    std::vector<int> d0(N);
    for (int i = 0; i < N; ++i) d0[i] = tor.dist_to_origin(i);

    int max_th = *std::max_element(th.begin(), th.end());
    std::vector<std::vector<std::vector<int>>> adj_by_th(max_th + 1);
    for (int t = 1; t <= max_th; ++t) {
        std::vector<std::pair<int, int>> offs;
        for (int i = 1; i < N; ++i) {
            if (d0[i] <= t) offs.push_back({tor.vx[i], tor.vy[i]});
        }
        adj_by_th[t].resize(N);
        for (int v = 0; v < N; ++v) {
            auto& nb = adj_by_th[t][v];
            nb.reserve(offs.size());
            int ux = tor.vx[v], uy = tor.vy[v];
            for (auto [ox, oy] : offs) {
                nb.push_back(tor.reduce_id(ux + ox, uy + oy));
            }
        }
    }

    std::mt19937_64 rng(seed);
    std::vector<int> col(N, 0);
    std::vector<int> conf(N * K, 0);

    // Exact torus_ls2 Pass 1 + Pass 2 greedy lowest-color-first initialization
    std::vector<int> order(N);
    for (int i = 0; i < N; ++i) order[i] = i;
    std::vector<uint8_t> assigned(N, 0);
    for (int c = 0; c < K; ++c) {
        std::shuffle(order.begin(), order.end(), rng);
        for (int v : order) {
            if (!assigned[v] && conf[v * K + c] == 0) {
                col[v] = c;
                assigned[v] = 1;
                for (int u : adj_by_th[th[c]][v]) conf[u * K + c] += 1;
            }
        }
    }
    for (int v : order) {
        if (assigned[v]) continue;
        int best_c = K - 1, best_val = 1e9;
        for (int c = 0; c < K; ++c) {
            if (conf[v * K + c] < best_val) {
                best_val = conf[v * K + c];
                best_c = c;
            }
        }
        col[v] = best_c;
        assigned[v] = 1;
        for (int u : adj_by_th[th[best_c]][v]) conf[u * K + best_c] += 1;
    }

    int total_conf = 0;
    std::vector<int> bad_list;
    std::vector<int> bad_pos(N, -1);
    auto set_bad = [&](int v, bool is_bad) {
        if (is_bad && bad_pos[v] == -1) {
            bad_pos[v] = (int)bad_list.size();
            bad_list.push_back(v);
        } else if (!is_bad && bad_pos[v] != -1) {
            int idx = bad_pos[v];
            int last = bad_list.back();
            bad_list[idx] = last;
            bad_pos[last] = idx;
            bad_list.pop_back();
            bad_pos[v] = -1;
        }
    };

    for (int v = 0; v < N; ++v) {
        int cv = conf[v * K + col[v]];
        total_conf += cv;
        if (cv > 0) set_bad(v, true);
    }
    total_conf /= 2;

    std::vector<int> best_col = col;
    int best_conf = total_conf;
    std::vector<int64_t> tabu(N * K, 0);
    int64_t last_improve = 0;

    auto apply_move = [&](int v, int old_c, int new_c) {
        int delta = conf[v * K + new_c] - conf[v * K + old_c];
        total_conf += delta;
        col[v] = new_c;
        for (int u : adj_by_th[th[old_c]][v]) {
            conf[u * K + old_c] -= 1;
            if (col[u] == old_c && conf[u * K + old_c] == 0) set_bad(u, false);
        }
        for (int u : adj_by_th[th[new_c]][v]) {
            conf[u * K + new_c] += 1;
            if (col[u] == new_c) set_bad(u, true);
        }
        set_bad(v, conf[v * K + new_c] > 0);
    };

    int64_t steps_run = 0;
    for (int64_t step = 1; step <= max_steps && total_conf > 0; ++step) {
        steps_run = step;
        if ((step & 8191) == 0) {
            double el = std::chrono::duration<double>(std::chrono::steady_clock::now() - t_start).count();
            if (el >= max_sec) break;
        }
        int nb = (int)bad_list.size();
        int best_v = -1, best_c = -1, best_score = 1e9;
        int ties = 0;

        // 1-step greedy color-lowering to compress dense colors and free high-color capacity
        if ((step & 63) == 0 && total_conf <= 12) {
            int rv = (int)(rng() % N);
            int oc = col[rv];
            for (int c = 0; c < oc; ++c) {
                if (conf[rv * K + c] == 0 && tabu[rv * K + c] <= step) {
                    apply_move(rv, oc, c);
                    tabu[rv * K + oc] = step + 5;
                    break;
                }
            }
            if (total_conf == 0) { best_conf = 0; best_col = col; break; }
            nb = (int)bad_list.size();
        }

        // Exact 2-move ejection chain when total_conf <= 6 (breaks 1-2 conflict traps!)
        if (total_conf <= 6 && (step & 15) == 0) {
            bool improved = false;
            for (int bi = 0; bi < nb && !improved; ++bi) {
                int u = bad_list[bi];
                int oc = col[u];
                int cur_c = conf[u * K + oc];
                for (int c2 = 0; c2 < K && !improved; ++c2) {
                    if (c2 == oc) continue;
                    int blk_cnt = conf[u * K + c2];
                    if (blk_cnt == 0) {
                        apply_move(u, oc, c2);
                        improved = true;
                        break;
                    }
                    if (blk_cnt == 1) {
                        int blk = -1;
                        for (int w : adj_by_th[th[c2]][u]) {
                            if (col[w] == c2) { blk = w; break; }
                        }
                        if (blk >= 0) {
                            apply_move(u, oc, c2);
                            int best_w_c = -1, best_w_v = cur_c;
                            for (int c3 = 0; c3 < K; ++c3) {
                                if (c3 == c2) continue;
                                int wc = conf[blk * K + c3];
                                if (wc < best_w_v) {
                                    best_w_v = wc;
                                    best_w_c = c3;
                                    if (wc == 0) break;
                                }
                            }
                            if (best_w_c >= 0) {
                                apply_move(blk, c2, best_w_c);
                                improved = true;
                                break;
                            } else {
                                apply_move(u, c2, oc);
                            }
                        }
                    }
                }
            }
            if (improved) {
                if (total_conf < best_conf) {
                    best_conf = total_conf;
                    best_col = col;
                    last_improve = step;
                }
                continue;
            }
        }

        // Standard fast TabuCol scan over up to 32 conflicting vertices
        int scan_n = std::min(nb, 32);
        for (int s_i = 0; s_i < scan_n; ++s_i) {
            int v = (scan_n == nb) ? bad_list[s_i] : bad_list[rng() % nb];
            int old_c = col[v];
            int cur_c_conf = conf[v * K + old_c];
            const int* row = &conf[v * K];
            const int64_t* trow = &tabu[v * K];
            for (int c = 0; c < K; ++c) {
                if (c == old_c) continue;
                int delta = row[c] - cur_c_conf;
                bool is_tabu = (trow[c] > step) && (total_conf + delta >= best_conf);
                if (is_tabu) continue;
                int score = delta * 64 + th[c];
                if (score < best_score) {
                    best_score = score;
                    best_v = v;
                    best_c = c;
                    ties = 1;
                } else if (score == best_score) {
                    ++ties;
                    if (rng() % ties == 0) {
                        best_v = v;
                        best_c = c;
                    }
                }
            }
        }

        // 2-vertex swap when total_conf <= 8
        if (best_v != -1 && (best_score >= 0) && total_conf <= 8 && (step & 7) == 0) {
            int v1 = bad_list[rng() % nb];
            int c1 = col[v1];
            const auto& nbs = adj_by_th[std::min(2, max_th)][v1];
            int best_v2 = -1, best_swap_delta = 0;
            for (int v2 : nbs) {
                int c2 = col[v2];
                if (c2 == c1) continue;
                if (conf[v1 * K + c2] + conf[v2 * K + c1] <= conf[v1 * K + c1] + conf[v2 * K + c2] + 1) {
                    int before = total_conf;
                    apply_move(v1, c1, c2);
                    apply_move(v2, c2, c1);
                    int sd = total_conf - before;
                    if (sd < best_swap_delta) {
                        best_swap_delta = sd;
                        best_v2 = v2;
                    }
                    apply_move(v2, c1, c2);
                    apply_move(v1, c2, c1);
                    if (best_swap_delta < 0) break;
                }
            }
            if (best_v2 != -1) {
                int c2 = col[best_v2];
                apply_move(v1, c1, c2);
                apply_move(best_v2, c2, c1);
                tabu[v1 * K + c1] = step + 10;
                tabu[best_v2 * K + c2] = step + 10;
                if (total_conf < best_conf) {
                    best_conf = total_conf;
                    best_col = col;
                    last_improve = step;
                }
                continue;
            }
        }

        if (best_v == -1) {
            best_v = bad_list[rng() % nb];
            best_c = rng() % (K - 1);
            if (best_c >= col[best_v]) ++best_c;
        }

        int old_c = col[best_v];
        apply_move(best_v, old_c, best_c);
        int tenure = 8 + (int)(0.7 * bad_list.size()) + (int)(rng() % 12);
        tabu[best_v * K + old_c] = step + tenure;

        if (total_conf < best_conf) {
            best_conf = total_conf;
            best_col = col;
            last_improve = step;
        } else if (step - last_improve > 150000) {
            int center = bad_list[rng() % bad_list.size()];
            const auto& ball = adj_by_th[std::min(3, max_th)][center];
            for (int k_i = 0; k_i < 10 && !ball.empty(); ++k_i) {
                int pv = ball[rng() % ball.size()];
                int pc = rng() % (K - 1);
                if (pc >= col[pv]) ++pc;
                apply_move(pv, col[pv], pc);
            }
            last_improve = step;
        }
    }

    std::ofstream out(out_json);
    out << "{\"a\":" << a << ",\"s\":" << tor.s << ",\"b\":" << b
        << ",\"N\":" << N << ",\"lambda1\":" << tor.lambda1
        << ",\"k\":" << K << ",\"conflicts\":" << best_conf << ",\"steps\":" << steps_run
        << ",\"coloring\":[";
    for (int i = 0; i < N; ++i) {
        if (i) out << ",";
        out << "[" << tor.vx[i] << "," << tor.vy[i] << "," << (best_col[i] + 1) << "]";
    }
    out << "]}\n";

    if (best_conf == 0) {
        std::cout << "FOUND_ZERO_CONFLICT N=" << N << " l1=" << tor.lambda1
                  << " k=" << K << " seed=" << seed << " steps=" << steps_run << "\n";
        return 0;
    }
    std::cout << "BEST_CONF=" << best_conf << " N=" << N << " l1=" << tor.lambda1
              << " k=" << K << " seed=" << seed << " steps=" << steps_run << "\n";
    return 1;
}
