// Direct colouring from the definition |f(u) n f(v)| < d(u,v), with distances from breadth-first search.
// (A) relations of all pieces with at most 5 leaves, by backtracking, against the join rule (written out here again);
// (B) all cubic Halin graphs with 3 to 11 leaves; (C) subdivisions: prism, and K_4 (the finite part of Theorem 2).
#include <bits/stdc++.h>
using namespace std;
struct G { int n = 0; vector<array<int, 2>> e; int add() { return n++; } void edge(int a, int b) { e.push_back({a, b}); } };
struct Col {                                    // exact search with the definition
  int n, K, T; vector<vector<int>> d; vector<int> f, lab, order;
  Col(const G &g, int colours) : n(g.n), K(colours), d(g.n, vector<int>(g.n, 99)), f(g.n, 0) {
    vector<vector<int>> a(n); for (auto &x : g.e) a[x[0]].push_back(x[1]), a[x[1]].push_back(x[0]);
    for (int s = 0; s < n; s++) { queue<int> q; q.push(s); d[s][s] = 0; while (!q.empty()) { int u = q.front(); q.pop(); for (int v : a[u]) if (d[s][v] == 99) d[s][v] = d[s][u] + 1, q.push(v); } }
    for (int m = 0; m < 1 << K; m++) if (__builtin_popcount(m) == 2) lab.push_back(m);
  }
  bool ok(int v, int m) { for (int u = 0; u < n; u++) if (f[u] && u != v && __builtin_popcount(f[u] & m) >= d[u][v]) return false; return true; }
  bool solve() {                                // fewest remaining labels first
    int best = -1, bc = 99; vector<int> bl;
    for (int v = 0; v < n; v++) if (!f[v]) { vector<int> c; for (int m : lab) if (ok(v, m)) c.push_back(m); if ((int)c.size() < bc) bc = c.size(), best = v, bl = c; if (!bc) return false; }
    if (best < 0) return true;
    for (int m : bl) { f[best] = m; if (solve()) return true; } f[best] = 0; return false;
  }
};
bool colourable(const G &g, int K) { Col c(g, K); if (!c.solve()) return false;
  for (int u = 0; u < g.n; u++) for (int v = 0; v < u; v++) if (__builtin_popcount(c.f[u] & c.f[v]) >= c.d[u][v]) abort(); return true; }
struct Tr { int l, r; };                        // plane binary trees as indices; 0 = leaf
vector<Tr> tr = {{-1, -1}}; vector<vector<int>> by(12);
int build(G &g, int t, vector<int> &lv) { int v = g.add(); if (!t) { lv.push_back(v); return v; }
  int a = build(g, tr[t].l, lv); g.edge(v, a); int b = build(g, tr[t].r, lv); g.edge(v, b); return v; }
G halin(int a, int b) { G g; vector<int> lv; int x = build(g, a, lv), y = build(g, b, lv); g.edge(x, y);
  for (size_t i = 0; i < lv.size(); i++) g.edge(lv[i], lv[(i + 1) % lv.size()]); return g; }
G subdivide(const G &g, const vector<int> &w) { G h; h.n = g.n; for (size_t i = 0; i < g.e.size(); i++) { int a = g.e[i][0];
  for (int j = 0; j < w[i]; j++) { int z = h.add(); h.edge(a, z); a = z; } h.edge(a, g.e[i][1]); } return h; }
typedef set<array<int, 6>> RS;                  // (root in,out, left in,out, right in,out) with root = (3,12)
// by local conditions: the outside ends are three separate vertices
RS direct(int t) { G g; vector<int> lv; int r = build(g, t, lv); for (size_t i = 0; i + 1 < lv.size(); i++) g.edge(lv[i], lv[i + 1]);
  int n = g.n; g.n += 3; g.edge(r, n); g.edge(lv[0], n + 1); g.edge(lv.back(), n + 2); Col c(g, 6); RS s;
  c.f[r] = 3; c.f[n] = 12; int a = lv[0], b = lv.back();
  // The three outside ends are at distance >= 3 from each other unless the piece is a single leaf; for a single leaf they are at distance 2.
  for (int p : c.lab) { if (c.f[a] ? c.f[a] != p : !c.ok(a, p)) continue; bool fa = !c.f[a]; c.f[a] = p;
    for (int q : c.lab) { if (c.f[b] ? c.f[b] != q : !c.ok(b, q)) continue; bool fb = !c.f[b]; c.f[b] = q;
      for (int x : c.lab) if (c.ok(n + 1, x)) { c.f[n + 1] = x; for (int y : c.lab) if (c.ok(n + 2, y)) { c.f[n + 2] = y;
        auto sv = c.f; if (c.solve()) s.insert({3, 12, p, x, q, y}); c.f = sv; c.f[n + 2] = 0; } c.f[n + 1] = 0; }
      if (fb) c.f[b] = 0; } if (fa) c.f[a] = 0; } return s; }
RS full(const RS &s) { RS o; int p[6] = {0, 1, 2, 3, 4, 5}; do { auto m = [&](int x) { int y = 0; for (int i = 0; i < 6; i++) if (x >> i & 1) y |= 1 << p[i]; return y; };
  for (auto &a : s) { array<int, 6> b; for (int i = 0; i < 6; i++) b[i] = m(a[i]); o.insert(b); } } while (next_permutation(p, p + 6)); return o; }
RS joinr(const RS &A, const RS &B) { RS s; map<array<int, 2>, vector<array<int, 4>>> L; // key: middle state of B (in, out)
  for (auto &b : B) if (b[1] == 3 && b[0] != 12) L[{b[2], b[3]}].push_back({b[0], b[4], b[5], 0});
  for (auto &a : A) if (a[1] == 3 && a[0] != 12) for (auto &b : L[{a[5], a[4]}]) if (b[0] != a[0]) s.insert({3, 12, a[2], a[3], b[1], b[2]}); return s; }
int main(int argc, char **argv) {
  by[1] = {0}; for (int k = 2; k < 12; k++) for (int i = 1; i < k; i++) for (int a : by[i]) for (int b : by[k - i]) { tr.push_back({a, b}); by[k].push_back(tr.size() - 1); }
  string part = argv[1]; int bad = 0;
  if (part == "A") { map<int, RS> F; int cnt = 0;
    for (int k = 1; k <= 5; k++) for (int t : by[k]) { RS d = direct(t); if (k > 1 && joinr(F[tr[t].l], F[tr[t].r]) != d) bad++; if (k < 5) F[t] = full(d); cnt++; if (k < 5) cout << "  leaves " << k << " size " << d.size() << "\n"; }
    cout << "A: " << cnt << " pieces with at most 5 leaves, backtracking equals the join rule, mismatches " << bad << "\n"; }
  if (part == "B") for (int k = 3; k <= 11; k++) { int c = 0, no = 0; for (int t : by[k - 1]) { c++; if (!colourable(halin(0, t), 6)) no++; }
      cout << "B: leaves " << k << ", vertices " << 2 * k - 2 << ": " << c << " plane trees planted at a leaf, not 6-colourable " << no << "\n"; if (no != (k == 3)) bad++; }
  if (part == "C") {
    G pr = halin(by[2][0], by[2][0]), k4 = halin(0, by[2][0]); int c = 0, no = 0;
    for (int m = 0; m < 19683; m++) { vector<int> w; for (int i = 0, x = m; i < 9; i++, x /= 3) w.push_back(x % 3); c++; if (!colourable(subdivide(pr, w), 6)) no++; }
    cout << "C: prism, 0 to 2 new vertices on each edge: " << c << " graphs, not 6-colourable " << no << "\n"; bad += no;
    int yes6 = 0, no6 = 0, yes7 = 0;
    for (int m = 0; m < 4096; m++) { vector<int> w; int nz = 0; for (int i = 0, x = m; i < 6; i++, x /= 4) { w.push_back(x % 4); nz += x % 4 > 0; }
      G h = subdivide(k4, w); bool q = colourable(h, 6); if (q != (nz >= 2)) bad++; q ? yes6++ : no6++; if (nz == 1) { if (!colourable(h, 7)) bad++; yes7++; } }
    bool k7 = colourable(k4, 7), k8 = colourable(k4, 8); if (k7 || !k8) bad++;
    cout << "C: K_4, 0 to 3 new vertices on each edge: 6-colourable " << yes6 << " (exactly those with at least 2 subdivided edges), not " << no6 << "\n"
         << "C: K_4 with one subdivided edge: " << yes7 << " graphs, all 7-colourable; K_4 needs 8\n"; }
  if (bad) cout << "FAILURES " << bad << "\n";
  return bad != 0;
}
