"""Upper bound for the mean of T_s on the chain of r complete graphs K_m of degree8_chain.py (start: a vertex of degree one), synchronous push&pull, exact.
One stage: everything before a complete graph K and the entrance v of K know the rumour, nothing else does; it ends when all of K and the next entrance y (or the last vertex, of degree one) know it.
sigma = mean length of a stage with d(y)=m, last = mean length with d(y)=1.  Knowing more never delays anything, so  E T_s <= 1+(r-1)*sigma+last.   All numbers and comparisons are rational; decimals only in the output.
usage: degree8_mean.py [M0 M1]   table with the comparison with (4/3)n-2, n=rm+2, for every r>=1     degree8_mean.py control   the wrong claim sigma<=(3/4)m, must fail
       degree8_mean.py test      whole chains with at most 11 vertices from the definition: equality for r=1, <= for r>=2"""
import sys
from fractions import Fraction as F
from functools import lru_cache
from math import comb
def stage(m,dy):                                      # state (j,x,y): j of the m-2 ordinary vertices know, x: the exit, y: the next entrance; v knows; ordinary degree m-1, v and the exit m
    def none(j,x,y,a,b,c):                            # nobody in Y learns it in this round; Y = a ordinary vertices, the exit if b, the next entrance if c (all without the rumour)
        k=1+j+x;t=a+b;q=(1-F(k,m-1))**a*(1-F(t,m))*(1-F(t,m-1))**j                 # ordinary vertices of Y do not call inside, v and the ordinary ones who know do not call into Y
        if b:q*=1-F(k+y,m)                            # the exit does not call v, an ordinary vertex who knows, or y
        if x:q*=1-F(t+c,m)
        if c and x:q*=1-F(1,dy)
        return q
    @lru_cache(None)
    def E(j,x,y):
        u=m-2-j;X=1-x;Z=x*(1-y)                       # who can learn it now: u ordinary vertices, the exit, and y only if the exit knows
        if not u and x and y:return F(0)
        s=F(0);tot=F(0);p0=None
        for g in range(u+1):
            for b in range(X+1):
                for c in range(Z+1):                  # exactly g ordinary vertices (and the exit / y) learn it: inclusion and exclusion
                    p=comb(u,g)*sum((-1)**(g2+b2+c2)*comb(g,g2)*none(j,x,y,u-g+g2,X-b+b2,Z-c+c2) for g2 in range(g+1) for b2 in range(b+1) for c2 in range(c+1))
                    assert p>=0;tot+=p
                    if g+b+c==0:p0=p
                    elif p:s+=p*E(j+g,x+b,y+c)
        assert tot==1;return (1+s)/(1-p0)
    q=lambda:comb(m-2,m-2)*sum((-1)**(g+b)*comb(m-2,g)*none(0,0,0,g,b,0) for g in range(m-1) for b in range(2))
    return E(0,0,0),q()/(1-none(0,0,0,m-2,1,0))       # the mean, and the probability that after v all other vertices of K learn it together
def whole(m,r):                                       # E T_s for the whole chain, from the calls of the single vertices
    n=r*m+2;A=[[] for _ in range(n)]
    def e(a,b):A[a].append(b);A[b].append(a)
    e(0,1)
    for q in range(r):
        o=1+q*m
        for i in range(m):
            for j in range(i):e(o+i,o+j)
        e(o+m-1,o+m)
    full=(1<<n)-1
    @lru_cache(None)
    def E(S):
        if S==full:return F(0)
        P={S:F(1)}
        for v in range(n):
            Q={}
            for w in A[v]:
                h=(1<<v if S>>w&1 else 0) if not S>>v&1 else (0 if S>>w&1 else 1<<w)
                Q[h]=Q.get(h,0)+F(1,len(A[v]))
            N={}
            for T,p in P.items():
                for h,q in Q.items():N[T|h]=N.get(T|h,0)+p*q
            P=N
        p0=P.pop(S,F(0));return (1+sum((p*E(T) for T,p in P.items()),F(0)))/(1-p0)
    return E(1)
a=sys.argv[1:]
if a==['test']:
    bad=0
    for m,r in [(3,1),(4,1),(5,1),(6,1),(7,1),(8,1),(3,2),(4,2),(3,3)]:
        x=whole(m,r);b=1+(r-1)*stage(m,m)[0]+stage(m,1)[0];ok=x==b if r==1 else x<=b;bad+=not ok
        print(f'm={m} r={r}: E T_s = {float(x):.6f}, bound {float(b):.6f}, {"equal" if x==b else "smaller" if x<b else "LARGER"}')
    print('failures:',bad);sys.exit(3 if bad else 0)
if a==['control']:
    f=[m for m in range(3,17) if not stage(m,m)[0]<=F(3*m,4)];print('control sigma <= (3/4)m is false for m =',f);sys.exit(3 if f else 0)
bad=0;m0,m1=map(int,a) if a else (3,16)
for m in range(m0,m1+1):
    (s,pr),(l,_)=stage(m,m),stage(m,1);ok=s<=F(4*m,3) and 1+l<=F(4*(m+2),3)-2;bad+=not ok   # r=1, and every further complete graph adds sigma on the left and (4/3)m on the right
    print(f'm={m:2d}: sigma {float(s):8.4f}  last {float(l):8.4f}  (4/3)m {float(F(4*m,3)):8.4f}  mean <= (4/3)n-2 for all r: {ok}   all others together after the entrance: {float(pr):.3g}'+(f' = {pr}' if m==8 else ''))
print('failures:',bad);sys.exit(3 if bad else 0)
