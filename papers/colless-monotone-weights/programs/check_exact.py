#!/usr/bin/env python3
"""Checks for paper.md (exact arithmetic, standard library).
python3 check_exact.py          all checks
python3 check_exact.py control  a wrong condition for n=7 and a wrong list for Theorem 1; both must be reported"""
import random,sys
from fractions import Fraction as F
from functools import reduce
from itertools import combinations_with_replacement as cwr
from math import gcd
CONTROL=sys.argv[1:]==['control'];bad=0
def ck(name,ok,*info):
    global bad
    if not ok:bad+=1;print('FAIL',name,*info)
def gfb(n):
    p=2**(n.bit_length()-1);r=n-p
    return (n//2,n//2) if r==0 else ((r,p) if r>p else (p,r)) if 2*r>=p else (n-p//2,p//2)
def least(w,n):
    M=[0,0,0]
    for t in range(3,n+1):M.append(min(M[t-b]+M[b]+(t-2*b)*w[t] for b in range(1,t//2+1)))
    return M
def gcost(w,n):
    G=[0,0,0]
    for t in range(3,n+1):A,P=gfb(t);G.append(G[A]+G[P]+(A-P)*w[t])
    return G
# --- all shapes, from the definition; the cost is the vector of coefficients of w(3),...,w(n)
S={1:[1],2:[(1,1)]}
size=lambda t:1 if t==1 else size(t[0])+size(t[1])
def vec(t,n):
    if t==1:return (0,)*(n-2)
    a,b=size(t[0]),size(t[1]);v=[x+y for x,y in zip(vec(t[0],n),vec(t[1],n))]
    if a+b>2:v[a+b-3]+=abs(a-b)
    return tuple(v)
def isgfb(t):return t==1 or (tuple(sorted((size(t[0]),size(t[1])),reverse=True))==gfb(size(t)) and isgfb(t[0]) and isgfb(t[1]))
for n in range(3,8):
    S[n]=[]
    for b in range(1,n//2+1):
        S[n]+=[(x,y) for x in S[n-b] for y in S[b]] if 2*b<n else list(cwr(S[b],2))
diff={}
for n in (5,6,7):
    g=[vec(t,n) for t in S[n] if isgfb(t)];ck('one GFB tree',len(g)==1)
    diff[n]={tuple(x-y for x,y in zip(vec(t,n),g[0])) for t in S[n] if not isgfb(t)}
    print('n=%d: %d shapes, GFB cost vector %s, all cost vectors %s'%(n,len(S[n]),g[0],sorted(vec(t,n) for t in S[n])))
COND={5:[(-1,0,2),(0,1,1)],
      6:[(1,0,0,-1),(1,2,0,0),(1,0,1,2),(0,0,3,2)],
      7:[(1,2,0,0,0),(1,0,0,0,4),(-1,0,3,0,2),(-1,0,0,2,4),(0,0,1,4,4),(-1,0,3,4,4)]}
COMB={5:[],6:[((1,2,3,2),{1:1,3:1})],      # redundant inequality = combination of those in COND
      7:[((0,2,3,4,4),{0:1,5:1}),((0,2,3,0,2),{0:1,2:1}),((0,1,0,1,2),{0:F(1,2),3:F(1,2)}),((0,0,1,0,2),{1:F(1,3),2:F(1,3)})]}
if CONTROL:COND[7][2]=(-1,0,4,0,2)
norm=lambda v:tuple(x//(reduce(gcd,v) or 1) for x in v)
dot=lambda a,b:sum(x*y for x,y in zip(a,b))
rnd=random.Random(20261224)
for n in (5,6,7):
    D={norm(v) for v in diff[n]};E={norm(v) for v in COND[n]}
    ck('conditions are tree inequalities',E<=D,n);red=set()
    for v,c in COMB[n]:
        ck('combination',tuple(sum(k*COND[n][i][j] for i,k in c.items()) for j in range(n-2))==v,n,v);red.add(norm(v))
    ck('nothing left out',D==E|red,n,D^(E|red));cnt=[0,0]
    for _ in range(20000):
        w=[rnd.randint(-6,12) for _ in range(n-2)];W=[0]*3+w
        opt=least(W,n)[n]==gcost(W,n)[n];cnt[opt]+=1;ck('condition n=%d'%n,opt==all(dot(v,w)>=0 for v in COND[n]),w)
        if bad>5:break
        p=[abs(x) for x in w];P=[0]*3+p     # nonnegative weights: the short form
        short={5:lambda w:w[0]<=2*w[2],6:lambda w:w[3]<=w[0],7:lambda w:w[0]<=3*w[2]+2*w[4] and w[0]<=2*w[3]+4*w[4]}[n]
        ck('short form n=%d'%n,(least(P,n)[n]==gcost(P,n)[n])==short(p),p)
    print('n=%d: conditions tested on at most 20000 integer weights (GFB optimal for %d) and on their absolute values'%(n,cnt[1]))
# --- Theorem 1
special=lambda n:n&(n-1)==0 or (n%3==0 and (n//3)&(n//3-1)==0 and not (CONTROL and n==12))
ind=lambda s,n:[int(j<=s) for j in range(n+1)]
for n in range(3,201):
    ck('Theorem 1',all(gcost(ind(s,n),n)[n]==least(ind(s,n),n)[n] for s in range(3,n+1))==special(n),n)
    if not special(n):w=ind(2**(n.bit_length()-1),n);ck('counterexample',least(w,n)[n]==0<gcost(w,n)[n],n)
print('Theorem 1: 3<=n<=200, all weights that are 1 up to s and 0 above (they generate the nonincreasing nonnegative weights)')
for n,T in ((6,400),(12,400),(24,400),(48,400),(96,60)):
    for _ in range(T):
        w=[0]*3+[rnd.randint(0,50) for _ in range(n-2)];w[n]=rnd.randint(0,min(w[3:]));ck('(b)',least(w,n)[n]==gcost(w,n)[n]==(n//3)*w[n],n)
print('(b) for n=6,12,24,48,96: 1660 pseudorandom weights with 0<=w(n)<=w(j)')
if CONTROL:print('control:',bad,'failures reported');sys.exit(0 if bad==0 else 1)
# --- table: optimal for all numbers of leaves up to n, w nonincreasing and nonnegative
def dd(I,d):
    """extreme rays of {x: a.x>=0 for a in I}; the first d members of I are independent"""
    rays=[tuple(int(j<=i) for j in range(d)) for i in range(d)];used=list(I[:d])
    for a in used:assert all(dot(a,r)>=0 for r in rays)
    for a in I[d:]:
        P=[r for r in rays if dot(a,r)>0];Z=[r for r in rays if dot(a,r)==0];N=[r for r in rays if dot(a,r)<0]
        if N:
            zs={r:frozenset(i for i,u in enumerate(used) if dot(u,r)==0) for r in rays};new=[]
            for p in P:
                for m in N:
                    c=zs[p]&zs[m]
                    if len(c)>=d-2 and not any(c<=zs[r] for r in rays if r!=p and r!=m):
                        x,y=dot(a,p),-dot(a,m);v=tuple(y*i+x*j for i,j in zip(p,m));g=reduce(gcd,v);new.append(tuple(t//g for t in v))
            rays=P+Z+new
        used.append(a)
    return rays
def tree_ineqs(N):
    unit=lambda j,c:tuple(c if i==j else 0 for i in range(3,N+1));z=(0,)*(N-2);f=[None,z,z];R={}
    for n in range(3,N+1):A,B=gfb(n);f.append(tuple(map(sum,zip(f[A],f[B],unit(n,A-B)))))
    for n in range(3,N+1):
        for b in range(1,n//2+1):
            v=tuple(x+y+u-t for x,y,u,t in zip(f[n-b],f[b],unit(n,n-2*b),f[n]))
            if any(v):R.setdefault(norm(v),(n-b,b))
    return R
print('n | inequalities from trees | needed | their splits')
for n in range(5,17):
    d=n-2;X=[tuple((i==j)-(i==j+1) for i in range(d)) for j in range(d)];R=tree_ineqs(n);T=sorted(R,key=lambda v:(sum(map(abs,v)),v))
    need=list(T)
    for a in T:        # remove an inequality if every extreme ray of the cone without it satisfies it
        rest=[b for b in need if b!=a]
        if all(dot(a,r)>=0 for r in dd(X+rest,d)):need=rest
    rays=dd(X+need,d);ck('needed ones are enough',all(dot(a,r)>=0 for a in T for r in rays),n)
    print(n,'|',len(R),'|',len(need),'|',sorted((R[a] for a in need),key=lambda s:(sum(s),s)),flush=True)
print('ALL OK' if bad==0 else 'FAILURES %d'%bad);sys.exit(bad>0)
