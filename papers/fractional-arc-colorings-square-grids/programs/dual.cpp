// Exhaustive separation for square-symmetric integer weights.
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <set>
#include <stdexcept>
#include <vector>
using namespace std;

using Mask = unsigned __int128;
Mask bit(int a) { return Mask(1) << a; }
int first(Mask a) {
    uint64_t low = a;
    return low ? __builtin_ctzll(low) : 64 + __builtin_ctzll(uint64_t(a >> 64));
}
int sizeOf(Mask a) {
    return __builtin_popcountll(uint64_t(a)) + __builtin_popcountll(uint64_t(a >> 64));
}
struct Search {
    int n, limit, value[121]{}, chosen[22]{}, room[22]{};
    Mask axis[22]{}, line[121][121]{}, board = 0;
    long long calls = 0, leaves = 0;
    int largest = -1;
    long long half = 0;
    set<vector<int>> profiles;
    Search(int side, int cap, const vector<int>& weights) : n(side), limit(cap) {
        for (int a=0; a<n*n; ++a) {
            board |= bit(a);
            axis[a/n] |= bit(a);
            axis[n+a%n] |= bit(a);
            int x = min(a/n,n-1-a/n), y = min(a%n,n-1-a%n);
            if (x>y) swap(x,y);
            int m = (n+1)/2;
            value[a] = weights.at(x*m-x*(x+1)/2+y);
            for (int b=0; b<n*n; ++b) if (b!=a)
                for (int c=0; c<n*n; ++c)
                    if ((b/n-a/n)*(c%n-a%n)==(c/n-a/n)*(b%n-a%n))
                        line[a][b] |= bit(c);
        }
        fill(room, room+2*n, 2);
    }
    Mask add(int a, int count, Mask available) {
        for (int i=0; i<count; ++i) available &= ~line[a][chosen[i]];
        chosen[count] = a;
        return available & ~bit(a);
    }
    // Scores for consecutive row segments, indexed by the available columns.
    int best[9][512]{};
    void prepare() {
        for (int r=0; r<n; ++r)
            for (int m=0; m<(1<<n); ++m) {
                int hi=0, lo=0;
                for (int j=0; j<n; ++j) if (m & (1<<j)) {
                    int w = value[r*n+j];
                    if (w>hi) {lo=hi; hi=w;}
                    else lo=max(lo,w);
                }
                best[r][m]=hi+lo;
            }
    }
    // Branch on the least available point. The availability mask has no
    // third point of any already selected pair, including horizontal pairs.
    bool violates(Mask available, int count, int score) {
        ++calls;
        if (score>limit) return true;
        if (!available) return false;
        int a=first(available);
        int bound=score;
        for (int r=a/n; r<n; ++r)
            bound += best[r][int((available >> (r*n)) & ((1<<n)-1))];
        if (bound<=limit) return false;
        if (violates(add(a,count,available),count+1,score+value[a])) return true;
        return violates(available ^ bit(a),count,score);
    }
    // Fill a row or column with fewest remaining completions.
    void full(Mask available, int count, int score) {
        ++calls;
        if (count==2*n) {
            ++leaves;
            largest=max(largest,score);
            int top=0;
            vector<int> profile(21);
            for (int i=0; i<count; ++i) {
                int a=chosen[i];
                if (a<n) top+=a;
                int x=min(a/n,n-1-a/n), y=min(a%n,n-1-a%n);
                if (x>y) swap(x,y);
                ++profile[x*6-x*(x+1)/2+y];
            }
            if (top<n) ++half;
            profiles.insert(profile);
            return;
        }
        int pick=-1, ways=1000;
        for (int i=0; i<2*n; ++i) if (room[i]) {
            int k=sizeOf(available & axis[i]);
            if (k<room[i]) return;
            int choices=room[i]==1 ? k : k*(k-1)/2;
            if (choices<ways) {ways=choices; pick=i;}
        }
        Mask options=available & axis[pick];
        while (options) {
            int a=first(options);
            options ^= bit(a);
            --room[a/n];
            --room[n+a%n];
            Mask next=add(a,count,available);
            if (!room[pick]) full(next,count+1,score+value[a]);
            else {
                for (Mask rest=options & next; rest; rest &= rest-1) {
                    int b=first(rest);
                    --room[b/n];
                    --room[n+b%n];
                    full(add(b,count+1,next),count+2,score+value[a]+value[b]);
                    ++room[b/n];
                    ++room[n+b%n];
                }
            }
            ++room[a/n];
            ++room[n+a%n];
        }
    }
};
int main() {
    vector<vector<int>> data = {
        {3,8,2,1,2},
        {5,32,5,4,2,3,2,4},
        {6,8,0,1,0,2,1,0},
        {7,46,4,2,4,2,3,3,3,6,4,7},
        {9,2484,160,146,131,118,96,142,137,152,120,124,157,147,172,172,188},
        {11,462,22,21,22,21,19,18,22,22,21,19,19,22,22,22,20,22,22,21,22,22,22}
    };
    for (const auto& d:data) {
        int n=d[0], D=d[1], total=0;
        Search s(n,D,vector<int>(d.begin()+2,d.end()));
        for (int a=0; a<n*n; ++a) total+=s.value[a];
        cout << "n=" << n << " sum=" << total << " D=" << D;
        if (n==11) {
            s.full(s.board,0,0);
            cout << " full=" << s.leaves << " maximum=" << s.largest
                 << " top-sum<11=" << s.half << " profiles=" << s.profiles.size();
            if (s.leaves!=1120 || s.largest!=D || s.largest<=D-1 ||
                21*(*max_element(s.value,s.value+n*n))>D) return 1;
        } else {
            s.prepare();
            if (s.violates(s.board,0,0)) return 1;
            --s.limit;
            if (!s.violates(s.board,0,0)) return 1;
        }
        cout << " calls(including control)=" << s.calls << " D-1 rejected" << endl;
    }
}
