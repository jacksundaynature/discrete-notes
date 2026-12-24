// Checks a certificate for the lower bound "density >= p/q for every maximal packing by 1 x 3 bars that is invariant
// under the vertical translation (0,h)".  Integers only; it builds all states and transitions itself.
//   c++ -O2 -std=c++17 -o check_certificate check_certificate.cpp
//   ./check_certificate ../data/certificate_h9.txt
//   ./check_certificate ../data/certificate_h9.txt corrupt     (control: one potential is changed; must be rejected)
//
// Certificate: first line "h 3 p q S E", then S lines "state potential".  A state is a number with h digits in base 5,
// digit y (lowest first) for row y:  0 = the last cell is covered and no horizontal bar goes on;  1, 2 = a horizontal bar
// goes on for 1, 2 more cells;  3, 4 = the last 1, 2 cells are empty.  States that differ by a rotation of the rows are
// identified, and the least number represents the class.
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <fstream>
#include <string>
#include <vector>
using namespace std;
int h; long long p, q; vector<int> pw; vector<int> rep; vector<long long> phi; vector<char> have, tiled;
long long edges = 0, minslack = 1LL << 60;

bool gaps_ok(int empty) {                       // no three cyclically consecutive rows are empty
    for (int y = 0; y < h; y++) if ((empty >> y & 1) && (empty >> (y + 1) % h & 1) && (empty >> (y + 2) % h & 1)) return false;
    return true;
}
int least_rotation(int s) { int best = s, r = s; for (int i = 1; i < h; i++) { r = r / 5 + (r % 5) * pw[h - 1]; if (r < best) best = r; } return best; }
void tile(int covered) {                        // all sets of rows covered by disjoint vertical bars
    if (tiled[covered]) return;
    tiled[covered] = 1;
    if (h < 3) return;                          // a vertical bar would meet its own translate
    for (int y = 0; y < h; y++) { int b = 1 << y | 1 << (y + 1) % h | 1 << (y + 2) % h; if (!(covered & b)) tile(covered | b); }
}
// new column, rows y, y+1, ...: next state, rows with vertical cells, empty rows, number of covered cells
bool extend(int from, int rest, int y, int next, int vert, int empty, int cov) {
    if (y == h) {
        if (!tiled[vert] || !gaps_ok(empty)) return true;
        int to = rep[next];
        if (!have[to]) { printf("no potential for state %d\n", to); return false; }
        long long slack = q * cov - p * h + phi[from] - phi[to];
        edges++; if (slack < minslack) minslack = slack;
        return slack >= 0;
    }
    int d = rest % 5; rest /= 5;
    if (d == 1 || d == 2) return extend(from, rest, y + 1, next + (d - 1) * pw[y], vert, empty, cov + 1);
    if (!extend(from, rest, y + 1, next + 2 * pw[y], vert, empty, cov + 1)) return false;            // a horizontal bar starts
    if (!extend(from, rest, y + 1, next, vert | 1 << y, empty, cov + 1)) return false;               // cell of a vertical bar
    if (d == 4) return true;                                                                          // a third empty cell: forbidden
    return extend(from, rest, y + 1, next + (d == 3 ? 4 : 3) * pw[y], vert, empty | 1 << y, cov);
}
int main(int argc, char** argv) {
    if (argc < 2 || argc > 3 || (argc == 3 && strcmp(argv[2], "corrupt"))) {
        puts("usage: check_certificate file [corrupt]"); return 2;
    }
    // Bounds keep every arithmetic operation below 2.1e15 in absolute value.
    // Stream extraction rejects integers outside the long long range.
    const long long parameter_limit = 1000000000LL;
    const long long potential_limit = 1000000000000000LL;
    ifstream f(argv[1]); long long input_h, m, S, E;
    if (!(f >> input_h >> m >> p >> q >> S >> E) || m != 3 ||
        input_h < 1 || input_h > 11 || p < 1 || q < 1 ||
        p > parameter_limit || q > parameter_limit || S < 1 || E < 0) {
        puts("cannot read a supported certificate"); return 2;
    }
    h = int(input_h);
    pw.assign(h + 1, 1); for (int i = 1; i <= h; i++) pw[i] = 5 * pw[i - 1];
    int N = pw[h];
    if (S > N) { puts("too many states"); return 2; }
    rep.resize(N); phi.assign(N, 0); have.assign(N, 0);
    tiled.assign(1 << h, 0); tile(0);
    int last = -1;
    for (long long i = 0; i < S; i++) {
        long long s, v;
        if (!(f >> s >> v) || s < 0 || s >= N || have[s] ||
            v < -potential_limit || v > potential_limit) {
            puts("bad line"); return 2;
        }
        phi[s] = v; have[s] = 1; last = int(s);
    }
    string extra;
    if (f >> extra) { puts("trailing data"); return 2; }
    if (!f.eof()) { puts("read error"); return 2; }
    if (argc == 3) phi[last] += 1000;
    for (int s = 0; s < N; s++) rep[s] = least_rotation(s);
    long long states = 0;
    for (int s = 0; s < N; s++) {
        int empty = 0;
        for (int y = 0, t = s; y < h; y++, t /= 5)
            if (t % 5 >= 3) empty |= 1 << y;
        if (rep[s] != s || !gaps_ok(empty)) {
            if (have[s]) { printf("not a state: %d\n", s); return 1; }
            continue;
        }
        states++;
        if (!have[s]) { printf("no potential for state %d\n", s); return 1; }
    }
    for (int s = 0; s < N; s++)
        if (have[s] && !extend(s, s, 0, 0, 0, 0, 0)) {
            printf("h=%d REJECTED at state %d\n", h, s); return 1;
        }
    if (states != S || edges != E) {
        printf("counts differ: states %lld, transitions %lld\n", states, edges);
        return 1;
    }
    printf("h=%d bound %lld/%lld VERIFIED: states %lld, transitions %lld, least slack %lld\n",
           h, p, q, states, edges, minslack);
    return 0;
}
