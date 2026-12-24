// Computes a certificate for check_certificate.cpp: integer potentials for the bound "density >= p/q for maximal packings by
// 1 x 3 bars invariant under (0,h)", by shortest paths (label correcting) in the graph of columns.
//   c++ -O2 -std=c++17 -o make_certificate make_certificate.cpp
//   ./make_certificate 9 16 27 > certificate_h9.txt
// The output need not be trusted: check_certificate.cpp tests it without using this program.
// If the bound is false, no potential exists.  The program then stops with status 1 for small h, but it may run very long for
// large h (with h = 9 and 3/5 it had not stopped after a minute).
// State digits, one per row: 0 = after a covered cell; 1, 2 = horizontal bar goes on; 3, 4 = one, two empty cells.
#include <algorithm>
#include <cstdio>
#include <cstdlib>
#include <deque>
#include <vector>
using namespace std;
int h, N; vector<int> pw, canon, idx, reps, off, to; vector<unsigned char> cov;
bool gaps_ok(int e) { for (int y = 0; y < h; y++) { bool all = true; for (int k = 0; k < 3; k++) all &= (e >> (y + k) % h) & 1; if (all) return false; } return true; }
bool runs_ok(int v) {                           // every cyclic run of vertical cells has length divisible by three
    if (!v) return true;
    if (v == (1 << h) - 1) return h % 3 == 0;
    for (int y = 0; y < h; y++) if ((v >> y & 1) && !(v >> (y + h - 1) % h & 1)) { int len = 0; while (v >> (y + len) % h & 1) len++; if (len % 3) return false; }
    return true;
}
void emit(int y, int code, int v, int e, int c, const vector<int>& d) {
    if (y == h) { if (gaps_ok(e) && runs_ok(v)) { to.push_back(idx[canon[code]]); cov.push_back(c); } return; }
    int a = d[y];
    if (a == 1 || a == 2) { emit(y + 1, code + (a - 1) * pw[y], v, e, c + 1, d); return; }
    emit(y + 1, code + 2 * pw[y], v, e, c + 1, d);
    if (a != 4) emit(y + 1, code + (a == 3 ? 4 : 3) * pw[y], v, e | 1 << y, c, d);
    emit(y + 1, code, v | 1 << y, e, c + 1, d);
}
int main(int argc, char** argv) {
    if (argc != 4) { fprintf(stderr, "usage: make_certificate h p q\n"); return 2; }
    h = atoi(argv[1]); int p = atoi(argv[2]), q = atoi(argv[3]);
    if (h < 1 || h > 11) return 2;
    pw.assign(h + 1, 1); for (int y = 1; y <= h; y++) pw[y] = 5 * pw[y - 1];
    N = pw[h]; canon.resize(N); idx.assign(N, -1);
    for (int s = 0; s < N; s++) {
        int r = s, c = s, e = 0, t = s;
        for (int y = 0; y < h; y++) { if (t % 5 >= 3) e |= 1 << y; t /= 5; r = r / 5 + (r % 5) * pw[h - 1]; c = min(c, r); }
        canon[s] = c; if (c == s && gaps_ok(e)) { idx[s] = reps.size(); reps.push_back(s); }
    }
    for (int s : reps) { off.push_back(to.size()); vector<int> d(h); int t = s; for (int y = 0; y < h; y++) { d[y] = t % 5; t /= 5; } emit(0, 0, 0, 0, 0, d); }
    off.push_back(to.size());
    int n = reps.size(); vector<long long> d(n, 0); vector<int> depth(n, 0); vector<char> inq(n, 1); deque<int> Q; for (int i = 0; i < n; i++) Q.push_back(i);
    while (!Q.empty()) {
        int u = Q.front(); Q.pop_front(); inq[u] = 0;
        for (int e = off[u]; e < off[u + 1]; e++) {
            int v = to[e]; long long z = d[u] + q * cov[e] - p * h;
            if (z < d[v]) {
                d[v] = z; depth[v] = depth[u] + 1;
                if (depth[v] >= n) { fprintf(stderr, "a cycle of density below %d/%d exists\n", p, q); return 1; }
                if (!inq[v]) { if (!Q.empty() && d[v] < d[Q.front()]) Q.push_front(v); else Q.push_back(v); inq[v] = 1; }
            }
        }
    }
    printf("%d 3 %d %d %d %d\n", h, p, q, n, int(to.size()));
    for (int i = 0; i < n; i++) printf("%d %lld\n", reps[i], d[i]);
    return 0;
}
