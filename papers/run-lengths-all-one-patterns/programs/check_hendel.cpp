// Direct checks for the sequences s_m (parity of the number of overlapping occurrences of 1^m in binary n).
// s_m is computed from the definition by bit operations; no lemma of the paper or of this note is used for it.
// Build: c++ -O2 -std=c++17 check_hendel.cpp -o check_hendel ; run: ./check_hendel [3 12]
#include <cstdio>
#include <cstdlib>
#include <cstdint>
#include <vector>
#include <set>
#include <algorithm>
using std::vector; using std::set;

static vector<uint8_t> make(int m, size_t L) {
  vector<uint8_t> s(L);
  for (size_t n = 0; n < L; n++) {
    uint64_t y = n;
    for (int j = 1; j < m; j++) y &= (uint64_t)n >> j;
    s[n] = __builtin_popcountll(y) & 1;
  }
  return s;
}

// lengths of complete maximal runs (the run touching the end of the prefix is ignored)
static void runs(const vector<uint8_t>& s, set<size_t>& zero, set<size_t>& one) {
  size_t a = 0;
  for (size_t n = 1; n < s.size(); n++)
    if (s[n] != s[a]) { (s[a] ? one : zero).insert(n - a); a = n; }
}

static bool zrun(const vector<uint8_t>& s, size_t b, size_t k) {
  if (b + k >= s.size() || (b > 0 && s[b - 1] != 1) || s[b + k] != 1) return false;
  for (size_t j = 0; j < k; j++) if (s[b + j]) return false;
  return true;
}

// all p with s[p..p+K-1] == s[p+K..p+2K-1] inside the prefix
static vector<size_t> squares(const vector<uint8_t>& s, size_t K) {
  vector<size_t> r; size_t same = 0;
  for (size_t n = 0; n + K < s.size(); n++) {
    same = (s[n] == s[n + K]) ? same + 1 : 0;
    if (same >= K) r.push_back(n + 1 - K);
  }
  return r;
}

int main(int argc, char** argv) {
  int lo = argc > 2 ? atoi(argv[1]) : 3, hi = argc > 2 ? atoi(argv[2]) : 12;
  int fails = 0;
  for (int m = lo; m <= hi; m++) {
    size_t N = (size_t)1 << m, B = N / 2;
    int e = std::min(2 * m + 7, 27);
    size_t L = (size_t)1 << e;
    vector<uint8_t> s = make(m, L);

    set<size_t> R;
    for (int j = 0; j < m; j++) R.insert((size_t)1 << j);
    R.insert(B + 1); R.insert(N);
    for (int j = 0; j <= m - 2; j++) R.insert(N - ((size_t)1 << j));
    set<size_t> z, o; runs(s, z, o);
    bool okZ = (z == R);
    bool okO = std::includes(R.begin(), R.end(), o.begin(), o.end());
    // controls: a list with one element removed, and the runs of another sequence (s_{m+1}), must be rejected
    set<size_t> R2 = R; R2.erase(B + 1);
    set<size_t> z2, o2; runs(make(m + 1, L), z2, o2);
    bool ctrl = (z != R2) && (z2 != R);

    // Table 6 of Hendel (witness positions)
    bool tab = zrun(s, 8 * N - 1, N) && zrun(s, (B - 1) * N, B) && zrun(s, (N - 1) * (2 * N + 1), B + 1);
    for (int i = 0; i <= m - 2; i++) {
      size_t p = (size_t)1 << i;
      tab = tab && zrun(s, 2 * p * (2 * N - 1), p) && zrun(s, (p - 1) * N, N - p);
    }
    bool tabctrl = !zrun(s, 8 * N, N);
    printf("m=%2d L=2^%d zero-run lengths=%zu (predicted %zu) equal=%d one-runs-subset=%d table6=%d controls=%d\n",
           m, e, z.size(), R.size(), okZ, okO, tab, ctrl && tabctrl);
    fails += !(okZ && okO && tab && ctrl && tabctrl);

    // squares of order 2^i, i >= m-1
    // only orders for which both positions of Lemma 11 lie inside the prefix
    for (int i = m - 1; i <= m + 5; i++) {
      size_t K = (size_t)1 << i, D = K / B;
      if (D * ((N - 1) * 4 * N - 1) + 2 * K > L) break;
      vector<size_t> got = squares(s, K), want, loose, extra;
      for (size_t a = 0;; a++) {
        size_t b = (a + 1) * N - 1, p = D * b;
        if (p + 2 * K > L) break;
        loose.push_back(p);
        if (s[b] == s[a + 1]) {
          if (a % 2 == 1) want.push_back(p);   // the criterion of Theorem 2
          else extra.push_back(p);             // same equality with a even: must give no square
        }
      }
      bool none = !extra.empty();
      for (size_t p : extra) none = none && !std::binary_search(got.begin(), got.end(), p);
      set<vector<uint8_t>> words;
      for (size_t p : got) words.insert(vector<uint8_t>(s.begin() + p, s.begin() + p + K));
      bool compl_ = words.size() == 2;
      if (compl_) {
        auto x = *words.begin(), y = *words.rbegin();
        for (size_t j = 0; j < K; j++) compl_ = compl_ && (x[j] != y[j]);
      }
      size_t b1 = D * (2 * N - 1), b2 = D * ((N - 1) * 4 * N - 1);
      bool lem = true;  // positions of Lemma 11, when both squares fit in the prefix
      {
        lem = std::binary_search(got.begin(), got.end(), b1) && std::binary_search(got.begin(), got.end(), b2);
        for (size_t j = 0; j < K; j++) lem = lem && (s[b1 + j] != s[b2 + j]);
      }
      bool ok = got == want && lem && got != loose && none && compl_;
      printf("   i=%2d occurrences=%zu positions=%d distinct-words=%zu complements=%d lemma11=%d control=%d\n",
             i, got.size(), got == want, words.size(), compl_, lem, got != loose && none);
      fails += !ok;
    }
    fflush(stdout);
  }
  printf("failures=%d\n", fails);
  return fails != 0;
}
