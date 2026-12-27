// Zero is an unassigned car. Read the least significant nibble first.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using Word = uint64_t;
constexpr int limit = 15;
const int ceilings[] = {1,1,2,4,8,17,36,75,160,351,726,1600,3365,7600,16500,36000};
Word fact[limit+1], rejected, leaves;
int n, best, cutoff;
int minima[limit+1] = {1};
bool use_table;
vector<vector<int>> winners;

// A fixed size cache. A collision replaces the old entry.
constexpr unsigned slots = 1u << 23;
Word keys[slots];
int values[slots];

int count_bound(int m, int k, Word w) {
    if (!k) return 1;
    if (m == cutoff) return use_table ? minima[k] : 1 << (k-1);
    // Cache only children. At most 13 labels fit below the three fields.
    Word key = (Word(cutoff)<<52) + (Word(m) << 60) + (Word(k) << 56) + w;
    unsigned slot = (key * 11400714819323198485ULL) >> (64-23);
    if (m < 14 && keys[slot] == key) return values[slot];
    int pos = 0;
    while (pos < k && int((w >> (4*pos)) & 15) != m) ++pos;
    int sum = pos == k ? count_bound(m-1,k,w) : 0;
    for (int j=k-1; j>=0 && sum<=best; --j) {
        Word prefix = w & ((Word(1) << (4*j))-1);
        if (pos < j) {
            Word moved = (w >> (4*j)) & 15;
            prefix ^= (Word(m) ^ moved) << (4*pos);
        }
        sum += count_bound(m-1,j,prefix);
    }
    if (m < 14) {
        keys[slot] = key;
        values[slot] = sum;
    }
    return sum;
}

Word nodes[limit+1];
void search(int m, Word w) {
    ++nodes[n-m];
    cutoff = m;
    int score = m == n ? 1 : count_bound(n,n,w);
    if (score > best) {
        rejected += fact[m];
        return;
    }
    if (m == 0) {
        ++leaves;
        if (score < best) {
            best = score;
            winners.clear();
        }
        vector<int> row;
        for (int j=0; j<n; ++j) row.push_back((w >> (4*j)) & 15);
        winners.push_back(row);
        return;
    }
    for (int i=0; i<n; ++i) {
        int j = use_table ? i : n-1-i;
        if (((w >> (4*j)) & 15) == 0)
            search(m-1, w + (Word(m) << (4*j)));
    }
}

int main(int argc, char **) {
    use_table = argc > 1;
    fact[0] = 1;
    int cumulative = 1;
    for (n=1; n<=limit; ++n) {
        fact[n] = n*fact[n-1];
        best = !use_table && n==12 ? 3400 : ceilings[n];
        fill_n(nodes,limit+1,0);
        winners.clear();
        leaves = rejected = 0;
        fill_n(keys, slots, 0);
        search(n,0);
        assert(!winners.empty() && leaves + rejected == fact[n]);
        minima[n] = best;
        cumulative += best;
        sort(winners.begin(),winners.end());
        cout << n << " " << best << " " << cumulative << " " << leaves << " " << rejected;
        for (auto &row : winners) {
            cout << " ";
            for (int i=0; i<n; ++i) cout << (i ? "," : "") << row[i];
        }
        cout << endl;
        if (n==12 && !use_table) {
            Word expected[] = {1,12,132,1320,10638,51416,116704,124998,72110,15832,1050,58,4};
            assert(equal(nodes,nodes+13,expected));
        }
    }
}
