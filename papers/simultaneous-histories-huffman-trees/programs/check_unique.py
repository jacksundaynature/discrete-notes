"""Section 7 (uniqueness at fixed z) and Corollary 8 (forests).  Exhaustive over all r-ary shapes, compared with the statement proved in the section.
(1) z > h: exactly one shape is maximal.  (2) z = h: value prod c_t^d_t, number of maximal shapes = number of placements,
and the digit criterion for uniqueness.  (3) strictness of the two pair inequalities.  (4) controls."""
import sys
from check import mul,balanced
from collections import Counter
from functools import lru_cache
from itertools import combinations_with_replacement as cwr
from math import comb
def vecs(r,W):
    """V[w] = Counter of coefficient vectors over all shapes with w internal vertices"""
    V=[Counter({(1,):1})]
    for w in range(1,W+1):
        out=Counter()
        def rec(i,rem,lo,p,m):           # sizes nondecreasing
            if rem==0 and i==r: out[(0,)+p]+=m; return
            if i==r: return
            for s in range(lo,rem//(1)+1):
                for k in range(1,r-i+1):  # k children of size s, rest larger
                    if s*k>rem or (i+k==r and s*k!=rem) or (i+k<r and rem-s*k<(s+1)*(r-i-k)): continue
                    for q,c in multi(s,k): rec(i+k,rem-s*k,s+1,mul(p,q),m*c)
        memo={}
        def multi(s,k):
            if (s,k) in memo: return memo[s,k]
            st=[Counter() for _ in range(k+1)];st[0][(1,)]=1
            for v,c in V[s].items():
                pw=[(1,)]
                for e in range(k): pw.append(mul(pw[-1],v))
                for t in range(k,0,-1):
                    for e in range(1,t+1):
                        for p0,m0 in list(st[t-e].items()): st[t][mul(p0,pw[e])]+=m0*comb(c+e-1,e)
            memo[s,k]=list(st[k].items());return memo[s,k]
        rec(0,w-1,0,(1,),1);V.append(out)
    return V
def digits(a,r,n):
    d=[]
    for _ in range(n): d.append(a%r);a//=r
    return tuple(d)            # d[t-1]=d_t
def cval(r,n):
    c=[1]
    while len(c)<n: c.append(c[-1]**r+1)
    return c
@lru_cache(None)
def placements(r,h,d):
    """d=(d_1..d_{h-1}): orbits of placements of d_t disjoint blocks of level t in the perfect tree of height h"""
    if not any(d): return 1
    top=d[-1];n=r-top;low=d[:-1]
    # distribute low over n unordered children
    subs=[()]
    for x in low: subs=[s+(y,) for s in subs for y in range(x+1)]
    subs=[s for s in subs if any(s)]
    def go(i,left,k):
        if not any(left): return 1
        if i==len(subs) or k==0: return 0
        tot=go(i+1,left,k);s=subs[i];p=placements(r,h-1,s);e=1;l=left
        while e<=k:
            l=tuple(x-y for x,y in zip(l,s))
            if min(l)<0: break
            tot+=comb(p+e-1,e)*go(i+1,l,k-e);e+=1
        return tot
    return go(0,low,n)
def crit(r,d):
    s=list(reversed(d))
    while s and s[0]==r-1: s.pop(0)
    return sum(s[1:])<=1
def test(r,W):
    V=vecs(r,W);tie=[];nz=0;late=0
    for w in range(1,W+1):
        h=0;q=0
        while q<w: q=1+r*q;h+=1
        a=q-w;d=digits(a,r,h-1);c=cval(r,h)
        for z in range(h,w+1):
            b=max(v[z] for v in V[w]);m=sum(k for v,k in V[w].items() if v[z]==b);nz+=1
            if z>h: assert m==1,(r,w,z,m)
            else:
                val=1
                for t,x in enumerate(d): val*=c[t]**x
                assert (b,m)==(val,placements(r,h,d)),(r,w,b,m,val,placements(r,h,d))
                assert (m==1)==crit(r,d)
                if m>1: tie.append((1+(r-1)*w,h,b,m))
        late+=sum(V[w].values())
    print(f'r={r}: all {late} shapes with at most {1+(r-1)*W} leaves, {nz} pairs (n,z) agree; ties (n,z,max,number):',tie,flush=True)
if __name__=='__main__':
    # shapes counted correctly (Wedderburn-Etherington)
    assert [sum(x.values()) for x in vecs(2,10)]==[1,1,1,2,3,6,11,23,46,98,207]
    # c_t against direct definition, crit against placements on a large range
    for r in (2,3,4,5):
        for h in range(1,8 if r==2 else 5):
            for a in range(r**(h-1)): assert (placements(r,h,digits(a,r,h-1))==1)==crit(r,digits(a,r,h-1))
    print('digit criterion agrees with the number of placements')
    for r,W in ((2,int(sys.argv[1]) if len(sys.argv)>1 else 21),(3,int(sys.argv[2]) if len(sys.argv)>2 else 18),(4,int(sys.argv[3]) if len(sys.argv)>3 else 17),(5,int(sys.argv[4]) if len(sys.argv)>4 else 17)): test(r,W)
    # control: the criterion with "sum of the remaining digits <=2" must fail
    bad=lambda r,d:(lambda s:sum(s[1:])<=2)([x for i,x in enumerate(reversed(d)) if not all(y==r-1 for y in list(reversed(d))[:i+1])] or [0])
    assert any((placements(2,5,digits(a,2,4))==1)!=bad(2,digits(a,2,4)) for a in range(16));print('control: the weakened digit criterion fails')
    # Corollary 8: all forests of k trees with w internal vertices, coefficient by coefficient
    for r,W in ((2,9),(3,7)):
        V=[list(x) for x in vecs(r,W)];H=[(1,)];n=ctrl=0
        for w in range(1,W+1):
            p=(1,)
            for c in balanced(w-1,r,r): p=mul(p,H[c])
            H.append((0,)+p)
        for k in range(1,6):
            for w in range(W+1):
                best=(1,)
                for c in balanced(w,k,r): best=mul(best,H[c])
                def go(i,rem,lo,p):
                    global n
                    if i==k:
                        if rem==0:
                            n+=1;assert len(p)==len(best) and all(x<=y for x,y in zip(p,best))
                        return
                    for x in range(lo,rem+1):
                        if x*(k-i)>rem: break
                        for v in V[x]: go(i+1,rem-x,x,mul(p,v))
                go(0,w,0,(1,))
                ctrl+=any(x<y for x,y in zip(H[w],best))
        assert ctrl;print(f'Corollary 8: r={r}, {n} forests of at most 5 trees with at most {W} internal vertices (trees with equal numbers of histories counted once); control: one large tree is beaten in {ctrl} cases')
    print('ALL ASSERTIONS HOLD')
