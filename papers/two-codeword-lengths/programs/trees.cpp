// Binary full trees, ranked by the two subtree ranks. No automaton minimization.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <stdexcept>
#include <string>
#include <unordered_set>
#include <vector>

using namespace std;
using Mask = uint32_t;
int counts[6] = {1};
Mask bit(int i) { return Mask(1) << i; }
void require(bool ok) {
    if (!ok) throw runtime_error("failed tree check");
}

// Heap indices start at 1. A set bit denotes an internal node.
Mask tree(int h, int rank, int node = 1) {
    if (!rank) return 0;
    int base = counts[h-1];
    return bit(node) | tree(h-1, (rank-1)/base, 2*node)
                     | tree(h-1, (rank-1)%base, 2*node+1);
}

struct Decoder {
    Mask all, child[2] = {}, finish[2] = {};
    int height = 0, minimum = 6, pure[2] = {};
    unsigned lengths = 0;
    explicit Decoder(Mask states) : all(states) {
        for (int i=1; i<=31; ++i) {
            if (!(states & bit(i))) continue;
            int depth = 32 - __builtin_clz(unsigned(i));
            for (int a=0; a<2; ++a) {
                int j=2*i+a;
                if (j<=31 && (states & bit(j))) {
                    child[a] |= bit(j);
                } else {
                    finish[a] |= bit(i);
                    lengths |= bit(depth);
                    minimum = min(minimum,depth);
                    height = max(height,depth);
                    if (j==(1<<depth)+a*((1<<depth)-1)) pure[a]=depth;
                }
            }
        }
    }

    Mask image(Mask s, int a) const {
        Mask out=0;
        while (s) {
            int i=__builtin_ctz(s);
            s &= s-1;
            int j=2*i+a;
            out |= (j<=31 && (all & bit(j))) ? bit(j) : bit(1);
        }
        return out;
    }

    // Predecessors are the parents of internal targets of the right parity,
    // plus parents of leaves if the target contains the empty prefix.
    Mask preimage(Mask s, int a) const {
        Mask out=(s & bit(1)) ? finish[a] : 0;
        for (Mask t=s & child[a]; t; t &= t-1)
            out |= bit(__builtin_ctz(t)/2);
        return out;
    }

    int distance(bool reverse) const {
        vector<Mask> queue{reverse ? bit(1) : all};
        unordered_set<Mask> seen{queue[0]};
        size_t head=0;
        for (int d=0; head<queue.size(); ++d) {
            size_t end=queue.size();
            while (head<end) {
                Mask s=queue[head++];
                if (reverse ? s==all : !(s & (s-1))) return d;
                for (int a=0; a<2; ++a) {
                    Mask t=reverse ? preimage(s,a) : image(s,a);
                    if (t && seen.insert(t).second) queue.push_back(t);
                }
            }
        }
        return -1;
    }

    bool resets(const string& w) const {
        Mask s=all;
        for (char a:w) s=image(s,a-'0');
        return s==bit(1);
    }
};

Mask from_short(int k, const vector<string>& leaves, int i=1, string p="") {
    if (int(p.size())==k || find(leaves.begin(),leaves.end(),p)!=leaves.end()) return 0;
    return bit(i) | from_short(k,leaves,2*i,p+"0") | from_short(k,leaves,2*i+1,p+"1");
}

struct Stats {
    int count=0, failures=0, best=-1, ties=0;
    void add(int d) {
        ++count;
        if (d<0) { ++failures; return; }
        if (d>best) { best=d; ties=0; }
        if (d==best) ++ties;
    }
};

int main() {
    for (int k=1; k<=5; ++k) counts[k]=1+counts[k-1]*counts[k-1];
    cout << "k trees unsync max ties restricted unsync max ties two-length\n";
    for (int k=2; k<=5; ++k) {
        Stats total,restricted;
        int pairs=0;
        Mask first=from_short(k,{string(k-1,'0')});
        Mask second=from_short(k,{string(k-1,'1')});
        for (int r=1; r<counts[k]; ++r) {
            Decoder c(tree(k,r));
            if (c.height!=k) continue;
            int d=c.distance(false);
            require(d==c.distance(true));
            total.add(d);
            int bound=2*(k-1)*(k-1)-1;
            require(d<=bound);
            require((d==bound)==(c.all==first || c.all==second));
            if (k==4 && c.minimum==2 && c.pure[0]==2 && d>=0) {
                // Try the short middle word between two copies of 000.
                bool found=false;
                for (int j=1; j<4096 && !found; ++j) {
                    string middle;
                    for (int i=j; i>1; i/=2) middle += char('0'+i%2);
                    found=c.resets("000"+middle+"000");
                }
                require(found);
            }
            if (c.minimum<k-1 && 2*min(c.pure[0],c.pure[1])>k+1)
                restricted.add(d);
            if (__builtin_popcount(c.lengths)==2) {
                ++pairs;
                int m=c.minimum;
                if (gcd(m,k)>1) {
                    require(d==-1);
                } else {
                    int limit=2*m*k-k-m;
                    bool power=c.all==from_short(k,{string(m,'0')}) ||
                               c.all==from_short(k,{string(m,'1')});
                    require(d>=0 && d<=limit && ((d==limit)==power));
                }
            }
        }
        require(total.count==counts[k]-counts[k-1]);
        cout << k << ' ' << total.count << ' ' << total.failures << ' '
             << total.best << ' ' << total.ties << ' ' << restricted.count << ' '
             << restricted.failures << ' ' << restricted.best << ' ' << restricted.ties
             << ' ' << pairs << '\n';
    }
    for (int k=2; k<=5; ++k) {
        Decoder uniform(from_short(k,{}));
        require(uniform.distance(false)==-1 && uniform.distance(true)==-1);
        Decoder slow(from_short(k,{string(k-1,'0')}));
        int budget=2*(k-1)*(k-1)-2;
        require(slow.distance(false)>budget && slow.distance(true)>budget);
    }
    Decoder a(from_short(4,{"000","001","011","10"}));
    Decoder b(from_short(5,{"0000","001","0100","0110","1000","1100"}));
    require(a.distance(false)==10 && a.resets("0111001110"));
    require(b.distance(false)==20 && b.resets("00101000011110010100"));
    Decoder example(from_short(5,{"000"}));
    require(example.distance(false)==22 && example.resets("0001111100000011111000"));
    cout << "Forward and reverse distances agree. Examples 10, 20, 22 passed.\n"
         << "Uniform codes and one-letter-too-small budgets rejected at heights 2..5.\n";
}
