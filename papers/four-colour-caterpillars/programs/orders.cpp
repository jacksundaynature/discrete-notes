// Meet at the central cut, or identify the two central spine vertices.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <stdexcept>
#include <vector>
using U = uint64_t;
using Row = std::array<U,4>;
struct Half { Row open, closed; };
Row w, leaf;
int colors;

U dot(const Row& a, const Row& b) {
    U v = 0;
    for (int c=0; c<colors; ++c) v += a[c]*b[c];
    return v;
}

std::vector<Half> halves(int bits) {
    std::vector<Half> h(1<<bits);
    for (int mask=0; mask<(1<<bits); ++mask) {
        Row a = leaf; // obligatory outer leaf, central spine weight pending
        for (int b=bits-1; b>=0; --b) {
            if ((mask>>b)&1) {
                U all = dot(a,w);
                for (int c=0; c<colors; ++c) a[c] = all-w[c]*a[c];
            } else {
                for (int c=0; c<colors; ++c) a[c] *= leaf[c];
            }
        }
        U all = dot(a,w);
        h[mask].open = a;
        for (int c=0; c<colors; ++c)
            h[mask].closed[c] = w[c]*(all-w[c]*a[c]);
    }
    return h;
}

void scan(int n, int q, int palette, size_t expected) {
    colors = palette;
    U total = 0, power = 1;
    for (int c=0; c<colors; ++c) {
        w[c] = power;
        total += power;
        power *= q;
    }
    for (int c=0; c<colors; ++c) leaf[c] = total-w[c];
    const int len = n-3, half = len/2, size = 1<<half;
    auto h = halves(half);
    std::vector<U> keys;
    keys.reserve(((size_t(1)<<len)+(size_t(1)<<((len+1)/2)))/2);
    for (int i=0; i<size; ++i) {
        Row weighted{};
        for (int c=0; c<colors; ++c)
            weighted[c] = w[c]*h[i].open[c]*(len%2 ? leaf[c] : 1);
        for (int j=i; j<size; ++j) {
            keys.push_back(dot(weighted,h[j].open));
            if (len%2) keys.push_back(dot(h[i].closed,h[j].open));
        }
    }
    if (keys.size()!=((size_t(1)<<len)+(size_t(1)<<((len+1)/2)))/2)
        throw std::runtime_error("count");
    std::sort(keys.begin(),keys.end());
    size_t extra = 0;
    for (size_t i=1; i<keys.size(); ++i)
        if (keys[i]==keys[i-1]) ++extra;
    std::cout << n << " " << colors << " " << q << " " << keys.size()
              << " " << extra << " " << keys.front() << std::endl;
    if (extra!=expected) throw std::runtime_error("unexpected tie count");
}

int main() {
    std::cout << "order colors q representatives extras smallest_residue\n";
    scan(6,1,4,5);
    scan(12,2,3,6);
    for (int n=4; n<=32; ++n) scan(n,7,4,0);
    for (int n=4; n<=31; ++n) scan(n,2,4,n==31 ? 1 : 0);
    for (int n=4; n<=31; ++n) scan(n,5,4,0);
}
