// C++17. Exact tests, with zero-based letters and starts.
#include <algorithm>
#include <deque>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;

constexpr int n = 28, h = n-1, K = 6500, S = 128;
using Word = vector<int>;

void require(bool ok, const string& message) {
    if (!ok) throw runtime_error(message);
}

Word decode(const string& bits, int size) {
    deque<int> queue;
    for (int i = size-2; i >= 0; --i) queue.push_back(i);
    int spare = size-1;
    Word w;
    for (char bit : bits) {
        int letter = queue.front();
        queue.pop_front();
        if (bit == '1') swap(spare, letter);
        queue.push_back(letter);
        w.push_back(letter);
    }
    return w;
}

// Compare equal factors of lengths 1 and 2 with the nearest earlier
// occurrence. For length >= 3 use all pairs having equal first triples.
bool pure(const Word& w, int size) {
    int H = size-1, len = int(w.size());
    vector<int> single(size, -size), pair_start(size*size, -2*size);
    vector<int> head(size*size*size, -1), previous(len);
    for (int i = 0; i < len; ++i) {
        int a = w[i];
        if (i-single[a] < H) return false;
        single[a] = i;
        if (i+1 >= len) continue;
        int ab = size*a+w[i+1];
        if (i-pair_start[ab] <= 2*H) return false;
        pair_start[ab] = i;
        if (i+2 >= len) continue;
        int abc = size*ab+w[i+2];
        previous[i] = head[abc];
        head[abc] = i;
        for (int j = previous[i]; j >= 0; j = previous[j]) {
            int r = 3;
            while (i+r < len && w[i+r] == w[j+r]) ++r;
            if (H*r >= i-j) return false;
        }
    }
    return true;
}

// Independent definition: compute the least period of each nonempty factor.
bool literal(const Word& w, int H) {
    for (int i = 0; i < int(w.size()); ++i) {
        for (int len = 1; i+len <= int(w.size()); ++len) {
            int p = 1;
            while (!equal(w.begin()+i, w.begin()+i+len-p, w.begin()+i+p)) ++p;
            if (H*len > (H+1)*p || (H*len == (H+1)*p && p != H)) return false;
        }
    }
    return true;
}

struct Windows {
    map<string,int> offsets;
    bool accept(const string& bits, int start) {
        return offsets.emplace(bits.substr(start,S), start % K).first->second == start % K;
    }
};

bool lengths(int a, int b, int c) {
    return K+1 >= n*(S+h-1) && K > h*(max(a+b,c)+h);
}

int main(int argc, char** argv) {
    require(argc == 2, "expected one certificate");
    ifstream in(argv[1]);
    vector<string> blocks;
    string line;
    while (getline(in,line)) {
        require(line.size() == K && line.find_first_not_of("01") == string::npos, "bad row");
        blocks.push_back(line);
    }
    require(in.eof() && blocks.size() == 58 &&
            set<string>(blocks.begin(),blocks.end()).size() == 58, "bad certificate");
    require(decode("10",5) == Word{4,2}, "decoder example");
    int tested = 0;
    for (int k = 1; k < (1<<13); ++k) {
        string x;
        for (int v = k; v > 1; v >>= 1) x += char('0'+(v&1));
        Word w = decode(x,5);
        require(pure(w,5) == literal(w,4), "least-period discrepancy");
        ++tested;
    }
    cout << "n=5 binary inputs of lengths 0..12 compared with least periods: " << tested << "\n";
    string damaged = blocks[0] + blocks[2];
    damaged.replace(K-1,2,"00");
    require(!pure(decode(damaged,n),n), "missed boundary match");
    Windows test;
    string altered = blocks[1];
    altered.replace(1,S,blocks[0],0,S);
    require(test.accept(blocks[0],0) && !test.accept(altered,1), "missed shift");
    require(lengths(106,107,107) && !lengths(107,107,107), "length boundary");
    cout << "Rejected controls: 00 across join, copied window at shift 1, L=214 (213 passes)\n";

    Windows windows;
    for (const string& a : blocks)
        for (int i = 0; i+S <= K; ++i)
            require(windows.accept(a,i), "internal conflict");
    int prefix = 0, suffix = 0, longest = 0, joins = 0;
    for (int i = 0; i < 58; ++i) {
        for (int j = 0; j < 58; ++j) {
            if (i/2 == j/2) continue;
            const string& a = blocks[i];
            const string& b = blocks[j];
            string x = a+b;
            require(pure(decode(x,n),n), "impure join " + to_string(i) + "," + to_string(j));
            for (int t = K-S+1; t < K; ++t)
                require(windows.accept(x,t), "crossing conflict");
            int run = 0;
            for (int t = 0; t < K; ++t) {
                run = a[t] == b[t] ? run+1 : 0;
                if (run == t+1) prefix = max(prefix,run);
                longest = max(longest,run);
            }
            suffix = max(suffix,run);
            ++joins;
        }
    }
    int L = max(prefix+suffix,longest);
    require(joins == 3248 && lengths(prefix,suffix,longest), "criterion failed");
    cout << "n=28 blocks=" << blocks.size() << " ordered joins=" << joins
         << " pure=" << joins << "\n";
    cout << "window descriptions=" << 58*(K-S+1)+joins*(S-1)
         << " distinct=" << windows.offsets.size() << " conflicts=0\n";
    cout << "a=" << prefix << " b=" << suffix << " c=" << longest << " L=" << L << "\n";
    cout << "K+1-nD=" << K+1-n*(S+h-1) << " K-h(L+h)=" << K-h*(L+h) << "\n";
}
