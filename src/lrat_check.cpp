// Independent, zero-dependency ASCII LRAT proof checker (RUP + RAT).
// Usage: lrat-check <formula.cnf> <proof.lrat>
// Exits 0 iff the empty clause is validly derived from formula.cnf.
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <sstream>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

struct Clause {
    std::vector<int> lits;
    bool alive = true;
};

static inline int lit_idx(int lit) {
    return (lit > 0) ? (2 * lit) : (2 * (-lit) + 1);
}

static bool parse_cnf(const std::string& path,
                      std::unordered_map<int64_t, Clause>& clauses,
                      int& max_var) {
    std::ifstream in(path);
    if (!in) return false;
    std::string line;
    int64_t cid = 0;
    std::vector<int> cur;
    bool saw_header = false;
    while (std::getline(in, line)) {
        if (line.empty() || line[0] == 'c') continue;
        if (line[0] == 'p') {
            std::istringstream ss(line);
            std::string p, fmt;
            int nv = 0, nc = 0;
            if (!(ss >> p >> fmt >> nv >> nc) || fmt != "cnf") return false;
            if (nv > max_var) max_var = nv;
            saw_header = true;
            continue;
        }
        std::istringstream ss(line);
        int x;
        while (ss >> x) {
            if (x == 0) {
                ++cid;
                clauses[cid] = Clause{cur, true};
                cur.clear();
            } else {
                int v = std::abs(x);
                if (v > max_var) max_var = v;
                cur.push_back(x);
            }
        }
    }
    if (!cur.empty()) return false;
    return saw_header;
}

class Checker {
public:
    std::unordered_map<int64_t, Clause> clauses;
    std::vector<uint8_t> val;  // 0=unassigned, 1=true
    std::vector<int> trail;
    int max_var = 0;

    void ensure_var(int v) {
        if (v > max_var) {
            max_var = v;
            val.resize(2 * (max_var + 2), 0);
        }
    }

    inline bool is_true(int lit) const {
        int idx = lit_idx(lit);
        return idx < (int)val.size() && val[idx] != 0;
    }

    inline bool is_false(int lit) const {
        return is_true(-lit);
    }

    bool assign_true(int lit) {
        ensure_var(std::abs(lit));
        if (is_false(lit)) return false;  // contradiction
        if (!is_true(lit)) {
            val[lit_idx(lit)] = 1;
            trail.push_back(lit);
        }
        return true;
    }

    void rollback(size_t mark) {
        while (trail.size() > mark) {
            int lit = trail.back();
            trail.pop_back();
            val[lit_idx(lit)] = 0;
        }
    }

    // Returns true iff conflict is reached via unit propagation on positive hints.
    bool propagate_hints(const std::vector<int64_t>& hints, size_t start, size_t end) {
        for (size_t i = start; i < end; ++i) {
            int64_t hid = hints[i];
            if (hid <= 0) return false;
            auto it = clauses.find(hid);
            if (it == clauses.end() || !it->second.alive) {
                std::cerr << "LRAT FAIL: hint clause " << hid << " missing/deleted\n";
                return false;
            }
            int unassigned_lit = 0;
            int unassigned_cnt = 0;
            bool satisfied = false;
            for (int lit : it->second.lits) {
                if (is_true(lit)) {
                    satisfied = true;
                    break;
                }
                if (!is_false(lit)) {
                    unassigned_lit = lit;
                    ++unassigned_cnt;
                    if (unassigned_cnt > 1) break;
                }
            }
            if (satisfied) {
                std::cerr << "LRAT FAIL: hint clause " << hid << " already satisfied\n";
                return false;
            }
            if (unassigned_cnt == 0) {
                return true;  // Conflict!
            }
            if (unassigned_cnt == 1) {
                assign_true(unassigned_lit);
            } else {
                std::cerr << "LRAT FAIL: hint clause " << hid << " not unit (" << unassigned_cnt << " open)\n";
                return false;
            }
        }
        return false;
    }

    bool verify_add(int64_t new_id, const std::vector<int>& lits, const std::vector<int64_t>& hints) {
        if (clauses.count(new_id)) {
            std::cerr << "LRAT FAIL: duplicate clause id " << new_id << "\n";
            return false;
        }
        size_t mark0 = trail.size();
        bool tautology = false;
        for (int lit : lits) {
            ensure_var(std::abs(lit));
            if (is_true(lit)) {
                tautology = true;
                break;
            }
            if (!is_false(lit)) {
                assign_true(-lit);
            }
        }
        if (tautology) {
            rollback(mark0);
            clauses[new_id] = Clause{lits, true};
            return true;
        }

        // Find first negative hint (separating RUP prefix from RAT resolvents).
        size_t first_neg = hints.size();
        for (size_t i = 0; i < hints.size(); ++i) {
            if (hints[i] < 0) {
                first_neg = i;
                break;
            }
        }

        bool conflict = propagate_hints(hints, 0, first_neg);
        if (conflict) {
            rollback(mark0);
            clauses[new_id] = Clause{lits, true};
            return true;
        }

        // If no negative hints and no RUP conflict -> failure.
        if (first_neg == hints.size()) {
            rollback(mark0);
            std::cerr << "LRAT FAIL: clause " << new_id << " RUP did not reach conflict\n";
            return false;
        }

        if (lits.empty()) {
            rollback(mark0);
            std::cerr << "LRAT FAIL: empty clause cannot use RAT\n";
            return false;
        }

        int pivot = lits[0];
        size_t mark_base = trail.size();
        std::unordered_set<int64_t> checked_resolvents;

        size_t i = first_neg;
        while (i < hints.size()) {
            int64_t rid = -hints[i];
            if (rid <= 0) {
                rollback(mark0);
                return false;
            }
            size_t j = i + 1;
            while (j < hints.size() && hints[j] > 0) ++j;

            auto it = clauses.find(rid);
            if (it == clauses.end() || !it->second.alive) {
                rollback(mark0);
                std::cerr << "LRAT FAIL: RAT resolvent " << rid << " missing/deleted\n";
                return false;
            }
            bool has_neg_pivot = false;
            bool res_conflict = false;
            for (int dlit : it->second.lits) {
                if (dlit == -pivot) {
                    has_neg_pivot = true;
                    continue;
                }
                if (is_true(dlit)) {
                    res_conflict = true;  // C v (D \ {-p}) is tautology or already falsified negation
                    break;
                }
                if (!is_false(dlit)) {
                    assign_true(-dlit);
                }
            }
            if (!has_neg_pivot) {
                rollback(mark0);
                std::cerr << "LRAT FAIL: RAT resolvent " << rid << " lacks -pivot " << -pivot << "\n";
                return false;
            }
            if (!res_conflict) {
                res_conflict = propagate_hints(hints, i + 1, j);
            }
            rollback(mark_base);
            if (!res_conflict) {
                rollback(mark0);
                std::cerr << "LRAT FAIL: RAT resolvent " << rid << " failed to conflict\n";
                return false;
            }
            checked_resolvents.insert(rid);
            i = j;
        }

        // Completeness: every live clause containing -pivot must be covered.
        for (const auto& kv : clauses) {
            if (!kv.second.alive) continue;
            for (int dlit : kv.second.lits) {
                if (dlit == -pivot) {
                    if (!checked_resolvents.count(kv.first)) {
                        rollback(mark0);
                        std::cerr << "LRAT FAIL: clause " << new_id
                                  << " missed live RAT candidate " << kv.first << "\n";
                        return false;
                    }
                    break;
                }
            }
        }

        rollback(mark0);
        clauses[new_id] = Clause{lits, true};
        return true;
    }
};

int main(int argc, char** argv) {
    if (argc != 3) {
        std::cerr << "Usage: lrat-check <formula.cnf> <proof.lrat>\n";
        return 2;
    }
    Checker chk;
    if (!parse_cnf(argv[1], chk.clauses, chk.max_var)) {
        std::cerr << "LRAT FAIL: cannot parse CNF " << argv[1] << "\n";
        return 2;
    }
    chk.val.assign(2 * (chk.max_var + 2), 0);

    std::ifstream pin(argv[2]);
    if (!pin) {
        std::cerr << "LRAT FAIL: cannot open proof " << argv[2] << "\n";
        return 2;
    }

    std::string line;
    int64_t steps = 0, dels = 0;
    bool derived_empty = false;
    while (std::getline(pin, line)) {
        std::istringstream ss(line);
        int64_t id = 0;
        if (!(ss >> id)) continue;
        std::string tok;
        if (!(ss >> tok)) {
            std::cerr << "LRAT FAIL: malformed line for id " << id << "\n";
            return 1;
        }
        if (tok == "d") {
            int64_t did;
            while (ss >> did) {
                if (did == 0) break;
                auto it = chk.clauses.find(did);
                if (it != chk.clauses.end()) it->second.alive = false;
                ++dels;
            }
            continue;
        }
        std::vector<int> lits;
        int first = std::stoi(tok);
        if (first != 0) {
            lits.push_back(first);
            int x;
            while (ss >> x) {
                if (x == 0) break;
                lits.push_back(x);
            }
        }
        std::vector<int64_t> hints;
        int64_t h;
        while (ss >> h) {
            if (h == 0) break;
            hints.push_back(h);
        }
        if (!chk.verify_add(id, lits, hints)) return 1;
        ++steps;
        if (lits.empty()) {
            derived_empty = true;
            break;
        }
    }

    if (!derived_empty) {
        std::cerr << "LRAT FAIL: proof ended without empty clause (steps=" << steps << ")\n";
        return 1;
    }
    std::cout << "LRAT VERIFIED UNSAT (steps=" << steps << ", deletions=" << dels << ")\n";
    return 0;
}
