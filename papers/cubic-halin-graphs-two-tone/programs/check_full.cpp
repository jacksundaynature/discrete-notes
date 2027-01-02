// Method 2 for the certificates: C++, relations as full subsets of 90^3, no use of the colour symmetry.
// Written from the definitions; shares no code with relations.py. Usage: check_full certificate.json
#include <bits/stdc++.h>
#include <thread>
#include <atomic>
using namespace std;
typedef bitset<90> Row;
int in_[90], out_[90], idx[64][64];            // states: disjoint pairs of 6-bit masks with two bits
struct Rel { vector<Row> v; Rel() : v(8100) {} Row &at(int root, int left) { return v[root * 90 + left]; }
             const Row &at(int root, int left) const { return v[root * 90 + left]; } };
int rv(int e) { return idx[out_[e]][in_[e]]; }
Rel Leaf() {
  Rel r;
  for (int p = 0; p < 90; p++) for (int x = 0; x < 90; x++) for (int y = 0; y < 90; y++)
    if (in_[p] == in_[x] && in_[x] == in_[y] && out_[p] != out_[x] && out_[x] != out_[y] && out_[p] != out_[y]) r.at(p, x)[y] = 1;
  return r;
}
Rel Join(const Rel &A, const Rel &B) {
  Rel r;
  for (int p = 0; p < 90; p++) for (int x = 0; x < 90; x++) if (out_[x] == in_[p] && in_[x] != out_[p])
    for (int y = 0; y < 90; y++) if (out_[y] == in_[p] && in_[y] != out_[p] && in_[y] != in_[x])
      for (int l = 0; l < 90; l++) { const Row &a = A.at(x, l); Row &o = r.at(p, l);
        for (int m = a._Find_first(); m < 90; m = a._Find_next(m)) o |= B.at(y, rv(m)); }
  return r;
}
bool JoinContains(const Rel &A, const Rel &B, const Rel &s) {   // s inside Join(A, B), stopping when a row is covered
  for (int p = 0; p < 90; p++) for (int l = 0; l < 90; l++) { Row need = s.at(p, l);
    for (int x = 0; x < 90 && need.any(); x++) if (out_[x] == in_[p] && in_[x] != out_[p])
      for (int y = 0; y < 90 && need.any(); y++) if (out_[y] == in_[p] && in_[y] != out_[p] && in_[y] != in_[x]) { const Row &a = A.at(x, l);
        for (int m = a._Find_first(); m < 90; m = a._Find_next(m)) need &= ~B.at(y, rv(m)); }
    if (need.any()) return false; }
  return true;
}
Rel SubRoot(const Rel &A) {
  Rel r;
  for (int p = 0; p < 90; p++) for (int x = 0; x < 90; x++) if (out_[x] == in_[p] && in_[x] != out_[p])
    for (int l = 0; l < 90; l++) r.at(p, l) |= A.at(x, l);
  return r;
}
Rel SubRight(const Rel &A) {
  Rel r;
  for (int p = 0; p < 90; p++) for (int l = 0; l < 90; l++) for (int m = 0; m < 90; m++) if (A.at(p, l)[m])
    for (int q = 0; q < 90; q++) if (in_[q] == out_[m] && out_[q] != in_[m]) r.at(p, l)[q] = 1;
  return r;
}
bool Inside(const Rel &s, const Rel &b) { for (int i = 0; i < 8100; i++) if ((s.v[i] & ~b.v[i]).any()) return false; return true; }
bool Close(const Rel &A, const Rel &B) {
  for (int p = 0; p < 90; p++) for (int l = 0; l < 90; l++) for (int m = 0; m < 90; m++)
    if (A.at(p, l)[m] && B.at(rv(p), rv(m))[rv(l)]) return true;
  return false;
}
Rel Parse(const string &s, size_t &i) {
  char c = s[i++];
  if (c == '.') return Leaf();
  if (c == 'u') return SubRoot(Parse(s, i));
  if (c == 'c') return SubRight(Parse(s, i));
  Rel a = Parse(s, i), b = Parse(s, i); i++; return Join(a, b);
}
int main(int argc, char **argv) {
  int k = 0;
  for (int a = 0; a < 64; a++) for (int b = 0; b < 64; b++)
    if (__builtin_popcount(a) == 2 && __builtin_popcount(b) == 2 && !(a & b)) { in_[k] = a; out_[k] = b; idx[a][b] = k++; }
  if (k != 90) return 1;
  ifstream f(argv[1]); stringstream ss; ss << f.rdbuf(); string t = ss.str(), key;
  map<string, vector<string>> S; map<string, vector<int>> I;
  for (size_t i = 0; i < t.size();) {
    if (t[i] == '"') { size_t j = t.find('"', i + 1); string w = t.substr(i + 1, j - i - 1); i = j + 1;
      if (t[i] == ':') key = w; else S[key].push_back(w); }
    else if (isdigit(t[i])) { int v = 0; while (isdigit(t[i])) v = 10 * v + t[i++] - '0'; I[key].push_back(v); }
    else i++;
  }
  vector<string> names = S["one_leaf"]; int o = names.size(), n = S["family"].size(), T = o + n;
  names.insert(names.end(), S["family"].begin(), S["family"].end());
  if (!n || (int)I["join"].size() != T * T || (int)I["sizes"].size() != n) return 1;
  bool sub = I.count("sub_root");
  vector<Rel> R(T); atomic<long> bad(0), joins(0), subs(0), pairs(0); atomic<int> nxt(0);
  for (int i = 0; i < T; i++) { size_t p = 0; R[i] = Parse(names[i], p); if (p != names[i].size()) bad++; }
  for (int i = 0; i < n; i++) { long c = 0; for (auto &w : R[o + i].v) c += w.count(); if (c != 90L * I["sizes"][i]) bad++; }
  const vector<int> J = I["join"], U = sub ? I["sub_root"] : vector<int>();
  auto work = [&] { for (int i; (i = nxt++) < T;) {
      for (int j = 0; j < T; j++) { if (!JoinContains(R[i], R[j], R[o + J.at(i * T + j)])) bad++; joins++; }
      if (i >= o) { if (sub) { if (!Inside(R[o + U.at(i - o)], SubRoot(R[i]))) bad++; subs++; }
        for (int j = o; j < T; j++) { if (!Close(R[i], R[j])) bad++; pairs++; } } } };
  vector<thread> th; for (int i = 0; i < 4; i++) th.emplace_back(work); for (auto &x : th) x.join();
  cout << "family " << n << ": " << joins << " joins, " << subs << " subdivisions, " << pairs << " closing pairs, failures " << bad << "\n";
  return bad != 0;
}
