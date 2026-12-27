// Second census. Test forward images of pairs reachable just after a collision.
#include <algorithm>
#include <array>
#include <iostream>
#include <vector>
using namespace std;
constexpr int n=11;
int m, d, a[n], b[n], lft[n], rgt[n];
long long completed, slow, sync_count, violations;
int visited[n*n], stamp;

// For coprime cycle lengths a mixed input pair can rotate to (0,m).
// Each internal pair orbit is identified by a circular gap and a cycle.
int orbit(int i,int j) {
    if (i>j) swap(i,j);
    if (i<m && j>=m) return 0;
    int len=i<m ? m : n-m;
    return (i<m ? 0 : m) + min(j-i,len-j+i);
}

bool reset_possible() {
    int edges[n]={}, active=1;
    for (int i=0;i<n;i++) for (int j=0;j<i;j++) {
        int k=orbit(i,j);
        if (k) {
            active |= 1<<k;
            edges[k] |= 1<<orbit(a[i],a[j]);
        }
    }
    int reached=1;
    for (;;) {
        int old=reached;
        for (int k=1;k<n;k++) if (edges[k]&reached) reached |= 1<<k;
        if (old==reached) return reached==active;
    }
}

bool avoids_triple(const vector<int>& doubles, const vector<int>& singles) {
    ++stamp;
    int work[60], last=0, first=0;
    auto push_pair=[&](int i,int j) {
        int code=min(i,j)*n+max(i,j);
        if (visited[code]!=stamp) {
            visited[code]=stamp;
            work[last++]=code;
        }
    };
    for (int i:doubles) {
        for (int j:singles) push_pair(i,j);
        for (int j:doubles) if (i<j) push_pair(i,j);
    }
    for (int step=1;step<14 && first<last;step++) {
        int stop=last;
        while (first<stop) {
            int p=work[first++];
            int i=p/n, j=p%n;
            if (a[i]==a[j]) return false;
            push_pair(a[i],a[j]);
            push_pair(b[i],b[j]);
        }
    }
    return true;
}

void match_inputs() {
    vector<int> free_states;
    for (int i=0;i<n;i++) {
        bool paired=false;
        for (int k=0;k<d;k++) paired |= (lft[k]==i || rgt[k]==i);
        if (!paired) free_states.push_back(i);
    }
    vector<int> targets, singles;
    for (int mask=0;mask<(1<<n);mask++) {
        if (__builtin_popcount(mask)!=d) continue;
        int forced=0;
        int mass[n];
        for (int i=0;i<n;i++) mass[i]=(mask>>i)&1;
        for (int t=0;t<13;t++) {
            for (int k=0;k<d;k++) {
                int i=(lft[k]+m-t%m)%m;
                int j=m+(rgt[k]-m+n-m-t%(n-m))%(n-m);
                if (mass[i]) forced |= 1<<j;
                if (mass[j]) forced |= 1<<i;
            }
        }
        if ((forced&mask) || __builtin_popcount(forced)>d) continue;
        int available=((1<<n)-1) ^ (mask|forced);
        for (int sub=available;;sub=(sub-1)&available) {
            if (__builtin_popcount(sub)==n-2*d) {
                targets.clear();
                singles.clear();
                for (int i=0;i<n;i++) {
                    if (mask&(1<<i)) targets.push_back(i);
                    if (sub&(1<<i)) singles.push_back(i);
                }
                do {
                    for (int k=0;k<d;k++)
                        a[lft[k]]=a[rgt[k]]=targets[k];
                    do {
                        for (int k=0;k<n-2*d;k++) a[free_states[k]]=singles[k];
                        ++completed;
                        bool sync=reset_possible();
                        bool survives=avoids_triple(targets,singles);
                        sync_count+=sync;
                        slow+=survives;
                        violations+=sync && survives;
                    } while (next_permutation(singles.begin(),singles.end()));
                } while (next_permutation(targets.begin(),targets.end()));
            }
            if (sub==0) break;
        }
    }
}

int main() {
    cout<<"m d completions survive14 sync_after_rotation sync14\n";
    for (m=6;m<=9;m++) {
        for (int i=0;i<n;i++) b[i]=i<m ? (i+1)%m : m+(i+1-m)%(n-m);
        for (d=2;d<=n-m;d++) {
            completed=slow=sync_count=violations=0;
            for (int x=1;x<(1<<m);x+=2) if (__builtin_popcount(x)==d) {
                for (int y=1;y<(1<<(n-m));y+=2) if (__builtin_popcount(y)==d) {
                    vector<int> left, right;
                    for (int i=0;i<m;i++) if (x&(1<<i)) left.push_back(i);
                    for (int i=m;i<n;i++) if (y&(1<<(i-m))) right.push_back(i);
                    do {
                        for (int k=0;k<d;k++) {
                            lft[k]=left[k];
                            rgt[k]=right[k];
                        }
                        match_inputs();
                    } while (next_permutation(right.begin()+1,right.end()));
                }
            }
            cout<<m<<" "<<d<<" "<<completed<<" "<<slow<<" "<<sync_count<<" "<<violations<<endl;
        }
    }
}
