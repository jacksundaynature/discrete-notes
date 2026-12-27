// Exact output comparisons. In preorder, a fork is a zero bit and a
// leaf is a one followed by its four-bit name. Order by least leaf.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>
using namespace std;
using Code = uint64_t;

struct Tree {
    Code code = 0;
    int length = 0, least = 99;
};
Tree leaf(int i) {return {Code(16+i),5,i};}
Tree graft(Tree a,Tree b) {
    if (!a.length) return b;
    if (!b.length) return a;
    if (a.least>b.least) swap(a,b);
    return {(a.code<<b.length)+b.code,1+a.length+b.length,a.least};
}
vector<string> lower[128];
void generate(int s) {
    if (s==0 || !lower[s].empty()) return;
    if (!(s&(s-1))) {
        lower[s].push_back(string(1,'a'+__builtin_ctz(s)));
        return;
    }
    for(int a=(s-1)&s; a; a=(a-1)&s) {
        int b=s^a;
        if(a>b) continue;
        generate(a);
        generate(b);
        for(auto &u:lower[a]) for(auto &v:lower[b])
            lower[s].push_back("("+u+v+")");
    }
}

// Compile a template once. Inputs 0..9 are ordinary names or p,q,z.
// Negative indices in the input string are avoided by assigning both
// copies of a repeated name separate registers 10..15.
struct Plan {
    int l[32],h[32],end=16;
    explicit Plan(const string &t) {
        int stack[32],sp=0,seen[3]={};
        for(char ch:t) {
            if(ch=='(') continue;
            if(ch==')') {
                h[end]=stack[--sp];
                l[end]=stack[--sp];
                stack[sp++]=end++;
            } else if(ch<='g') stack[sp++]=ch-'a';
            else {
                int k=(ch=='p'?0:ch=='q'?1:2);
                stack[sp++]=10+2*k+seen[k]++;
            }
        }
        if(end==16) {l[end]=stack[0]; h[end]=9; ++end;}
        assert(sp==1 && end<=32);
    }
    Tree eval(Tree *v) const {
        for(int i=16;i<end;i++) v[i]=graft(v[l[i]],v[h[i]]);
        return v[end-1];
    }
};

struct Seen {
    Code keys[2048]={};
    unsigned stamp[2048]={},epoch=0;
    bool repeat(Code k) {
        unsigned i=(k*11400714819323198485ull)>>53;
        while(stamp[i]==epoch) {
            if(keys[i]==k) return true;
            i=(i+1)&2047;
        }
        stamp[i]=epoch;
        keys[i]=k;
        return false;
    }
};

void scan(char kind,int m,int target) {
    int all=(1<<m)-1, bits=kind=='D'?1:kind=='C'?2:3;
    generate(all);
    vector<vector<Tree>> views;
    for(auto &t:lower[all]) {
        Plan plan(t);
        vector<Tree> row;
        for(int s=0;s<=all;s++) {
            Tree data[32]={};
            for(int i=0;i<m;i++) if(s>>i&1) data[i]=leaf(i);
            row.push_back(plan.eval(data));
        }
        views.push_back(std::move(row));
    }
    ifstream file((kind=='T'?"upper":"single")+to_string(m));
    assert(file.good());
    string word;
    Seen seen;
    int count=0, best=0, total=1<<(m+bits);
    int cutoff=target-(kind=='T');
    vector<int> masks;
    for(int k=m;k>=0;k--) for(int i=0;i<=all;i++)
        if(__builtin_popcount(i)==k) masks.push_back(i);
    while(file>>word) {
        ++count;
        Plan plan(word);
        for(auto &row:views) {
            ++seen.epoch;
            int loss=0;
            for(int s:masks) {
                Tree data[32]={};
                for(int i=0;i<m;i++) if(!(s>>i&1)) data[i]=leaf(i);
                Tree d=row[s];
                for(int u=0;u<(1<<bits);u++) {
                    if(kind=='T') {
                        data[10+(u&1)]=leaf(m);
                        data[11-(u&1)]={};
                        data[12+((u>>1)&1)]=leaf(m+1);
                        data[13-((u>>1)&1)]={};
                    }
                    int pos=14+((u>>(kind=='T'?2:0))&1);
                    data[pos]=d;
                    data[29-pos]={};
                    if(kind=='C') {
                        if(u&2) data[pos]=graft(leaf(m),d);
                        else data[29-pos]=leaf(m);
                    }
                    loss+=seen.repeat(plan.eval(data).code);
                }
                if(total-loss<cutoff) break;
            }
            if(total-loss>=cutoff) best=max(best,total-loss);
        }
    }
    cout<<kind<<m<<" upper "<<count<<" lower "<<views.size()
        <<" pairs "<<seen.epoch<<" peak "<<best<<endl;
    assert(count>0 && best==cutoff);
}
int main(){
    scan('D',5,45);
    scan('D',6,108);
    scan('C',6,233);
    scan('D',7,235);
    scan('T',5,245);
    scan('T',6,502);
}
