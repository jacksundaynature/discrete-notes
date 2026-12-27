// Enumerate labelled injections on two cycles, with a marked collision.
#include <algorithm>
#include <array>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;

constexpr int n = 11;
using Map = array<int,n>;
using Mask = unsigned;
using Counts = array<long long,6>;
Map b, back, a;
int m, d;
Counts row;
vector<int> lefts, rights;
vector<Mask> masks[6];

// Until a triple appears, inverse images of single states have size at most two.
// Store only pairs. At depth one these are the collision fibres.
void inspect() {
    ++row[2];
    Mask inv[n] = {};
    for (int i=0;i<n;i++) inv[a[i]] |= 1u<<i;
    Mask queue[66];
    int end=0;
    bool seen[1<<n] = {};
    for (Mask s:inv) if (__builtin_popcount(s)==2) {
        queue[end++]=s;
        seen[s]=true;
    }
    int start=0;
    bool survives=true;
    for (int depth=1;start<end && depth<14 && survives;depth++) {
        int limit=end;
        while (start<limit) {
            Mask s=queue[start++];
            int i=__builtin_ctz(s), j=__builtin_ctz(s&(s-1));
            Mask t=inv[i]|inv[j];
            if (__builtin_popcount(t)>=3) {
                survives=false;
                break;
            }
            if (__builtin_popcount(t)==2 && !seen[t]) {
                seen[t]=true;
                queue[end++]=t;
            }
            Mask u=(1u<<back[i])|(1u<<back[j]);
            if (!seen[u]) {
                seen[u]=true;
                queue[end++]=u;
            }
        }
    }
    if (survives) ++row[3];
    // Forward reachability of a singleton from the entire set.
    bool visited[1<<n] = {};
    int todo[1<<n], count=1;
    todo[0]=(1<<n)-1;
    visited[todo[0]]=true;
    for (int k=0;k<count;k++) {
        for (const Map *f:{&a,&b}) {
            int image=0;
            for (int s=todo[k];s;s&=s-1) image |= 1<<(*f)[__builtin_ctz(s)];
            if (visited[image]) continue;
            if (!(image&(image-1))) {
                ++row[4];
                if (survives) ++row[5];
                return;
            }
            visited[image]=true;
            todo[count++]=image;
        }
    }
}

vector<int> states(Mask s) {
    vector<int> v;
    for (;s;s&=s-1) v.push_back(__builtin_ctz(s));
    return v;
}

void complete_maps(Mask doubles, Mask holes) {
    vector<int> z=states(doubles), singles=states(((1u<<n)-1)^(doubles|holes));
    Mask free_inputs=(1u<<n)-1;
    for (int i=0;i<d;i++) free_inputs ^= (1u<<lefts[i])|(1u<<rights[i]);
    auto inputs=states(free_inputs);
    do {
        for (int i=0;i<d;i++) a[lefts[i]]=a[rights[i]]=z[i];
        do {
            for (int i=0;i<n-2*d;i++) a[inputs[i]]=singles[i];
            inspect();
        } while (next_permutation(singles.begin(),singles.end()));
    } while (next_permutation(z.begin(),z.end()));
}

long long factorial(int t) {
    long long p=1;
    for (int i=2;i<=t;i++) p*=i;
    return p;
}

void patterns() {
    // For each possible double, collect all forced holes over the 13 shifts.
    Mask need[n] = {};
    for (int i=0;i<d;i++) {
        int p=lefts[i], q=rights[i];
        for (int j=0;j<=12;j++) {
            need[p] |= 1u<<q;
            need[q] |= 1u<<p;
            p=back[p];
            q=back[q];
        }
    }
    for (Mask z:masks[d]) {
        Mask required=0;
        for (Mask s=z;s;s&=s-1) required |= need[__builtin_ctz(s)];
        row[0]+=factorial(n-d)/factorial(n-2*d);
        if ((z&required) || __builtin_popcount(required)>d) continue;
        for (Mask h:masks[d]) if (!(h&z) && (h&required)==required) {
            row[1]+=factorial(d);
            complete_maps(z,h);
        }
    }
}

void extend(int first) {
    if ((int)lefts.size()==d) {
        patterns();
        return;
    }
    for (int i=first;i<m;i++) {
        lefts.push_back(i);
        for (int j=m;j<n;j++) if (find(rights.begin(),rights.end(),j)==rights.end()) {
            rights.push_back(j);
            extend(i+1);
            rights.pop_back();
        }
        lefts.pop_back();
    }
}

int main() {
    for (Mask s=0;s<(1u<<n);s++) {
        int size=__builtin_popcount(s);
        if (size<=5) masks[size].push_back(s);
    }
    cout<<"m l d patterns rotation completions survive14 sync_after_rotation sync14\n";
    Counts total{};
    for (m=6;m<=9;m++) {
        for (int i=0;i<n;i++) {
            b[i]=(i==m-1 ? 0 : i==n-1 ? m : i+1);
            back[b[i]]=i;
        }
        for (d=2;d<=n-m;d++) {
            lefts={0};
            rights={m};
            row={};
            extend(1);
            cout<<m<<" "<<n-m<<" "<<d;
            for (int i=0;i<6;i++) {
                total[i]+=row[i];
                cout<<" "<<row[i];
            }
            cout<<endl;
            if (row[2]!=row[1]*factorial(n-2*d) || row[5]!=0) return 1;
        }
    }
    cout<<"total";
    for (auto x:total) cout<<" "<<x;
    cout<<"\n";
    return total==Counts{153917280,202844,6386400,5289028,997056,0} ? 0 : 1;
}
