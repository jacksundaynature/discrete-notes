"""Exact check of (II) for K_{a,b} with pendant leaves (Fractions only).
State: for each core, -1 = empty, r>=0 = occupied with r leaves occupied.
Starting at a leaf is covered: its first rate is 1, and then the state is {core, leaf},
which is also reached from the core, whose first rate is also 1.
(d) direct:    P_j = min over orders and j-sets of prod A_k ; need P_j*N^j/j! >= 1
(c) criterion: W_j = max over orders of prod max(1,(j/N)/A_k) ; need W_j <= j^j/j!"""
import sys,time
from fractions import Fraction as F
from math import factorial
def parts(t,k,mx=None):
    if mx is None: mx=t
    if k==0:
        if t==0: yield ()
        return
    for x in range(min(t,mx),-1,-1):
        for r in parts(t-x,k-1,x): yield (x,)+r
def graphs(n,amin=2):
    for a in range(amin,n):
        for b in range(a,n-a+1):
            L=n-a-b
            if L<1: continue
            for la in range(L+1):
                for p in parts(la,a):
                    for q in parts(L-la,b):
                        if a==b and p<q: continue
                        yield a,b,p,q
def solve(a,b,p,q,mode='ok'):
    m=a+b; lv=p+q; N=m+sum(lv)-1
    d=[(b if i<a else a)+lv[i]+(1 if mode=='deg' else 0) for i in range(m)]
    inv=[F(1,x) for x in d]
    x=[None]+[F(j,N) for j in range(1,N+1)]
    memo={}; one=F(1)
    def canon(s):
        A=sorted(zip(p,s[:a])); B=sorted(zip(q,s[a:]))
        return tuple(A),tuple(B)
    def rate(s):
        eA=sum(v>=0 for v in s[:a]); eB=sum(v>=0 for v in s[a:])
        r=F(0)
        for i in range(m):
            if s[i]>=0:
                out=(b-eB) if i<a else (a-eA)
                if mode!='leaf' : out+=lv[i]-s[i]
                else: out+=max(0,lv[i]-s[i]-1) if (out or lv[i]-s[i]>1) else lv[i]-s[i]
                r+=out*inv[i]
        return r
    def go(s):
        k=canon(s)
        if k in memo: return memo[k]
        eA=sum(v>=0 for v in s[:a]); eB=sum(v>=0 for v in s[a:])
        P=None;W=None;arg=None;seen=set()
        for i in range(m):
            if s[i]>=0:
                if s[i]==lv[i]: continue
                t=s[:i]+(s[i]+1,)+s[i+1:]
            else:
                if not (eB if i<a else eA): continue
                t=s[:i]+(0,)+s[i+1:]
            c=canon(t)
            if c in seen: continue
            seen.add(c)
            P2,W2=go(t)
            if P is None: P=list(P2);W=list(W2)
            else:
                P=[u if u<=v else v for u,v in zip(P,P2)]
                W=[u if u>=v else v for u,v in zip(W,W2)]
        if P is None: r=([one],[one]*(N+1))
        else:
            A=rate(s)
            Q=P+[None]
            for j in range(1,len(Q)):
                y=A*P[j-1]
                if Q[j] is None or y<Q[j]: Q[j]=y
            r=(Q,[one]+[W[j]*(x[j]/A) if A<x[j] else W[j] for j in range(1,N+1)])
        memo[k]=r
        return r
    P=None
    for i in range(m):
        P2,W2=go((-1,)*i+(0,)+(-1,)*(m-i-1))
        if P is None: P,W=list(P2),list(W2)
        else:
            P=[min(u,v) for u,v in zip(P,P2)]; W=[max(u,v) for u,v in zip(W,W2)]
    assert len(P)==N+1
    M=[None]+[P[j]*N**j/factorial(j) for j in range(1,N+1)]
    C=[None]+[F(j**j,factorial(j))/W[j] for j in range(1,N+1)]
    return N,M,C,len(memo)
if __name__=='__main__':
    mode=sys.argv[3] if len(sys.argv)>3 else 'ok'
    for n in range(int(sys.argv[1]),int(sys.argv[2])+1):
        t0=time.time();cnt=0;bd=bc=dis=0;best=None
        for g in graphs(n):
            N,M,C,st=solve(*g,mode=mode);cnt+=1
            fd=min(M[1:])<1; fc=min(C[1:])<1
            bd+=fd;bc+=fc;dis+=(fd!=fc)
            j=min(range(1,N+1),key=lambda j:M[j])
            if best is None or M[j]<best[0]: best=(M[j],j,g)
        print(f"mode={mode} n={n} graphs={cnt} (II)-fail={bd} criterion-fail={bc} disagree={dis} "
              f"min margin={best[0]} ~{float(best[0]):.6f} at j={best[1]} graph={best[2]} [{time.time()-t0:.1f}s]",flush=True)
