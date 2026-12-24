#!/usr/bin/env python3
"""Checks for u(n), the least number of leaves of an n-universal rooted binary tree.
 1. F(n) = 1 + sum_{s>=2} F(n//s) agrees with the partial sums of the number of ordered factorizations.
 2. each tree in data/minimal_trees.txt contains all n-leaf binary trees (n <= 14; n <= 17 with 'long').
 3. for n in 11,13,...,25 there is no n-universal tree with exactly 1 + sum_{s>=2} u(n//s) leaves; for n = 3..10 there is one
    (for n = 12 the tree with 28 leaves in the data file is one).
    Method: T_h = vertices of height >= h; T_h has u(n//(h+1)) leaves; T_h contains S_h for every n-leaf tree S.
    Only some trees S are required, so 'none' is conclusive.
usage: check_univ.py [long | control]"""
import sys,os,random
from functools import lru_cache
from itertools import combinations
sys.setrecursionlimit(100000)
MODE=sys.argv[1] if len(sys.argv)>1 else '';bad=0
def t(ok,name,info=''):
    global bad
    if not ok: bad+=1;print('FAIL',name,info)
# trees: () leaf, (x,) one child, (x,y) two children, sorted
def nd(*c): return tuple(sorted(c))
@lru_cache(None)
def nl(x): return 1 if not x else sum(map(nl,x))
@lru_cache(None)
def ht(x): return 0 if not x else 1+max(map(ht,x))
@lru_cache(None)
def trees(m): return frozenset([()]) if m==1 else frozenset(nd(x,y) for a in range(1,m//2+1) for x in trees(a) for y in trees(m-a))
@lru_cache(None)
def emb(s,x):
    """s embeds in x: injective, preserves last common ancestors, different children go to different branches"""
    if not s: return True
    if ht(s)>ht(x): return False
    if any(emb(s,y) for y in x): return True
    if len(s)==1: return any(emb(s[0],y) for y in x)
    return len(x)==2 and ((emb(s[0],x[0]) and emb(s[1],x[1])) or (emb(s[0],x[1]) and emb(s[1],x[0])))
@lru_cache(None)
def up(s,h):
    """vertices of height >= h"""
    return None if ht(s)<h else tuple(sorted(y for y in (up(c,h) for c in s) if y is not None))
# 1
M=400;H=[0,1]+[0]*(M-1)
for n in range(2,M+1): H[n]=sum(H[n//d] for d in range(2,n+1) if n%d==0)
F=[0]*(M+1)
for n in range(1,M+1): F[n]=F[n-1]+H[n];t(F[n]==1+sum(F[n//s] for s in range(2,n+1)),'recursion',n)
# 2
u=[0];here=os.path.dirname(os.path.abspath(__file__))
def parse(s):
    st=[[]]
    for c in s:
        if c=='.': st[-1].append(())
        elif c=='(': st.append([])
        else: x=st.pop();t(len(x)==2,'binary');st[-1].append(nd(*x))
    return st[0][0]
for line in open(os.path.join(here,'..','data','minimal_trees.txt')):
    n,m,s=line.split();n=int(n);m=int(m);T=parse(s);u.append(m);t(nl(T)==m,'leaves',n)
    if n<=(17 if MODE=='long' else 14):
        if MODE=='control' and n==12: T=parse(s.replace('(..)','.',1))
        miss=sum(not emb(S,T) for S in trees(n));t(miss==0,'universal',(n,miss));print('n',n,'leaves',m,'F',F[n],'n-leaf trees',len(trees(n)),'missing',miss)
        emb.cache_clear()
# 3
def rnd(m,w,g):
    if m==1: return ()
    r=g.random();a=1 if r<w else (m//2 if r<(1+w)/2 else g.randint(1,m//2));return nd(rnd(a,w,g),rnd(m-a,w,g))
def subst(x,c): return c if not x else nd(*(subst(y,c) for y in x))
def required(n):
    g=random.Random(n);out=set()
    if n<=14: return trees(n)
    for i in range(6000): out.add(rnd(n,(i%8)/8,g))
    cat=()
    for k in range(2,n+1):
        cat=nd((),cat);m=n//k
        for x in (trees(m) if m<=9 else [rnd(m,(i%8)/8,g) for i in range(300)]):
            y=subst(x,cat)
            while nl(y)<n: y=nd((),y)
            out.add(y)
    return out
def positions(x):
    if not x: return 1
    return sum(map(positions,x))+(len(x)==1)
def build(x,on,p):
    if not x: p[0]+=1;return ((),()) if p[0]-1 in on else ((),)
    if len(x)==1: p[0]+=1;f=p[0]-1 in on;y=build(x[0],on,p);return nd(y,()) if f else (y,)
    return nd(build(x[0],on,p),build(x[1],on,p))
def tight(n,extra=None):
    """binary trees with 1+sum u(n//s) leaves that pass all tests; extra: control, allow one more vertex of height 'extra'"""
    S=required(n);cur={()};tested=0
    for h in range(n-2,0,-1):
        R=sorted({up(s,h) for s in S if ht(s)>=h},key=lambda x:-nl(x));N=u[n//(h+1)]+(h==extra);nx=set()
        for x in cur:
            P=positions(x);e=N-nl(x)
            if 0<=e<=P:
                for c in combinations(range(P),e):
                    y=build(x,frozenset(c),[0])
                    if y in nx: continue
                    tested+=1;bad_=False
                    for i,r in enumerate(R):
                        if not emb(r,y): R.insert(0,R.pop(i));bad_=True;break
                    if not bad_: nx.add(y)
        cur=nx;emb.cache_clear()
        if not cur: break
    return cur,tested
for n in [*range(3,12),*range(13,26)]:
    c,k=tight(n);want=n<=10
    if MODE=='control' and n==11: c=set().union(*(tight(n,h)[0] for h in range(1,n-1)))
    t(bool(c)==want,'tight tree',(n,len(c)));L=1+sum(u[n//s] for s in range(2,n+1)) if n//2<len(u) else None
    print('n',n,'1+sum u(n//s) =',L,'F',F[n],'trees',len(c),'tested',k,flush=True)
t([n for n in range(1,13) if u[n]==F[n]]==list(range(1,11))+[12],'equality for n<=12')
print('ALL OK' if not bad else f'{bad} FAILURES');sys.exit(bad>0)
