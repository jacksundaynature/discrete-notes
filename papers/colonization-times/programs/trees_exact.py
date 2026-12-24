# All trees up to isomorphism and all starting vertices: T(tree,v) in rational arithmetic, compared with n(n-1)H_{n-1}.
# Usage: python3 trees_exact.py 10
import sys, random, math
from fractions import Fraction as F
from functools import lru_cache
def canon(adj):
    def enc(u,p): return '('+''.join(sorted(enc(w,u) for w in adj[u] if w!=p))+')'
    return min(enc(r,-1) for r in range(len(adj)))
def trees(N):
    cur={canon([[]]):[[]]}; yield 1,list(cur.values())
    for n in range(2,N+1):
        nx={}
        for a in cur.values():
            for u in range(n-1):
                b=[list(x) for x in a]+[[u]]; b[u].append(n-1)
                nx.setdefault(canon(b),b)
        cur=nx; yield n,list(cur.values())
def ET(adj,root,deg=None):
    n=len(adj); full=(1<<n)-1; d=deg or [len(a) for a in adj]
    memo={full:F(0)}
    def E(S):
        if S in memo: return memo[S]
        A=F(0); s=F(0)
        for u in range(n):
            if S>>u&1:
                for w in adj[u]:
                    if not S>>w&1:
                        r=F(1,d[u]); A+=r; s+=r*E(S|1<<w)
        memo[S]=(1+s)/A; return memo[S]
    return E(1<<root)   # continuous time; multiply by n for the discrete time
H=lambda k: sum((F(1,i) for i in range(1,k+1)),F(0))
if __name__=='__main__':
    N=int(sys.argv[1]); cnt=[1,1,1,2,3,6,11,23,47,106,235]
    for n,L in trees(N):
        if n<2: continue
        star=(n-1)*H(n-1); eq=0;viol=0;second=F(0);bad_eq=0
        for a in L:
            isstar=max(map(len,a))==n-1
            for r in range(n):
                t=ET(a,r)
                if t>star: viol+=1
                if t==star:
                    eq+=1
                    if not isstar: bad_eq+=1
                elif t>second: second=t; arg=(sorted(map(len,a)),r)
        print(n,'trees',len(L),'(expected',cnt[n-1] if n-1<len(cnt) else '?',') viol',viol,'eq',eq,'eq_nonstar',bad_eq,'star*n',n*star,'second/star',float(second/star), flush=True)
