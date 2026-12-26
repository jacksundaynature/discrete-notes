// Exact Minimum Mean Cycle solver for ERR:LD sets on cylinders Z^2 / Z*v (all shears).
// Supports KING and TRI grids. Uses iterative width lifting + dead-end peeling + Tarjan SCC
// + Howard's policy iteration + exact integer potential verification (SPFA + edge check)
// + Exact Relaxation Early-Exit via Tight-Subgraph Lifting!
//
// Compile: g++ -O3 -std=c++17 mmc_cyl.cpp -o mmc_cyl
// Usage:   ./mmc_cyl GRID vx vy [--full-shapes] [--max-states N] [--time-limit SEC] [--no-early]

#include <algorithm>
#include <cassert>
#include <chrono>
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <queue>
#include <set>
#include <string>
#include <tuple>
#include <utility>
#include <vector>

using namespace std;

using u64 = uint64_t;
using u32 = uint32_t;
using u16 = uint16_t;
using i64 = int64_t;

struct Pt {
    int x, y;
    bool operator<(const Pt& o) const { return x != o.x ? x < o.x : y < o.y; }
    bool operator==(const Pt& o) const { return x == o.x && y == o.y; }
};

static vector<Pt> get_nb(const string& grid) {
    if (grid == "TRI") {
        return {{1,0},{-1,0},{0,1},{0,-1},{1,1},{-1,-1}};
    } else if (grid == "KING") {
        vector<Pt> nb;
        for (int a = -1; a <= 1; a++)
            for (int b = -1; b <= 1; b++)
                if (a || b) nb.push_back({a, b});
        return nb;
    }
    fprintf(stderr, "Unknown grid: %s\n", grid.c_str());
    exit(1);
}

static vector<vector<Pt>> get_shapes(const string& grid, bool full_shapes) {
    auto nb = get_nb(grid);
    auto Nset = [&](Pt v) {
        set<Pt> s;
        for (auto d : nb) s.insert({v.x + d.x, v.y + d.y});
        return s;
    };
    Pt o{0, 0};
    set<Pt> No = Nset(o);
    set<Pt> No_cl = No;
    No_cl.insert(o);

    vector<vector<Pt>> out;
    out.emplace_back(No_cl.begin(), No_cl.end());

    set<Pt> ball;
    for (auto p : No_cl) {
        auto Np = Nset(p);
        ball.insert(Np.begin(), Np.end());
    }
    for (auto d : ball) {
        if (d < o || d == o) continue;
        set<Pt> Nd = Nset(d);
        if (!full_shapes && !No.count(d)) {
            set<Pt> Nd_cl = Nd;
            Nd_cl.insert(d);
            int common = 0;
            for (auto p : No_cl) if (Nd_cl.count(p)) common++;
            if (common <= 1) continue; // Redundant: |D(0,d) \cap S| >= 3+3-2*1 = 4 >= 3
        }
        set<Pt> D;
        for (auto p : No) if (!Nd.count(p)) D.insert(p);
        for (auto p : Nd) if (!No.count(p)) D.insert(p);
        D.insert(o);
        D.insert(d);
        out.emplace_back(D.begin(), D.end());
    }
    return out;
}

static i64 extgcd(i64 a, i64 b, i64& x, i64& y) {
    if (b == 0) {
        x = (a >= 0 ? 1 : -1);
        y = 0;
        return a >= 0 ? a : -a;
    }
    i64 x1, y1;
    i64 g = extgcd(b, a % b, x1, y1);
    x = y1;
    y = x1 - (a / b) * y1;
    return g;
}

static inline int mod_pos(int a, int m) {
    int r = a % m;
    return r < 0 ? r + m : r;
}

struct Con {
    int span;
    vector<tuple<int,int,int>> terms; // (lag, k, mult)
};

struct CompiledCon {
    u64 old1, old2, old3;
    u16 new1, new2, new3;
};

static inline CompiledCon compile_con_g(const Con& c, int w, int g) {
    CompiledCon cc{0, 0, 0, 0, 0, 0};
    for (auto [lag, k, mult] : c.terms) {
        if (lag == 0) {
            u16 b = (u16)(1u << k);
            if (mult >= 1) cc.new1 |= b;
            if (mult >= 2) cc.new2 |= b;
            if (mult >= 3) cc.new3 |= b;
        } else {
            int layer = w - lag;
            assert(layer >= 0 && layer < w);
            u64 b = 1ULL << (layer * g + k);
            if (mult >= 1) cc.old1 |= b;
            if (mult >= 2) cc.old2 |= b;
            if (mult >= 3) cc.old3 |= b;
        }
    }
    return cc;
}

static inline bool check_con(const CompiledCon& cc, u64 st, u16 nl) {
    int cnt = __builtin_popcountll(st & cc.old1) + __builtin_popcount(nl & cc.new1);
    if (cnt >= 3) return true;
    if (cc.old2 || cc.new2) {
        cnt += __builtin_popcountll(st & cc.old2) + __builtin_popcount(nl & cc.new2);
        if (cnt >= 3) return true;
        if (cc.old3 || cc.new3) {
            cnt += __builtin_popcountll(st & cc.old3) + __builtin_popcount(nl & cc.new3);
            if (cnt >= 3) return true;
        }
    }
    return false;
}

static inline u16 rot_layer(u16 m, int s, int g) {
    if (s == 0) return m;
    u16 mask = (u16)((1u << g) - 1u);
    return (u16)(((m >> s) | (m << (g - s))) & mask);
}

static inline u64 rot_state(u64 st, int s, int w, int g) {
    if (s == 0 || g == 1) return st;
    u64 out = 0;
    u64 lmask = (1ULL << g) - 1ULL;
    for (int j = 0; j < w; j++) {
        u16 lay = (u16)((st >> (j * g)) & lmask);
        out |= (u64)rot_layer(lay, s, g) << (j * g);
    }
    return out;
}

static inline pair<u64, int> canon_state(u64 st, int w, int g) {
    if (g == 1) return {st, 0};
    u64 best = st;
    int best_s = 0;
    for (int s = 1; s < g; s++) {
        u64 r = rot_state(st, s, w, g);
        if (r < best) {
            best = r;
            best_s = s;
        }
    }
    return {best, best_s};
}

struct Edge {
    u32 to;
    u16 layer;
    uint8_t ds;
    uint8_t wt;
};

struct Graph {
    int w;
    vector<u64> states;
    vector<u32> head;
    vector<Edge> edges;
};

static void trim_graph(Graph& G, vector<int>& scc_id, int& num_nontrivial_sccs) {
    u32 n = (u32)G.states.size();
    if (n == 0) { scc_id.clear(); num_nontrivial_sccs = 0; return; }

    vector<uint8_t> alive(n, 1);
    vector<u32> outd(n, 0), ind(n, 0);
    for (u32 u = 0; u < n; u++) {
        outd[u] = G.head[u + 1] - G.head[u];
        for (u32 ei = G.head[u]; ei < G.head[u + 1]; ei++) ind[G.edges[ei].to]++;
    }
    bool changed = true;
    while (changed) {
        changed = false;
        for (u32 u = 0; u < n; u++) {
            if (alive[u] && (outd[u] == 0 || ind[u] == 0)) {
                alive[u] = 0;
                changed = true;
            }
        }
        if (!changed) break;
        fill(outd.begin(), outd.end(), 0);
        fill(ind.begin(), ind.end(), 0);
        for (u32 u = 0; u < n; u++) {
            if (!alive[u]) continue;
            for (u32 ei = G.head[u]; ei < G.head[u + 1]; ei++) {
                u32 v = G.edges[ei].to;
                if (alive[v]) { outd[u]++; ind[v]++; }
            }
        }
    }

    vector<u32> remap(n, UINT32_MAX);
    u32 na = 0;
    for (u32 u = 0; u < n; u++) if (alive[u]) remap[u] = na++;
    if (na == 0) {
        G.states.clear(); G.head.assign(1, 0); G.edges.clear();
        scc_id.clear(); num_nontrivial_sccs = 0;
        return;
    }
    if (na < n) {
        vector<u64> nstates; nstates.reserve(na);
        vector<u32> nhead(na + 1, 0);
        vector<Edge> nedges;
        for (u32 u = 0; u < n; u++) {
            if (!alive[u]) continue;
            nstates.push_back(G.states[u]);
            u32 nu = remap[u];
            nhead[nu] = (u32)nedges.size();
            for (u32 ei = G.head[u]; ei < G.head[u + 1]; ei++) {
                u32 v = G.edges[ei].to;
                if (alive[v]) {
                    Edge e = G.edges[ei];
                    e.to = remap[v];
                    nedges.push_back(e);
                }
            }
        }
        nhead[na] = (u32)nedges.size();
        G.states.swap(nstates);
        G.head.swap(nhead);
        G.edges.swap(nedges);
        n = na;
    }

    vector<u32> disc(n, 0), low(n, 0);
    vector<int> comp(n, -1);
    vector<uint8_t> on_st(n, 0);
    vector<u32> st; st.reserve(n);
    vector<pair<u32, u32>> call_st; call_st.reserve(n);
    u32 timer = 0;
    int ncomp = 0;

    for (u32 start = 0; start < n; start++) {
        if (disc[start]) continue;
        disc[start] = low[start] = ++timer;
        st.push_back(start);
        on_st[start] = 1;
        call_st.push_back({start, G.head[start]});

        while (!call_st.empty()) {
            auto& [u, ei] = call_st.back();
            if (ei < G.head[u + 1]) {
                u32 v = G.edges[ei].to;
                ei++;
                if (!disc[v]) {
                    disc[v] = low[v] = ++timer;
                    st.push_back(v);
                    on_st[v] = 1;
                    call_st.push_back({v, G.head[v]});
                } else if (on_st[v]) {
                    if (disc[v] < low[u]) low[u] = disc[v];
                }
            } else {
                if (low[u] == disc[u]) {
                    while (true) {
                        u32 x = st.back(); st.pop_back();
                        on_st[x] = 0;
                        comp[x] = ncomp;
                        if (x == u) break;
                    }
                    ncomp++;
                }
                u32 finished_low = low[u];
                call_st.pop_back();
                if (!call_st.empty()) {
                    u32 p = call_st.back().first;
                    if (finished_low < low[p]) low[p] = finished_low;
                }
            }
        }
    }

    vector<u32> csize(ncomp, 0);
    vector<uint8_t> has_loop(ncomp, 0);
    for (u32 u = 0; u < n; u++) {
        csize[comp[u]]++;
        for (u32 ei = G.head[u]; ei < G.head[u + 1]; ei++) {
            if (G.edges[ei].to == u) has_loop[comp[u]] = 1;
        }
    }
    vector<int> cremap(ncomp, -1);
    int nnt = 0;
    for (int c = 0; c < ncomp; c++) {
        if (csize[c] >= 2 || has_loop[c]) cremap[c] = nnt++;
    }

    vector<u32> nremap(n, UINT32_MAX);
    u32 nn = 0;
    for (u32 u = 0; u < n; u++) {
        if (cremap[comp[u]] >= 0) nremap[u] = nn++;
    }

    vector<u64> nstates; nstates.reserve(nn);
    vector<u32> nhead(nn + 1, 0);
    vector<Edge> nedges;
    scc_id.assign(nn, -1);

    for (u32 u = 0; u < n; u++) {
        int c = cremap[comp[u]];
        if (c < 0) continue;
        u32 nu = nremap[u];
        nstates.push_back(G.states[u]);
        scc_id[nu] = c;
        nhead[nu] = (u32)nedges.size();
        for (u32 ei = G.head[u]; ei < G.head[u + 1]; ei++) {
            u32 v = G.edges[ei].to;
            if (comp[v] == comp[u]) {
                Edge e = G.edges[ei];
                e.to = nremap[v];
                nedges.push_back(e);
            }
        }
    }
    nhead[nn] = (u32)nedges.size();
    G.states.swap(nstates);
    G.head.swap(nhead);
    G.edges.swap(nedges);
    num_nontrivial_sccs = nnt;
}

// Lift graph G from width w-1 to width w, checking constraints in trans_cons_w, then trim!
// Returns false if max_states exceeded or time_limit exceeded.
static bool lift_once(Graph& G, int g, const vector<CompiledCon>& trans_cons_w,
                      u64 max_states, double time_limit,
                      chrono::steady_clock::time_point t0,
                      vector<int>& scc_id, int& num_sccs, string& fail_reason) {
    auto elapsed = [&]() { return chrono::duration<double>(chrono::steady_clock::now() - t0).count(); };
    int w = G.w + 1;
    if (elapsed() > time_limit) { fail_reason = "TIMEOUT"; return false; }

    vector<u64> new_states;
    new_states.reserve(G.edges.size());
    for (u32 u = 0; u < (u32)G.states.size(); u++) {
        u64 st = G.states[u];
        for (u32 ei = G.head[u]; ei < G.head[u + 1]; ei++) {
            u64 full = st | ((u64)G.edges[ei].layer << ((w - 1) * g));
            auto [cn, ds] = canon_state(full, w, g);
            new_states.push_back(cn);
        }
    }
    sort(new_states.begin(), new_states.end());
    new_states.erase(unique(new_states.begin(), new_states.end()), new_states.end());

    if (new_states.size() > max_states) {
        fail_reason = "ABORT_MEM states=" + to_string(new_states.size());
        return false;
    }

    u32 nw = (u32)new_states.size();
    Graph Gnext;
    Gnext.w = w;
    Gnext.states.swap(new_states);
    Gnext.head.assign(nw + 1, 0);
    Gnext.edges.reserve(nw * 2);

    u64 wmask_prev = ((w - 1) * g == 64) ? ~0ULL : ((1ULL << ((w - 1) * g)) - 1ULL);
    u64 wmask_cur = (w * g == 64) ? ~0ULL : ((1ULL << (w * g)) - 1ULL);

    for (u32 u = 0; u < nw; u++) {
        if ((u & 65535) == 0 && elapsed() > time_limit) {
            fail_reason = "TIMEOUT";
            return false;
        }
        Gnext.head[u] = (u32)Gnext.edges.size();
        u64 st = Gnext.states[u];
        u64 suf = (st >> g) & wmask_prev;
        auto [suf_cn, suf_s] = canon_state(suf, w - 1, g);
        int inv_s = (g - suf_s) % g;
        auto it_prev = lower_bound(G.states.begin(), G.states.end(), suf_cn);
        assert(it_prev != G.states.end() && *it_prev == suf_cn);
        u32 prev_u = (u32)(it_prev - G.states.begin());

        for (u32 ei = G.head[prev_u]; ei < G.head[prev_u + 1]; ei++) {
            u16 nl = rot_layer(G.edges[ei].layer, inv_s, g);
            bool ok = true;
            for (const auto& cc : trans_cons_w) {
                if (!check_con(cc, st, nl)) { ok = false; break; }
            }
            if (!ok) continue;
            u64 next_raw = ((st >> g) | ((u64)nl << ((w - 1) * g))) & wmask_cur;
            auto [cn, ds] = canon_state(next_raw, w, g);
            auto it = lower_bound(Gnext.states.begin(), Gnext.states.end(), cn);
            if (it != Gnext.states.end() && *it == cn) {
                u32 v = (u32)(it - Gnext.states.begin());
                Gnext.edges.push_back({v, nl, (uint8_t)ds, (uint8_t)__builtin_popcount(nl)});
            }
        }
    }
    Gnext.head[nw] = (u32)Gnext.edges.size();
    G = std::move(Gnext);
    trim_graph(G, scc_id, num_sccs);
    return true;
}

// Exact final-step lift from width W_max - 1 to W_max when all span-W_max constraints
// have max_new == 1 (top_cnt == 1): collapses states to (v_id, req_mask)!
static bool can_use_reqmask_collapse(const vector<Con>& cons_w, vector<int>& req_bit_of_con) {
    req_bit_of_con.clear();
    for (const auto& c : cons_w) {
        int sum_new = 0;
        int bit_k = -1;
        for (auto [lag, k, mult] : c.terms) {
            if (lag == 0) {
                sum_new += mult;
                bit_k = k;
            }
        }
        if (sum_new != 1) return false;
        req_bit_of_con.push_back(bit_k);
    }
    return true;
}

static bool lift_final_reqmask(Graph& G, int g, const vector<Con>& cons_w,
                               const vector<int>& req_bit_of_con,
                               u64 max_states, u64 max_edges, double time_limit,
                               chrono::steady_clock::time_point t0,
                               vector<int>& scc_id, int& num_sccs, string& fail_reason) {
    auto elapsed = [&]() { return chrono::duration<double>(chrono::steady_clock::now() - t0).count(); };
    int w = G.w + 1; // == W_max
    if (elapsed() > time_limit) { fail_reason = "TIMEOUT"; return false; }

    // Precompile old-part masks for each span-w constraint on a w-layer block B = (u_state | (nl << (w-1)*g))
    // Note: lag d (1 <= d <= w) corresponds to layer (w - d) of B!
    struct OldCon { u64 m1, m2, m3; int req_k; };
    vector<OldCon> ocons;
    ocons.reserve(cons_w.size());
    for (size_t i = 0; i < cons_w.size(); i++) {
        OldCon oc{0, 0, 0, req_bit_of_con[i]};
        for (auto [lag, k, mult] : cons_w[i].terms) {
            if (lag == 0) continue;
            int layer = w - lag;
            assert(layer >= 0 && layer < w);
            u64 b = 1ULL << (layer * g + k);
            if (mult >= 1) oc.m1 |= b;
            if (mult >= 2) oc.m2 |= b;
            if (mult >= 3) oc.m3 |= b;
        }
        ocons.push_back(oc);
    }

    auto compute_req = [&](u64 st_prev, u16 nl, u16& out_req) -> bool {
        u64 B = st_prev | ((u64)nl << ((w - 1) * g));
        u16 req = 0;
        for (const auto& oc : ocons) {
            int cnt = __builtin_popcountll(B & oc.m1);
            if (cnt >= 3) continue;
            if (oc.m2) {
                cnt += __builtin_popcountll(B & oc.m2);
                if (cnt >= 3) continue;
                if (oc.m3) {
                    cnt += __builtin_popcountll(B & oc.m3);
                    if (cnt >= 3) continue;
                }
            }
            if (cnt <= 1) return false; // impossible since new layer contributes at most 1
            // cnt == 2: must set req_k in next layer
            req |= (u16)(1u << oc.req_k);
        }
        out_req = req;
        return true;
    };

    // Pass 1: For every edge e = (u -> v) of G, compute its required next-layer mask req_v in v's frame!
    // Store edge_req[ei] = req_v (or UINT16_MAX if dead), and collect all reachable (v, req_v) pairs!
    u32 n_prev = (u32)G.states.size();
    size_t m_prev = G.edges.size();
    vector<u16> edge_req(m_prev, UINT16_MAX);
    vector<u64> pair_keys;
    pair_keys.reserve(n_prev * 2);

    for (u32 u = 0; u < n_prev; u++) {
        if ((u & 65535) == 0 && elapsed() > time_limit) { fail_reason = "TIMEOUT"; return false; }
        u64 st = G.states[u];
        for (u32 ei = G.head[u]; ei < G.head[u + 1]; ei++) {
            u16 req_u = 0;
            if (!compute_req(st, G.edges[ei].layer, req_u)) continue;
            u16 req_v = rot_layer(req_u, G.edges[ei].ds, g);
            edge_req[ei] = req_v;
            u64 key = ((u64)G.edges[ei].to << 16) | (u64)req_v;
            pair_keys.push_back(key);
        }
    }
    sort(pair_keys.begin(), pair_keys.end());
    pair_keys.erase(unique(pair_keys.begin(), pair_keys.end()), pair_keys.end());

    if (pair_keys.size() > max_states) {
        fail_reason = "ABORT_MEM collapsed_states=" + to_string(pair_keys.size());
        return false;
    }

    // Pass 2: Build transitions between (v, req_v) states!
    u32 nw = (u32)pair_keys.size();
    Graph Gnext;
    Gnext.w = w;
    Gnext.states.swap(pair_keys); // stores packed (v << 16 | req_v)
    Gnext.head.assign(nw + 1, 0);
    Gnext.edges.reserve(min<size_t>((size_t)nw * 4, (size_t)max_edges));

    for (u32 nu = 0; nu < nw; nu++) {
        if ((nu & 65535) == 0 && elapsed() > time_limit) { fail_reason = "TIMEOUT"; return false; }
        Gnext.head[nu] = (u32)Gnext.edges.size();
        u32 v = (u32)(Gnext.states[nu] >> 16);
        u16 req_v = (u16)(Gnext.states[nu] & 0xFFFFu);
        for (u32 ei = G.head[v]; ei < G.head[v + 1]; ei++) {
            u16 req_z = edge_req[ei];
            if (req_z == UINT16_MAX) continue;
            u16 nl = G.edges[ei].layer;
            if ((nl & req_v) != req_v) continue;
            u64 target_key = ((u64)G.edges[ei].to << 16) | (u64)req_z;
            auto it = lower_bound(Gnext.states.begin(), Gnext.states.end(), target_key);
            if (it != Gnext.states.end() && *it == target_key) {
                if (Gnext.edges.size() >= max_edges) {
                    fail_reason = "ABORT_MEM req_edges>" + to_string(max_edges);
                    return false;
                }
                u32 nz = (u32)(it - Gnext.states.begin());
                Gnext.edges.push_back({nz, nl, G.edges[ei].ds, G.edges[ei].wt});
            }
        }
    }
    Gnext.head[nw] = (u32)Gnext.edges.size();
    G = std::move(Gnext);
    trim_graph(G, scc_id, num_sccs);
    return true;
}

// Exact final-step lift from width W_max - 1 to W_max when 2 * cons_w.size() <= 32:
// collapses states to (v_id, packed_2bit_deficits)!
static bool lift_final_deficits(Graph& G, int g, const vector<Con>& cons_w,
                                u64 max_states, u64 max_edges, double time_limit,
                                chrono::steady_clock::time_point t0,
                                vector<int>& scc_id, int& num_sccs, string& fail_reason) {
    auto elapsed = [&]() { return chrono::duration<double>(chrono::steady_clock::now() - t0).count(); };
    int w = G.w + 1;
    int M = (int)cons_w.size();
    assert(M <= 16);
    if (elapsed() > time_limit) { fail_reason = "TIMEOUT"; return false; }

    // Precompute C_g shift permutation of cons_w:
    // If constraint i is shifted by -ds (putting u's frame into v's frame via rot_layer(., ds, g)),
    // find which constraint j in cons_w has the rotated lag-0 terms!
    // Specifically: rotating a layer by ds maps old bit k to new bit (k - ds) mod g.
    vector<vector<int>> rot_con(g, vector<int>(M, -1));
    auto rot_terms = [&](const vector<tuple<int,int,int>>& terms, int ds) {
        vector<tuple<int,int,int>> out;
        out.reserve(terms.size());
        for (auto [lag, k, mult] : terms) {
            out.push_back({lag, mod_pos(k - ds, g), mult});
        }
        sort(out.begin(), out.end());
        return out;
    };
    for (int ds = 0; ds < g; ds++) {
        for (int i = 0; i < M; i++) {
            auto rt = rot_terms(cons_w[i].terms, ds);
            for (int j = 0; j < M; j++) {
                if (cons_w[j].terms == rt) { rot_con[ds][i] = j; break; }
            }
            if (rot_con[ds][i] < 0) return false;
        }
    }

    struct DefCon {
        u64 o1, o2, o3;
        u16 n1, n2, n3;
        int max_new;
    };
    vector<DefCon> dcons(M);
    for (int i = 0; i < M; i++) {
        DefCon dc{0, 0, 0, 0, 0, 0, 0};
        for (auto [lag, k, mult] : cons_w[i].terms) {
            if (lag == 0) {
                dc.max_new += mult;
                u16 b = (u16)(1u << k);
                if (mult >= 1) dc.n1 |= b;
                if (mult >= 2) dc.n2 |= b;
                if (mult >= 3) dc.n3 |= b;
            } else {
                int layer = w - lag;
                u64 b = 1ULL << (layer * g + k);
                if (mult >= 1) dc.o1 |= b;
                if (mult >= 2) dc.o2 |= b;
                if (mult >= 3) dc.o3 |= b;
            }
        }
        dcons[i] = dc;
    }

    u32 n_prev = (u32)G.states.size();
    size_t m_prev = G.edges.size();
    vector<u32> edge_def(m_prev, UINT32_MAX);
    vector<u64> pair_keys;
    pair_keys.reserve(n_prev * 2);

    for (u32 u = 0; u < n_prev; u++) {
        if ((u & 65535) == 0 && elapsed() > time_limit) { fail_reason = "TIMEOUT"; return false; }
        u64 st = G.states[u];
        for (u32 ei = G.head[u]; ei < G.head[u + 1]; ei++) {
            u64 B = st | ((u64)G.edges[ei].layer << ((w - 1) * g));
            int ds = G.edges[ei].ds;
            u32 def_v = 0;
            bool dead = false;
            for (int i = 0; i < M; i++) {
                const auto& dc = dcons[i];
                int cnt = __builtin_popcountll(B & dc.o1);
                if (cnt < 3 && dc.o2) cnt += __builtin_popcountll(B & dc.o2);
                if (cnt < 3 && dc.o3) cnt += __builtin_popcountll(B & dc.o3);
                int def = 3 - cnt;
                if (def <= 0) continue;
                if (def > dc.max_new) { dead = true; break; }
                int j = rot_con[ds][i];
                def_v |= ((u32)def << (2 * j));
            }
            if (dead) continue;
            edge_def[ei] = def_v;
            pair_keys.push_back(((u64)G.edges[ei].to << 32) | (u64)def_v);
        }
    }
    sort(pair_keys.begin(), pair_keys.end());
    pair_keys.erase(unique(pair_keys.begin(), pair_keys.end()), pair_keys.end());

    if (pair_keys.size() > max_states) {
        fail_reason = "ABORT_MEM def_collapsed_states=" + to_string(pair_keys.size());
        return false;
    }

    u32 nw = (u32)pair_keys.size();
    Graph Gnext;
    Gnext.w = w;
    Gnext.states.swap(pair_keys);
    Gnext.head.assign(nw + 1, 0);
    Gnext.edges.reserve(min<size_t>((size_t)nw * 4, (size_t)max_edges));

    for (u32 nu = 0; nu < nw; nu++) {
        if ((nu & 65535) == 0 && elapsed() > time_limit) { fail_reason = "TIMEOUT"; return false; }
        Gnext.head[nu] = (u32)Gnext.edges.size();
        u32 v = (u32)(Gnext.states[nu] >> 32);
        u32 def_v = (u32)(Gnext.states[nu] & 0xFFFFFFFFu);
        for (u32 ei = G.head[v]; ei < G.head[v + 1]; ei++) {
            u32 def_z = edge_def[ei];
            if (def_z == UINT32_MAX) continue;
            u16 nl = G.edges[ei].layer;
            if (def_v) {
                bool ok = true;
                u32 dm = def_v;
                for (int j = 0; dm; j++, dm >>= 2) {
                    int req = dm & 3;
                    if (!req) continue;
                    const auto& dc = dcons[j];
                    int got = __builtin_popcount(nl & dc.n1);
                    if (got < req && dc.n2) got += __builtin_popcount(nl & dc.n2);
                    if (got < req && dc.n3) got += __builtin_popcount(nl & dc.n3);
                    if (got < req) { ok = false; break; }
                }
                if (!ok) continue;
            }
            u64 target_key = ((u64)G.edges[ei].to << 32) | (u64)def_z;
            auto it = lower_bound(Gnext.states.begin(), Gnext.states.end(), target_key);
            if (it != Gnext.states.end() && *it == target_key) {
                if (Gnext.edges.size() >= max_edges) {
                    fail_reason = "ABORT_MEM def_edges>" + to_string(max_edges);
                    return false;
                }
                u32 nz = (u32)(it - Gnext.states.begin());
                Gnext.edges.push_back({nz, nl, G.edges[ei].ds, G.edges[ei].wt});
            }
        }
    }
    Gnext.head[nw] = (u32)Gnext.edges.size();
    G = std::move(Gnext);
    trim_graph(G, scc_id, num_sccs);
    return true;
}

struct MMCResult {
    i64 num; // total weight of witness cycle
    i64 den; // length of witness cycle
    i64 red_W; // reduced numerator W
    i64 red_L; // reduced denominator L
    vector<Edge> cycle_edges;
    vector<i64> Phi; // exact integer potentials on local nodes[] satisfying red_L*w + Phi[v] - Phi[u] >= red_W
    bool proved;
};

static MMCResult solve_scc_mmc(const Graph& G, const vector<u32>& nodes) {
    u32 n = (u32)nodes.size();
    vector<u32> lmap(G.states.size(), UINT32_MAX);
    for (u32 i = 0; i < n; i++) lmap[nodes[i]] = i;

    struct LEdge { u32 to; int wt; u32 orig_ei; };
    vector<u32> head(n + 1, 0);
    vector<LEdge> edges;
    vector<u32> rhead(n + 1, 0);

    for (u32 lu = 0; lu < n; lu++) {
        u32 gu = nodes[lu];
        head[lu] = (u32)edges.size();
        vector<tuple<u32, int, u32>> cand;
        for (u32 ei = G.head[gu]; ei < G.head[gu + 1]; ei++) {
            u32 lv = lmap[G.edges[ei].to];
            if (lv != UINT32_MAX) cand.push_back({lv, (int)G.edges[ei].wt, ei});
        }
        sort(cand.begin(), cand.end());
        for (size_t i = 0; i < cand.size(); i++) {
            if (i == 0 || get<0>(cand[i]) != get<0>(cand[i - 1])) {
                edges.push_back({get<0>(cand[i]), get<1>(cand[i]), get<2>(cand[i])});
            }
        }
        assert(edges.size() > head[lu]);
    }
    head[n] = (u32)edges.size();

    for (u32 u = 0; u < n; u++)
        for (u32 ei = head[u]; ei < head[u + 1]; ei++)
            rhead[edges[ei].to + 1]++;
    for (u32 u = 0; u < n; u++) rhead[u + 1] += rhead[u];
    struct RAdj { u32 from; int wt; u32 ei; };
    vector<RAdj> radj(rhead[n]);
    vector<u32> rcur = rhead;
    for (u32 u = 0; u < n; u++)
        for (u32 ei = head[u]; ei < head[u + 1]; ei++)
            radj[rcur[edges[ei].to]++] = {u, edges[ei].wt, ei};

    vector<u32> pi_ei(n);
    for (u32 u = 0; u < n; u++) {
        u32 best_ei = head[u];
        for (u32 ei = head[u] + 1; ei < head[u + 1]; ei++) {
            if (edges[ei].wt < edges[best_ei].wt) best_ei = ei;
        }
        pi_ei[u] = best_ei;
    }

    vector<double> d(n, 0.0);
    vector<int> vis(n, 0);
    vector<u32> q; q.reserve(n);
    vector<uint8_t> in_tree(n, 0);
    vector<u32> rpi_head(n + 1), rpi_from(n);

    i64 best_W = 0, best_L = 1;
    vector<u32> best_cyc_ei;

    auto extract_policy_best_cycle = [&](i64& out_W, i64& out_L, vector<u32>& out_cyc_ei, u32& root_node) {
        fill(vis.begin(), vis.end(), 0);
        int mark = 0;
        bool found = false;
        out_W = 1; out_L = 0;
        for (u32 s = 0; s < n; s++) {
            if (vis[s]) continue;
            mark++;
            u32 cur = s;
            while (!vis[cur]) {
                vis[cur] = mark;
                cur = edges[pi_ei[cur]].to;
            }
            if (vis[cur] == mark) {
                i64 cw = 0, cl = 0;
                u32 x = cur;
                do {
                    cw += edges[pi_ei[x]].wt;
                    cl++;
                    x = edges[pi_ei[x]].to;
                } while (x != cur);
                if (!found || cw * out_L < out_W * cl) {
                    found = true;
                    out_W = cw;
                    out_L = cl;
                    root_node = cur;
                }
            }
        }
        assert(found);
        out_cyc_ei.clear();
        u32 x = root_node;
        do {
            out_cyc_ei.push_back(pi_ei[x]);
            x = edges[pi_ei[x]].to;
        } while (x != root_node);
    };

    for (int outer = 0; outer < 30; outer++) {
        for (int iter = 0; iter < 500; iter++) {
            u32 root = 0;
            extract_policy_best_cycle(best_W, best_L, best_cyc_ei, root);
            double eta = (double)best_W / (double)best_L;

            fill(rpi_head.begin(), rpi_head.end(), 0);
            for (u32 u = 0; u < n; u++) rpi_head[edges[pi_ei[u]].to + 1]++;
            for (u32 u = 0; u < n; u++) rpi_head[u + 1] += rpi_head[u];
            vector<u32> rpi_cur = rpi_head;
            for (u32 u = 0; u < n; u++) rpi_from[rpi_cur[edges[pi_ei[u]].to]++] = u;

            fill(in_tree.begin(), in_tree.end(), 0);
            q.clear();
            d[root] = 0.0;
            in_tree[root] = 1;
            q.push_back(root);
            for (size_t qi = 0; qi < q.size(); qi++) {
                u32 v = q[qi];
                for (u32 ri = rpi_head[v]; ri < rpi_head[v + 1]; ri++) {
                    u32 u = rpi_from[ri];
                    if (!in_tree[u]) {
                        in_tree[u] = 1;
                        d[u] = edges[pi_ei[u]].wt - eta + d[v];
                        q.push_back(u);
                    }
                }
            }
            if (q.size() < n) {
                for (size_t qi = 0; qi < q.size(); qi++) {
                    u32 v = q[qi];
                    for (u32 ri = rhead[v]; ri < rhead[v + 1]; ri++) {
                        u32 u = radj[ri].from;
                        if (!in_tree[u]) {
                            in_tree[u] = 1;
                            pi_ei[u] = radj[ri].ei;
                            d[u] = radj[ri].wt - eta + d[v];
                            q.push_back(u);
                        }
                    }
                }
            }
            assert(q.size() == n);

            bool improved = false;
            const double EPS = 1e-11;
            for (u32 u = 0; u < n; u++) {
                double best_val = d[u] - EPS;
                u32 best_e = pi_ei[u];
                for (u32 ei = head[u]; ei < head[u + 1]; ei++) {
                    double val = edges[ei].wt - eta + d[edges[ei].to];
                    if (val < best_val) {
                        best_val = val;
                        best_e = ei;
                    }
                }
                if (best_e != pi_ei[u]) {
                    pi_ei[u] = best_e;
                    improved = true;
                }
            }
            if (!improved) break;
        }

        i64 g_wl = std::gcd(best_W, best_L);
        i64 W = best_W / g_wl;
        i64 L = best_L / g_wl;

        vector<i64> Phi(n);
        for (u32 u = 0; u < n; u++) Phi[u] = (i64)llround(d[u] * (double)L);

        vector<u32> spfa_q;
        vector<uint8_t> in_q(n, 0);
        vector<u32> parent_ei(n, UINT32_MAX);
        vector<u32> relax_cnt(n, 0);

        for (u32 u = 0; u < n; u++) {
            for (u32 ei = head[u]; ei < head[u + 1]; ei++) {
                i64 cand = L * (i64)edges[ei].wt - W + Phi[edges[ei].to];
                if (cand < Phi[u]) {
                    Phi[u] = cand;
                    parent_ei[u] = ei;
                    if (!in_q[u]) { in_q[u] = 1; spfa_q.push_back(u); }
                }
            }
        }

        bool neg_cycle = false;
        u32 neg_node = UINT32_MAX;
        size_t qh = 0;
        u64 total_relax = 0;
        while (qh < spfa_q.size() && !neg_cycle) {
            u32 v = spfa_q[qh++];
            in_q[v] = 0;
            for (u32 ri = rhead[v]; ri < rhead[v + 1]; ri++) {
                u32 u = radj[ri].from;
                i64 cand = L * (i64)radj[ri].wt - W + Phi[v];
                if (cand < Phi[u]) {
                    Phi[u] = cand;
                    parent_ei[u] = radj[ri].ei;
                    relax_cnt[u]++;
                    total_relax++;
                    if (relax_cnt[u] > n) {
                        neg_cycle = true;
                        neg_node = u;
                        break;
                    }
                    if (!in_q[u]) { in_q[u] = 1; spfa_q.push_back(u); }
                }
            }
            if (!neg_cycle && total_relax > 0 && (total_relax % (4ULL * n + 1000)) == 0) {
                vector<int> mark(n, 0);
                int cid = 0;
                for (u32 s = 0; s < n && !neg_cycle; s++) {
                    if (parent_ei[s] == UINT32_MAX || mark[s]) continue;
                    cid++;
                    u32 cur = s;
                    while (cur != UINT32_MAX && parent_ei[cur] != UINT32_MAX && !mark[cur]) {
                        mark[cur] = cid;
                        cur = edges[parent_ei[cur]].to;
                    }
                    if (cur != UINT32_MAX && mark[cur] == cid) {
                        neg_cycle = true;
                        neg_node = cur;
                    }
                }
            }
        }

        if (!neg_cycle) {
            for (u32 u = 0; u < n; u++) {
                for (u32 ei = head[u]; ei < head[u + 1]; ei++) {
                    i64 lhs = L * (i64)edges[ei].wt + Phi[edges[ei].to] - Phi[u];
                    assert(lhs >= W);
                }
            }
            MMCResult res;
            res.num = best_W;
            res.den = best_L;
            res.red_W = W;
            res.red_L = L;
            res.proved = true;
            res.Phi.swap(Phi);
            for (u32 ei : best_cyc_ei) res.cycle_edges.push_back(G.edges[edges[ei].orig_ei]);
            i64 chkW = 0;
            for (auto& e : res.cycle_edges) chkW += e.wt;
            assert(chkW == best_W && (i64)res.cycle_edges.size() == best_L);
            return res;
        } else {
            u32 cur = neg_node;
            for (u32 i = 0; i < n; i++) cur = edges[parent_ei[cur]].to;
            u32 start = cur;
            do {
                pi_ei[cur] = parent_ei[cur];
                cur = edges[parent_ei[cur]].to;
            } while (cur != start);
        }
    }
    fprintf(stderr, "ERROR: Howard+SPFA did not converge!\n");
    exit(2);
}

// Check if a cycle (given by cycle_edges) satisfies ALL constraints in all_cons!
static bool check_cycle_all_cons(const vector<Edge>& cyc, int g, const vector<Con>& all_cons) {
    int L = (int)cyc.size();
    int sigma = 0;
    vector<u16> glob_lay(L);
    for (int t = 0; t < L; t++) {
        // bit k of cyc[t].layer -> global k = (k + sigma) % g
        u16 m = 0;
        for (int k = 0; k < g; k++) {
            if ((cyc[t].layer >> k) & 1) m |= (u16)(1u << ((k + sigma) % g));
        }
        glob_lay[t] = m;
        sigma = (sigma + cyc[t].ds) % g;
    }
    // Helper: bit at (t_idx, k) on the infinite periodic cylinder with period (L, sigma)
    auto get_bit = [&](int t_idx, int k) -> int {
        int q = (t_idx >= 0 ? t_idx / L : -((-t_idx + L - 1) / L));
        int rt = t_idx - q * L;
        int rk = mod_pos(k - q * sigma, g);
        return (glob_lay[rt] >> rk) & 1;
    };
    for (int t = 0; t < L; t++) {
        for (const auto& c : all_cons) {
            int cnt = 0;
            for (auto [lag, k, mult] : c.terms) {
                if (get_bit(t - lag, k)) cnt += mult;
            }
            if (cnt < 3) return false;
        }
    }
    return true;
}

// Find any cycle in a non-empty trimmed graph G (every node has out-deg >= 1)
static vector<Edge> find_any_cycle(const Graph& G) {
    u32 n = (u32)G.states.size();
    assert(n > 0);
    vector<int> vis(n, 0);
    vector<u32> path_u;
    vector<u32> path_ei;
    u32 cur = 0;
    while (!vis[cur]) {
        vis[cur] = (int)path_u.size() + 1;
        path_u.push_back(cur);
        u32 ei = G.head[cur];
        assert(ei < G.head[cur + 1]);
        path_ei.push_back(ei);
        cur = G.edges[ei].to;
    }
    int start_idx = vis[cur] - 1;
    vector<Edge> cyc;
    for (size_t i = start_idx; i < path_ei.size(); i++) {
        cyc.push_back(G.edges[path_ei[i]]);
    }
    return cyc;
}

static void output_solution(const string& grid, int vx, int vy, int g, int p, int q, int r, int s,
                            const vector<Edge>& cyc, int proved_sccs, int proved_at_w, int W_max,
                            double secs) {
    i64 L = (i64)cyc.size();
    i64 K = 0;
    for (auto& e : cyc) K += e.wt;
    i64 N = (i64)g * L;
    i64 gd = std::gcd(K, N);
    printf("RESULT GRID=%s v=(%d,%d) MIN_DENSITY=%lld/%lld (raw %lld/%lld, %.9f) L=%lld g=%d PROVED_AT_W=%d/%d PROVED_SCCS=%d (%.2fs)\n",
           grid.c_str(), vx, vy, (long long)(K / gd), (long long)(N / gd),
           (long long)K, (long long)N, (double)K / (double)N,
           (long long)L, g, proved_at_w, W_max, proved_sccs, secs);

    int cum_s = 0;
    vector<pair<int,int>> dets_tk;
    for (i64 t = 0; t < L; t++) {
        const Edge& e = cyc[t];
        for (int k = 0; k < g; k++) {
            if ((e.layer >> k) & 1) {
                int kg = (k + cum_s) % g;
                dets_tk.push_back({(int)t, kg});
            }
        }
        cum_s = (cum_s + e.ds) % g;
    }
    int sigma = cum_s;
    i64 wx = L * r + (i64)sigma * p;
    i64 wy = L * s + (i64)sigma * q;
    i64 det_vw = llabs((i64)vx * wy - (i64)vy * wx);
    assert(det_vw == N);

    i64 alpha = 0, beta = 0;
    i64 hnf_c = extgcd(vy, wy, alpha, beta);
    assert(hnf_c > 0 && N % hnf_c == 0);
    i64 hnf_a = N / hnf_c;
    i64 hnf_b = (alpha * vx + beta * wx) % hnf_a;
    if (hnf_b < 0) hnf_b += hnf_a;

    vector<pair<i64, i64>> box_dets;
    for (auto [t, k] : dets_tk) {
        i64 x = (i64)t * r + (i64)k * p;
        i64 y = (i64)t * s + (i64)k * q;
        i64 qy = (y >= 0 ? y / hnf_c : -((-y + hnf_c - 1) / hnf_c));
        i64 ry = y - qy * hnf_c;
        i64 rx = (x - qy * hnf_b) % hnf_a;
        if (rx < 0) rx += hnf_a;
        box_dets.push_back({rx, ry});
    }
    sort(box_dets.begin(), box_dets.end());
    assert((i64)box_dets.size() == K);
    assert(unique(box_dets.begin(), box_dets.end()) == box_dets.end());

    printf("SET %s v=(%d,%d) w=(%lld,%lld) HNF=(%lld,%lld,%lld) K=%lld N=%lld D=",
           grid.c_str(), vx, vy, (long long)wx, (long long)wy,
           (long long)hnf_a, (long long)hnf_b, (long long)hnf_c,
           (long long)K, (long long)N);
    for (size_t i = 0; i < box_dets.size(); i++) {
        if (i) printf(" ");
        printf("%lld,%lld", (long long)box_dets[i].first, (long long)box_dets[i].second);
    }
    printf("\n");
    fflush(stdout);
}

int main(int argc, char** argv) {
    if (argc < 4) {
        fprintf(stderr, "Usage: %s GRID vx vy [--full-shapes] [--max-states N] [--time-limit SEC] [--no-early]\n", argv[0]);
        return 1;
    }
    string grid = argv[1];
    int vx = atoi(argv[2]);
    int vy = atoi(argv[3]);
    bool full_shapes = false;
    bool use_early = true;
    u64 max_states = 18000000;
    u64 max_edges = 90000000;
    double time_limit = 270.0;
    for (int i = 4; i < argc; i++) {
        if (strcmp(argv[i], "--full-shapes") == 0) full_shapes = true;
        else if (strcmp(argv[i], "--no-early") == 0) use_early = false;
        else if (strcmp(argv[i], "--max-states") == 0 && i + 1 < argc) max_states = strtoull(argv[++i], nullptr, 10);
        else if (strcmp(argv[i], "--max-edges") == 0 && i + 1 < argc) max_edges = strtoull(argv[++i], nullptr, 10);
        else if (strcmp(argv[i], "--time-limit") == 0 && i + 1 < argc) time_limit = atof(argv[++i]);
    }

    auto t0 = chrono::steady_clock::now();
    auto elapsed = [&]() { return chrono::duration<double>(chrono::steady_clock::now() - t0).count(); };

    if (vx == 0 && vy == 0) { fprintf(stderr, "v must be nonzero\n"); return 1; }
    int g = std::gcd(abs(vx), abs(vy));
    int p = vx / g, q = vy / g;
    i64 s_val = 0, neg_r = 0;
    i64 eg = extgcd(p, q, s_val, neg_r);
    assert(eg == 1);
    int r = (int)(-neg_r), s = (int)s_val;
    assert((i64)p * s - (i64)q * r == 1);

    auto raw_shapes = get_shapes(grid, full_shapes);

    int W_max = 0;
    int ball_span = 0;
    int min_check_w = 0; // largest span of shapes of size <= 9 (ball + small adjacent shapes)
    vector<Con> all_cons;
    for (size_t si = 0; si < raw_shapes.size(); si++) {
        const auto& sh = raw_shapes[si];
        int tmin = 1e9, tmax = -1e9;
        for (auto pt : sh) {
            int t = p * pt.y - q * pt.x;
            tmin = min(tmin, t);
            tmax = max(tmax, t);
        }
        int sp = tmax - tmin;
        if (si == 0) ball_span = sp;
        if (sh.size() <= 9) min_check_w = max(min_check_w, sp);
        W_max = max(W_max, sp);

        for (int k0 = 0; k0 < g; k0++) {
            map<pair<int,int>, int> m;
            for (auto pt : sh) {
                int t = p * pt.y - q * pt.x;
                int lag = tmax - t;
                int k = mod_pos(s * pt.x - r * pt.y + k0, g);
                m[{lag, k}]++;
            }
            Con c;
            c.span = sp;
            for (auto& [lk, mult] : m) c.terms.push_back({lk.first, lk.second, mult});
            all_cons.push_back(std::move(c));
        }
    }

    sort(all_cons.begin(), all_cons.end(), [](const Con& a, const Con& b) {
        if (a.span != b.span) return a.span < b.span;
        return a.terms < b.terms;
    });
    all_cons.erase(unique(all_cons.begin(), all_cons.end(), [](const Con& a, const Con& b) {
        return a.span == b.span && a.terms == b.terms;
    }), all_cons.end());

    vector<vector<Con>> cons_by_span(W_max + 1);
    for (auto& c : all_cons) cons_by_span[c.span].push_back(c);

    printf("GRID=%s v=(%d,%d) g=%d e1=(%d,%d) e2=(%d,%d) shapes=%zu ball_span=%d min_check_w=%d W_max=%d bits=%d\n",
           grid.c_str(), vx, vy, g, p, q, r, s, raw_shapes.size(), ball_span, min_check_w, W_max, g * W_max);
    fflush(stdout);

    if (g * W_max > 64) {
        printf("ABORT: g*W_max=%d > 64\n", g * W_max);
        return 0;
    }

    int w0 = min(W_max, ball_span);
    while (g * w0 > 20 && w0 > 1) w0--;
    if (w0 < 1) w0 = 1;

    vector<vector<CompiledCon>> init_layer_cons(w0);
    for (int lay = 0; lay < w0; lay++) {
        for (int sp = 0; sp <= lay; sp++) {
            for (const auto& c : cons_by_span[sp]) {
                init_layer_cons[lay].push_back(compile_con_g(c, lay, g));
            }
        }
    }

    Graph G;
    G.w = w0;
    vector<u64> init_states;
    auto dfs_init = [&](auto& self, int lay, u64 prefix) -> void {
        if (lay == w0) {
            if (canon_state(prefix, w0, g).first == prefix) init_states.push_back(prefix);
            return;
        }
        for (int nl = 0; nl < (1 << g); nl++) {
            bool ok = true;
            for (const auto& cc : init_layer_cons[lay]) {
                if (!check_con(cc, prefix, (u16)nl)) { ok = false; break; }
            }
            if (!ok) continue;
            self(self, lay + 1, prefix | ((u64)nl << (lay * g)));
        }
    };
    dfs_init(dfs_init, 0, 0ULL);
    sort(init_states.begin(), init_states.end());
    G.states.swap(init_states);

    vector<CompiledCon> trans_cons_w0;
    for (int sp = 0; sp <= w0; sp++) {
        for (const auto& c : cons_by_span[sp]) trans_cons_w0.push_back(compile_con_g(c, w0, g));
    }

    u32 n0 = (u32)G.states.size();
    G.head.assign(n0 + 1, 0);
    G.edges.clear();
    u64 wmask = (g * w0 == 64) ? ~0ULL : ((1ULL << (g * w0)) - 1ULL);
    for (u32 u = 0; u < n0; u++) {
        G.head[u] = (u32)G.edges.size();
        u64 st = G.states[u];
        for (int nl = 0; nl < (1 << g); nl++) {
            bool ok = true;
            for (const auto& cc : trans_cons_w0) {
                if (!check_con(cc, st, (u16)nl)) { ok = false; break; }
            }
            if (!ok) continue;
            u64 next_raw = ((st >> g) | ((u64)nl << ((w0 - 1) * g))) & wmask;
            auto [cn, ds] = canon_state(next_raw, w0, g);
            auto it = lower_bound(G.states.begin(), G.states.end(), cn);
            if (it != G.states.end() && *it == cn) {
                u32 v = (u32)(it - G.states.begin());
                G.edges.push_back({v, (u16)nl, (uint8_t)ds, (uint8_t)__builtin_popcount(nl)});
            }
        }
    }
    G.head[n0] = (u32)G.edges.size();

    vector<int> scc_id;
    int num_sccs = 0;
    trim_graph(G, scc_id, num_sccs);
    printf("  stage w=%d: raw_states=%u -> trimmed states=%zu edges=%zu sccs=%d (%.2fs)\n",
           w0, n0, G.states.size(), G.edges.size(), num_sccs, elapsed());
    fflush(stdout);

    if (G.states.empty()) {
        printf("RESULT GRID=%s v=(%d,%d) INFEASIBLE (PROVED, empty at w=%d, %.2fs)\n",
               grid.c_str(), vx, vy, w0, elapsed());
        return 0;
    }

    // Helper: Try solving MMC at current stage w, and if w < W_max, try exact early-exit!
    auto try_solve_stage = [&](int w) -> bool {
        vector<vector<u32>> scc_nodes(num_sccs);
        for (u32 u = 0; u < (u32)G.states.size(); u++) scc_nodes[scc_id[u]].push_back(u);

        vector<MMCResult> scc_res(num_sccs);
        bool have_best = false;
        int best_c = -1;
        for (int c = 0; c < num_sccs; c++) {
            if (elapsed() > time_limit) return false;
            scc_res[c] = solve_scc_mmc(G, scc_nodes[c]);
            assert(scc_res[c].proved);
            if (!have_best || scc_res[c].red_W * scc_res[best_c].red_L < scc_res[best_c].red_W * scc_res[c].red_L) {
                have_best = true;
                best_c = c;
            }
        }
        assert(have_best);
        i64 opt_W = scc_res[best_c].red_W;
        i64 opt_L = scc_res[best_c].red_L;

        if (w == W_max) {
            assert(check_cycle_all_cons(scc_res[best_c].cycle_edges, g, all_cons));
            output_solution(grid, vx, vy, g, p, q, r, s, scc_res[best_c].cycle_edges,
                            num_sccs, w, W_max, elapsed());
            return true;
        }

        // 1. Quick check: does the witness cycle ALREADY satisfy all constraints of span > w?
        if (check_cycle_all_cons(scc_res[best_c].cycle_edges, g, all_cons)) {
            output_solution(grid, vx, vy, g, p, q, r, s, scc_res[best_c].cycle_edges,
                            num_sccs, w, W_max, elapsed());
            return true;
        }

        // 2. Otherwise, build the EXACT tight subgraph T of G (all edges with zero reduced cost
        //    in SCCs achieving opt_W / opt_L), and lift T to W_max!
        Graph T;
        T.w = w;
        vector<u32> g2t(G.states.size(), UINT32_MAX);
        vector<u32> t_nodes;
        for (int c = 0; c < num_sccs; c++) {
            if (scc_res[c].red_W * opt_L == opt_W * scc_res[c].red_L) {
                for (u32 gu : scc_nodes[c]) {
                    g2t[gu] = (u32)t_nodes.size();
                    t_nodes.push_back(gu);
                    T.states.push_back(G.states[gu]);
                }
            }
        }
        // Build global Phi lookup for tight SCCs
        vector<i64> gPhi(G.states.size(), 0);
        for (int c = 0; c < num_sccs; c++) {
            if (scc_res[c].red_W * opt_L == opt_W * scc_res[c].red_L) {
                for (size_t i = 0; i < scc_nodes[c].size(); i++) {
                    gPhi[scc_nodes[c][i]] = scc_res[c].Phi[i];
                }
            }
        }
        u32 nt = (u32)t_nodes.size();
        T.head.assign(nt + 1, 0);
        for (u32 tu = 0; tu < nt; tu++) {
            u32 gu = t_nodes[tu];
            T.head[tu] = (u32)T.edges.size();
            for (u32 ei = G.head[gu]; ei < G.head[gu + 1]; ei++) {
                u32 gv = G.edges[ei].to;
                if (g2t[gv] != UINT32_MAX && scc_id[gv] == scc_id[gu]) {
                    i64 lhs = opt_L * (i64)G.edges[ei].wt + gPhi[gv] - gPhi[gu];
                    if (lhs == opt_W) {
                        Edge e = G.edges[ei];
                        e.to = g2t[gv];
                        T.edges.push_back(e);
                    }
                }
            }
        }
        T.head[nt] = (u32)T.edges.size();

        // Sort T.states and remap so binary search in lift_once works!
        vector<u32> order(nt);
        iota(order.begin(), order.end(), 0);
        sort(order.begin(), order.end(), [&](u32 a, u32 b) { return T.states[a] < T.states[b]; });
        vector<u32> inv_ord(nt);
        for (u32 i = 0; i < nt; i++) inv_ord[order[i]] = i;
        {
            Graph Ts; Ts.w = w; Ts.states.resize(nt); Ts.head.assign(nt + 1, 0);
            for (u32 i = 0; i < nt; i++) {
                u32 old_u = order[i];
                Ts.states[i] = T.states[old_u];
                Ts.head[i] = (u32)Ts.edges.size();
                for (u32 ei = T.head[old_u]; ei < T.head[old_u + 1]; ei++) {
                    Edge e = T.edges[ei];
                    e.to = inv_ord[e.to];
                    Ts.edges.push_back(e);
                }
            }
            Ts.head[nt] = (u32)Ts.edges.size();
            T = std::move(Ts);
        }

        vector<int> t_scc;
        int t_nsccs = 0;
        trim_graph(T, t_scc, t_nsccs);
        printf("    early-check at w=%d: LB=%lld/%lld (%.9f), tight states=%zu edges=%zu (%.2fs)\n",
               w, (long long)opt_W, (long long)(opt_L * g), (double)opt_W / (double)(opt_L * g),
               T.states.size(), T.edges.size(), elapsed());
        fflush(stdout);

        bool lifted_ok = true;
        for (int tw = w + 1; tw <= W_max && !T.states.empty(); tw++) {
            vector<CompiledCon> tc;
            for (const auto& c : cons_by_span[tw]) tc.push_back(compile_con_g(c, tw, g));
            string fr;
            if (!lift_once(T, g, tc, max_states / 2, time_limit, t0, t_scc, t_nsccs, fr)) {
                printf("    tight-lift stopped at tw=%d: %s\n", tw, fr.c_str());
                lifted_ok = false;
                break;
            }
        }
        if (lifted_ok && !T.states.empty()) {
            // FOUND AN EXACT OPTIMAL VALID CYCLE IN THE TIGHT SUBGRAPH!!
            vector<Edge> cyc = find_any_cycle(T);
            // Verify its exact mean equals opt_W / opt_L AND all constraints hold!
            i64 cw = 0;
            for (auto& e : cyc) cw += e.wt;
            assert(cw * opt_L == opt_W * (i64)cyc.size());
            assert(check_cycle_all_cons(cyc, g, all_cons));
            output_solution(grid, vx, vy, g, p, q, r, s, cyc, num_sccs, w, W_max, elapsed());
            return true;
        }
        printf("    tight-lift empty -> true min strictly > %lld/%lld; continuing lift\n",
               (long long)opt_W, (long long)(opt_L * g));
        fflush(stdout);
        return false;
    };

    // Check early-exit at w0 if w0 >= min_check_w
    if (use_early && w0 >= min_check_w) {
        if (try_solve_stage(w0)) return 0;
    } else if (w0 == W_max) {
        try_solve_stage(w0);
        return 0;
    }

    for (int w = w0 + 1; w <= W_max; w++) {
        string fail_reason;
        size_t prev_edges = G.edges.size();
        bool ok_lift = false;
        bool is_collapsed_terminal = false;
        vector<int> req_bits;
        if (w == W_max && can_use_reqmask_collapse(cons_by_span[w], req_bits)) {
            ok_lift = lift_final_reqmask(G, g, cons_by_span[w], req_bits, max_states, max_edges, time_limit, t0, scc_id, num_sccs, fail_reason);
            if (ok_lift) {
                printf("  stage w=%d (reqmask-collapsed): trimmed states=%zu edges=%zu sccs=%d (%.2fs)\n",
                       w, G.states.size(), G.edges.size(), num_sccs, elapsed());
                fflush(stdout);
            }
        } else if (w == W_max && cons_by_span[w].size() <= 16) {
            ok_lift = lift_final_deficits(G, g, cons_by_span[w], max_states, max_edges, time_limit, t0, scc_id, num_sccs, fail_reason);
            if (ok_lift) {
                printf("  stage w=%d (deficit-collapsed): trimmed states=%zu edges=%zu sccs=%d (%.2fs)\n",
                       w, G.states.size(), G.edges.size(), num_sccs, elapsed());
                fflush(stdout);
            }
        } else if (w < W_max && prev_edges > max_states && cons_by_span[w].size() > 0 && can_use_reqmask_collapse(cons_by_span[w], req_bits)) {
            is_collapsed_terminal = true;
            ok_lift = lift_final_reqmask(G, g, cons_by_span[w], req_bits, max_states, max_edges, time_limit, t0, scc_id, num_sccs, fail_reason);
            if (ok_lift) {
                printf("  stage w=%d (reqmask-relax-fallback): trimmed states=%zu edges=%zu sccs=%d (%.2fs)\n",
                       w, G.states.size(), G.edges.size(), num_sccs, elapsed());
                fflush(stdout);
            }
        } else {
            vector<CompiledCon> trans_cons_w;
            for (const auto& c : cons_by_span[w]) trans_cons_w.push_back(compile_con_g(c, w, g));
            ok_lift = lift_once(G, g, trans_cons_w, max_states, time_limit, t0, scc_id, num_sccs, fail_reason);
            if (ok_lift) {
                printf("  stage w=%d: trimmed states=%zu edges=%zu sccs=%d (%.2fs)\n",
                       w, G.states.size(), G.edges.size(), num_sccs, elapsed());
                fflush(stdout);
            }
        }
        if (ok_lift && G.edges.size() > max_edges) {
            printf("STOP GRID=%s v=(%d,%d) at w=%d/%d: ABORT_MEM edges=%zu > max_edges=%llu (%.2fs)\n",
                   grid.c_str(), vx, vy, w, W_max, G.edges.size(), (unsigned long long)max_edges, elapsed());
            return 0;
        }
        if (!ok_lift) {
            printf("STOP GRID=%s v=(%d,%d) at w=%d/%d: %s (prev_edges=%zu, %.2fs)\n",
                   grid.c_str(), vx, vy, w, W_max, fail_reason.c_str(), prev_edges, elapsed());
            return 0;
        }

        if (G.states.empty()) {
            printf("RESULT GRID=%s v=(%d,%d) INFEASIBLE (PROVED, empty at w=%d, %.2fs)\n",
                   grid.c_str(), vx, vy, w, elapsed());
            return 0;
        }

        if (is_collapsed_terminal) {
            vector<vector<u32>> scc_nodes(num_sccs);
            for (u32 u = 0; u < (u32)G.states.size(); u++) scc_nodes[scc_id[u]].push_back(u);
            vector<MMCResult> scc_res(num_sccs);
            int best_c = -1;
            for (int c = 0; c < num_sccs; c++) {
                if (elapsed() > time_limit) {
                    printf("STOP GRID=%s v=(%d,%d) TIMEOUT in collapsed-fallback MMC\n", grid.c_str(), vx, vy);
                    return 0;
                }
                scc_res[c] = solve_scc_mmc(G, scc_nodes[c]);
                assert(scc_res[c].proved);
                if (best_c < 0 || scc_res[c].red_W * scc_res[best_c].red_L < scc_res[best_c].red_W * scc_res[c].red_L) {
                    best_c = c;
                }
            }
            if (check_cycle_all_cons(scc_res[best_c].cycle_edges, g, all_cons)) {
                output_solution(grid, vx, vy, g, p, q, r, s, scc_res[best_c].cycle_edges,
                                num_sccs, w, W_max, elapsed());
            } else {
                printf("LOWER_BOUND GRID=%s v=(%d,%d) LB=%lld/%lld (%.9f) at collapsed w=%d/%d (witness failed span>%d, %.2fs)\n",
                       grid.c_str(), vx, vy, (long long)scc_res[best_c].red_W, (long long)(scc_res[best_c].red_L * g),
                       (double)scc_res[best_c].red_W / (double)(scc_res[best_c].red_L * g), w, W_max, w, elapsed());
            }
            return 0;
        }

        // Run early-exit check whenever w == W_max, OR (use_early && w >= min_check_w && next lift has non-empty cons or big graph)
        if (w == W_max || (use_early && w >= min_check_w && (cons_by_span[w].size() > 0 || G.edges.size() > 200000))) {
            if (try_solve_stage(w)) return 0;
        }
    }
    return 0;
}
