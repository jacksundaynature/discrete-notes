"""Exact check (rational) of Lemma 4 (sets with a positive loss, c = 1/2), true push&pull, for random configurations: up to 7 vertices outside S with a random graph on them,
boundary vertices with 1 to 3 informed neighbours, and informed vertices of any degree (1 to 1000), which may have several neighbours outside S.   usage: states.py SEED NUMBER"""
import random,sys
from fractions import Fraction as F
random.seed(int(sys.argv[1]));c={};kk={};mm={};bad=0
def chk(k,v,ctl=False):b=c.setdefault(('control ' if ctl else '')+k,[0,0]);b[0]+=1;b[1]+=not v
for _ in range(int(sys.argv[2])):
    n=random.randint(1,7);z=random.random();nb=[set() for _ in range(n)]
    for i in range(n):
        for j in range(i):
            if random.random()<z:nb[i].add(j);nb[j].add(i)
    k=random.choice((1,2,2,2,3,4));k=min(k,n);B=range(k)
    if k==2 and random.random()<.7:                               # favour adjacent pairs with common neighbours
        nb[0].add(1);nb[1].add(0)
        for w in range(2,n):
            if random.random()<.7:
                for v in B:nb[v].add(w);nb[w].add(v)
    h=random.randint(1,4);H=[set() for _ in range(h)];I=[set() for _ in range(k)]
    for v in B:
        for x in random.sample(range(h),min(h,random.choice((1,1,1,2,3)))):I[v].add(x);H[x].add(v)
    deg=[max(1,len(a))+random.choice((0,1,3,10,100,1000)) for a in H];d=[len(nb[v])+(len(I[v]) if v<k else 0) for v in range(n)]
    def none(X):
        q=F(1)
        for v in X:q*=1-F(len(I[v]),d[v])
        for x in range(h):q*=1-F(len(H[x]&X),deg[x])
        return q
    b=set(B);D=sum(1-none({v}) for v in B)+sum(1-none(nb[w]&b) for w in range(k,n))*F(1,2);p=1-none(b)
    if D>=1:continue
    L=(1-D)/p;kk[k]=kk.get(k,0)+1;N=[len([w for w in nb[v] if w>=k]) for v in B]
    m=len([w for w in nb[0]&nb[1] if w>=k]) if k==2 else 0
    chk('losing set of one of the two kinds',k<=2 and all(len(i)==1 for i in I) and (k==1 or (1 in nb[0] and m>0)))
    if k==1:e=deg[next(iter(I[0]))]-1;chk('k=1: L = eN/(e+N+1)-N/2',L==F(e*N[0],e+N[0]+1)-F(N[0],2))
    if k==2:mm[m]=mm.get(m,0)+1;l=F(m,2*(sum(N)+3));chk('k=2: L <= m/(2(N1+N2+3))',L<=l);chk('k=2: L <= 0.95 m/(2(N1+N2+3))',L<=F(95,100)*l,1)
for k,(a,b) in sorted(c.items()):print(f'{k:44s} tested {a:8d} failures {b}')
print('losing sets by k:',dict(sorted(kk.items())),' k=2 by m:',dict(sorted(mm.items())))
sys.exit(3 if any((b>0)!=k.startswith('control') for k,(a,b) in c.items()) or set(kk)!={1,2} else 0)
