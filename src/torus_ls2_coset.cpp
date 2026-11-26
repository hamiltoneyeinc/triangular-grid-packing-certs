// torus_ls2_coset.cpp: Fast O(1) bad_list TabuCol + 2-move ejection chain with exact
// algebraic coset reduction:
//   - "free":     full N-vertex torus
//   - "s2_coset": fixes c=1,2 to two L_1 cosets ((x+2y)%3 in {1,2}), searches ONLY M=N/3
//                 active vertices with colors 3..K (~10x speedup for S_2!)
//   - "l2_ap":    fixes c=1,2,3 to three AP L_2 cosets {0,1,2} mod 7, searches M=4N/7
//   - "l2_fano":  fixes c=1,2,3 to three Fano L_2 cosets {0,1,3} mod 7, searches M=4N/7
// Always outputs the full N-vertex coloring for independent infinite-lift verification.
// Usage: torus_ls2_coset <a> <s> <b> <mode> <seed> <max_steps> <max_sec> <out_json> <th1> ... <thK>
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
    if (argc < 10) {
        std::cerr << "Usage: torus_ls2_coset a s b mode seed max_steps max_sec out_json th1 [th2 ...]\n";
        return 2;
    }
    int a = std::stoi(argv[1]);
    int s = std::stoi(argv[2]);
    int b = std::stoi(argv[3]);
    std::string mode = argv[4];
    uint64_t seed = std::stoull(argv[5]);
    int64_t max_steps = std::stoll(argv[6]);
    double max_sec = std::stod(argv[7]);
    std::string out_json = argv[8];
    std::vector<int> full_th;
    for (int i = 9; i < argc; ++i) full_th.push_back(std::stoi(argv[i]));
    int full_K = (int)full_th.size();
    auto t_start = std::chrono::steady_clock::now();

    Torus tor(a, s, b);
    int N = tor.n;
    for (int c = 0; c < full_K; ++c) {
        if (full_th[c] >= tor.lambda1) {
            std::cerr << "INFEASIBLE_LAMBDA1\n";
            return 3;
        }
    }

    // Partition vertices into fixed cosets and active vertices
    std::vector<int> fixed_col(N, -1); // 0-indexed full color if fixed, else -1
    int c_off = 0;
    if (mode == "s2_coset") {
        if (a % 3 != 0 || (tor.s + 2 * b) % 3 != 0 || full_K < 3 || full_th[0] != 1 || full_th[1] != 1) {
            std::cerr << "INVALID_S2_COSET_LATTICE\n";
            return 4;
        }
        c_off = 2;
        for (int i = 0; i < N; ++i) {
            int r = (tor.vx[i] + 2 * tor.vy[i]) % 3;
            if (r == 1) fixed_col[i] = 0;
            else if (r == 2) fixed_col[i] = 1;
        }
    } else if (mode == "s2_coset4") {
        if (a % 6 != 0 || tor.s % 2 != 0 || b % 2 != 0 || (tor.s + 2 * b) % 3 != 0
            || full_K < 5 || full_th[0] != 1 || full_th[1] != 1 || full_th[2] != 2 || full_th[3] != 3) {
            std::cerr << "INVALID_S2_COSET4_LATTICE\n";
            return 4;
        }
        c_off = 4;
        for (int i = 0; i < N; ++i) {
            int r = (tor.vx[i] + 2 * tor.vy[i]) % 3;
            if (r == 1) fixed_col[i] = 0;
            else if (r == 2) fixed_col[i] = 1;
            else if ((tor.vy[i] & 1) == 0) {
                fixed_col[i] = ((tor.vx[i] & 1) == 0) ? 2 : 3;
            }
        }
    } else if (mode == "l2_ap" || mode == "l2_fano") {
        int cf = -1;
        if (a % 7 == 0) {
            if ((tor.s + 3 * b) % 7 == 0) cf = 3;
            else if ((tor.s + 5 * b) % 7 == 0) cf = 5;
        }
        if (cf < 0 || full_K < 4 || full_th[0] != 2 || full_th[1] != 2 || full_th[2] != 2) {
            std::cerr << "INVALID_L2_COSET_LATTICE\n";
            return 4;
        }
        c_off = 3;
        int c0 = 0, c1 = 1, c2 = (mode == "l2_ap") ? 2 : 3;
        for (int i = 0; i < N; ++i) {
            int r = (tor.vx[i] + cf * tor.vy[i]) % 7;
            if (r == c0) fixed_col[i] = 0;
            else if (r == c1) fixed_col[i] = 1;
            else if (r == c2) fixed_col[i] = 2;
        }
    } else if (mode != "free") {
        std::cerr << "UNKNOWN_MODE\n";
        return 4;
    }

    std::vector<int> active_idx(N, -1);
    std::vector<int> full_of;
    full_of.reserve(N);
    for (int i = 0; i < N; ++i) {
        if (fixed_col[i] < 0) {
            active_idx[i] = (int)full_of.size();
            full_of.push_back(i);
        }
    }
    int M = (int)full_of.size();
    int K = full_K - c_off;
    std::vector<int> th(full_th.begin() + c_off, full_th.end());

    std::vector<int> d0(N);
    for (int i = 0; i < N; ++i) d0[i] = tor.dist_to_origin(i);

    int max_th = *std::max_element(th.begin(), th.end());
    int build_max = std::max(max_th, 8);
    std::vector<std::vector<std::vector<int>>> adj_by_th(build_max + 1);
    for (int t = 1; t <= build_max; ++t) {
        std::vector<std::pair<int, int>> offs;
        for (int i = 1; i < N; ++i) {
            if (d0[i] <= t) offs.push_back({tor.vx[i], tor.vy[i]});
        }
        adj_by_th[t].resize(M);
        for (int av = 0; av < M; ++av) {
            auto& nb = adj_by_th[t][av];
            int fv = full_of[av];
            int ux = tor.vx[fv], uy = tor.vy[fv];
            for (auto [ox, oy] : offs) {
                int fw = tor.reduce_id(ux + ox, uy + oy);
                int aw = active_idx[fw];
                if (aw >= 0) nb.push_back(aw);
            }
        }
    }

    std::mt19937_64 rng(seed);
    std::vector<int> col(M, 0);
    std::vector<int> conf(M * K, 0);
    std::vector<int> order(M);
    for (int i = 0; i < M; ++i) order[i] = i;
    int total_conf = 0;
    std::vector<int> bad_list;
    std::vector<int> bad_pos(M, -1);
    std::vector<int64_t> tabu(M * K, 0);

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

    auto greedy_init = [&]() {
        std::fill(conf.begin(), conf.end(), 0);
        std::fill(tabu.begin(), tabu.end(), 0);
        bad_list.clear();
        std::fill(bad_pos.begin(), bad_pos.end(), -1);
        std::vector<uint8_t> assigned(M, 0);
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
        total_conf = 0;
        for (int v = 0; v < M; ++v) {
            int cv = conf[v * K + col[v]];
            total_conf += cv;
            if (cv > 0) set_bad(v, true);
        }
        total_conf /= 2;
    };

    greedy_init();
    std::vector<int> best_col = col;
    int best_conf = total_conf;
    int run_best_conf = total_conf;
    int64_t last_improve = 0;
    int64_t last_run_improve = 0;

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

    int swap_rad = (mode == "s2_coset4") ? std::min(6, build_max) : std::min(4, build_max);
    int pert_rad = (mode == "s2_coset4") ? std::min(8, build_max) : std::min(5, build_max);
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
            int rv = (int)(rng() % M);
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

        // Exact 2-move ejection chain when total_conf <= 6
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

        // Fast TabuCol scan over up to 32 conflicting vertices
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
            const auto& nbs = adj_by_th[swap_rad][v1];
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
        }
        if (total_conf < run_best_conf) {
            run_best_conf = total_conf;
            last_run_improve = step;
        } else if (step - last_run_improve > 5000000) {
            // Escape deep local basin with a fresh randomized greedy restart
            greedy_init();
            run_best_conf = total_conf;
            last_run_improve = step;
            last_improve = step;
            if (total_conf < best_conf) {
                best_conf = total_conf;
                best_col = col;
            }
        } else if (step - last_improve > 150000) {
            int center = bad_list[rng() % bad_list.size()];
            const auto& ball = adj_by_th[pert_rad][center];
            for (int k_i = 0; k_i < 12 && !ball.empty(); ++k_i) {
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
        << ",\"N\":" << N << ",\"M\":" << M << ",\"mode\":\"" << mode << "\""
        << ",\"lambda1\":" << tor.lambda1
        << ",\"k\":" << full_K << ",\"conflicts\":" << best_conf << ",\"steps\":" << steps_run
        << ",\"coloring\":[";
    for (int i = 0; i < N; ++i) {
        if (i) out << ",";
        int fc = (fixed_col[i] >= 0) ? (fixed_col[i] + 1) : (best_col[active_idx[i]] + c_off + 1);
        out << "[" << tor.vx[i] << "," << tor.vy[i] << "," << fc << "]";
    }
    out << "]}\n";

    if (best_conf == 0) {
        std::cout << "FOUND_ZERO_CONFLICT N=" << N << " M=" << M << " mode=" << mode
                  << " l1=" << tor.lambda1 << " k=" << full_K << " seed=" << seed
                  << " steps=" << steps_run << "\n";
        return 0;
    }
    std::cout << "BEST_CONF=" << best_conf << " N=" << N << " M=" << M << " mode=" << mode
              << " l1=" << tor.lambda1 << " k=" << full_K << " seed=" << seed
              << " steps=" << steps_run << "\n";
    return 1;
}
