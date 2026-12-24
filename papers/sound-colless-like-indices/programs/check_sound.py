#!/usr/bin/env python3
"""Checks for paper.md (exact arithmetic, standard library).
python3 check_sound.py            all checks
python3 check_sound.py control    false versions of the claims; all lines must be FAIL"""
import sys,random
from collections import Counter
from fractions import Fraction as Q
CONTROL=sys.argv[1:]==['control'];c=Counter();bad=Counter()
def ck(name,ok,*info):
    c[name]+=1
    if not ok:
        if not bad[name]:print('FAIL',name,*info)
        bad[name]+=1
def size(f,w):
    s=f(0)
    for d in reversed(w):s=f(d)+d*s
    return s
def prod(w):
    p=1
    for d in w:p*=d
    return p
# trees as nested tuples, and the index computed from the tree
def sym(w):return tuple([sym(w[1:])]*w[0]) if w else ()
def fsize(f,t):return f(len(t))+sum(fsize(f,z) for z in t)
def canon(t):return tuple(sorted(canon(z) for z in t))
def fullsym(t):return all(fullsym(z) for z in t) and len({canon(z) for z in t})<=1
def mdm(x):x=sorted(x);n=len(x);m=Q(x[(n-1)//2]+x[n//2])/2;return sum(abs(a-m) for a in x)/n
def var(x):n=len(x);m=Q(sum(x))/n;return sum((a-m)**2 for a in x)/(n-1)
def index(D,f,t):return sum(index(D,f,z) for z in t)+D([fsize(f,z) for z in t]) if t else 0
def words(D,X):
    """dict n -> words over D with product n, n<=X"""
    S={1:[()]}
    for n in range(2,X+1):
        l=[(d,)+w for d in D if d<=n and n%d==0 and n//d in S for w in S[n//d]]
        if l:S[n]=l
    return S
def first(S,g):
    """least n with two words of product n and the same g(word)"""
    for n in sorted(S):
        M={}
        for w in S[n]:
            v=g(w)
            if v in M:return n,M[v],w
            M[v]=w
if not CONTROL:
    # 1. collisions for given f and the trees made from them
    W=words((2,3,4),60000);random.seed(1)
    fs=[('1',lambda d:1),('d',lambda d:d),('d^2',lambda d:d*d),('2^d',lambda d:2**d),('d^2+d/3',lambda d:Q(3*d*d+d,3))]
    for i in range(6):
        v=[random.randint(0,20) for _ in range(5)];fs.append(('f(0),f(2),f(3),f(4)=%d,%d,%d,%d'%(v[0],v[2],v[3],v[4]),lambda d,v=v:v[d]))
    for name,f in fs:
        r=first(W,lambda w:size(f,w));ck('collision over {2,3,4} with the same number of leaves',r is not None,name)
        n,u,w=r;print('f = %s: %d leaves, %s and %s, size %s'%(name,n,u,w,size(f,u)))
        ck('same number of leaves, different words',u!=w and prod(u)==prod(w)==n and size(f,u)==size(f,w),name)
        if n<=3000:
            t=(sym(u),sym(w));ck('index of the tree is 0, not fully symmetric',fsize(f,t[0])==size(f,u) and index(mdm,f,t)==0==index(var,f,t) and not fullsym(t),name)
    # 2. number of words, and the constant in Section 4
    ck('2^-s+3^-s+4^-s>1 for s=27/25',all(Q(a,10**4)**25*d**27<1 for d,a in ((2,4730),(3,3050),(4,2237))) and 4730+3050+2237>10**4)
    N=0;X=60000
    for n in range(1,X+1):
        N+=len(W.get(n,()));ck('number of words >= (X/4)^(27/25)',N**25*4**27>=(n+1)**27,n,N)
# 3. Section 3: the construction
def left(D):
    g={};s=Q(0)
    for d in D:g[d]=s;s+=Q(1,d)
    return g,s
for D in ((2,3,4),(2,3,4,5)) if CONTROL else ((2,3),(2,3,6),(2,4,8,16,32,64),(3,4,5,6),(2,3,7,43),(3,4,6,7,10),tuple(range(12,31))):
    g,s=left(D);S=words(D,3000);r=first(S,lambda w:size(lambda d:d*g[d] if d else 0,w))
    ck('construction for D has no collision',r is None,D,'sum',s,r)
    if not CONTROL:ck('sum of 1/d at most 1',s<=1);print('D =',D if len(D)<9 else (D[0],'...',D[-1]),'sum of 1/d =',s,'words',sum(map(len,S.values())))
if CONTROL:
    # e^n replaced by a generic f: no collision, so the claim must fail
    B={d:random.Random(d).getrandbits(300) for d in range(2,3001)};B[0]=0
    ck('collision for 300-bit random values',first(words((2,3,4),3000),lambda w:size(B.get,w)) is not None)
    ck('collision for the pair (d^2,d^3) below 48 leaves',first(words(range(2,48),47),lambda w:(size(lambda d:d*d,w),size(lambda d:d**3,w))) is not None)
    print('control:',dict(bad));sys.exit(1 if bad else 0)
# 4. Section 6 and the examples from the literature
A=words(range(2,3001),3000)
p=lambda k:(lambda d:d**k if d else 0)
r=first(A,lambda w:(size(p(2),w),size(p(3),w)));print('d^2 and d^3 at once:',r);ck('d^2 and d^3',r==(48,(2,2,2,2,3),(6,2,2,2)),r)
one=lambda d:1 if d else 0
r=first(A,lambda w:(size(one,w),size(p(2),w)));print('1 and d^2 at once:',r);ck('1 and d^2',r is not None)
r=first(A,lambda w:(size(one,w),size(p(2),w),size(p(3),w)));print('1, d^2 and d^3 at once, up to 3000 leaves:',r);ck('1, d^2, d^3',r is None)
ck('[MRR] example 11',all(size(lambda d:a*d*d+b*d+e,(2,2,2,7))==size(lambda d:a*d*d+b*d+e,(14,4))==420*a+70*b+71*e for a,b,e in ((1,0,0),(0,1,0),(0,0,1))))
h=lambda d:2**(d//2)
ck('r^2=2, degrees 8,10,12',size(h,(8,10))==size(h,(12,8))==352)
print('ALL OK' if not bad else 'FAILURES',sum(c.values()));print(dict(c));sys.exit(bool(bad))
