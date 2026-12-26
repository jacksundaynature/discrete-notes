// Exhaustive search with forward checking.  usage: enum k N
// Colours [N] with R,B sum-free and no x+y+(k-2)z=t in G.  Counts all labelled
// colourings, and among them those with k green numbers summing to a green number.
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <bitset>
#include <cstring>
#include <algorithm>
using std::vector;
int k, N; unsigned long long total = 0, extra = 0, nodes = 0;
vector<vector<int>> sup[3];          // forbidden supports (distinct entries)
vector<vector<int>> at[3];           // supports containing n
struct State { unsigned char dom[512]; };
static bool is_fixed(unsigned char d) { return d == 1 || d == 2 || d == 4; }
bool propagate(State &s, vector<int> &q) {      // q: newly fixed positions
    while (!q.empty()) {
        int n = q.back(); q.pop_back();
        int c = s.dom[n] == 1 ? 0 : s.dom[n] == 2 ? 1 : 2;
        for (int id : at[c][n]) {
            int open = 0, cnt = 0; bool safe = false;
            for (int m : sup[c][id]) {
                if (!(s.dom[m] & (1 << c))) { safe = true; break; }
                if (s.dom[m] != (1 << c)) { open = m; if (++cnt > 1) break; }
            }
            if (safe || cnt > 1) continue;
            if (cnt == 0) return false;
            s.dom[open] &= ~(1 << c);
            if (!s.dom[open]) return false;
            if (is_fixed(s.dom[open])) q.push_back(open);
        }
    }
    return true;
}
bool has_green_sum(const State &s) {
    std::bitset<512> g, reach;
    for (int n = 1; n <= N; n++) if (s.dom[n] == 4) g[n] = 1;
    reach = g;                                   // sums of j green numbers
    for (int j = 2; j <= k; j++) {
        std::bitset<512> next;
        for (int a = 1; a <= N; a++) if (g[a]) next |= reach << a;
        reach = next;
    }
    for (int n = 1; n <= N; n++) if (reach[n] && g[n]) return true;
    return false;
}
void go(State &s) {
    nodes++;
    int best = 0, size = 4;                      // fewest options, then smallest
    for (int n = 1; n <= N; n++) {
        int d = __builtin_popcount(s.dom[n]);
        if (d > 1 && d < size) { best = n; size = d; if (d == 2) break; }
    }
    if (!best) { total++; if (has_green_sum(s)) extra++; return; }
    for (int c = 0; c < 3; c++) if (s.dom[best] & (1 << c)) {
        State t = s; t.dom[best] = 1 << c; vector<int> q{best};
        if (propagate(t, q)) go(t);
    }
}
void add(int c, vector<int> v) {
    std::sort(v.begin(), v.end()); v.erase(std::unique(v.begin(), v.end()), v.end());
    int id = sup[c].size(); sup[c].push_back(v);
    for (int m : v) at[c][m].push_back(id);
}
int main(int argc, char **argv) {
    k = atoi(argv[1]); N = atoi(argv[2]);
    for (int c = 0; c < 3; c++) at[c].assign(N + 1, {});
    for (int x = 1; x <= N; x++) for (int y = x; x + y <= N; y++) {
        add(0, {x, y, x + y}); add(1, {x, y, x + y});
        for (int z = 1; x + y + (k - 2) * z <= N; z++) add(2, {x, y, z, x + y + (k - 2) * z});
    }
    State s; memset(s.dom, 7, sizeof s.dom);
    s.dom[1] = 6;                                // colour of 1 is not red (R/B swap)
    go(s);
    printf("k=%d N=%d colour(1)!=R: colourings=%llu with_green_k_sum=%llu nodes=%llu\n", k, N, total, extra, nodes);
}
