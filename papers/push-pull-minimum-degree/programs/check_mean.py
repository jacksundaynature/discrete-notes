"""Tests of Lemma 7.1 and Lemma 5.3 on random graphs with minimum degree at least 13, in exact arithmetic.  Not part of the proofs.

usage: check_mean.py [NUMBER OF GRAPHS]     default 300
The classes are computed with maximum flows; the next vertex is chosen with the true probabilities.
Exit status 3 if a step fails or a control does not fail.
"""
import random,sys
from fractions import Fraction as F
from math import lcm
def flow(cap,s,t):               # Edmonds-Karp, integer capacities; returns the value and the source side
    r=[dict(c) for c in cap];f=0
    while 1:
        p={s:None};q=[s]
        for u in q:
            for v,c in r[u].items():
                if c>0 and v not in p: p[v]=u;q.append(v)
            if t in p: break
        if t not in p: return f,set(p)
        m=None;v=t
        while p[v] is not None: c=r[p[v]][v];m=c if m is None else min(m,c);v=p[v]
        v=t
        while p[v] is not None: r[p[v]][v]-=m;r[v][p[v]]+=m;v=p[v]
        f+=m
random.seed(99);bad={};ctl={}
def chk(k,v,t=bad): b=t.setdefault(k,[0,0]);b[0]+=1;b[1]+=not v
def graph():
    N=[]
    def e(u,v): N[u].add(v);N[v].add(u)
    def clique(m): b=list(range(len(N),len(N)+m));N.extend(set(b)-{v} for v in b);return b
    t=random.random()
    if t<.2:                    # one vertex joined to many cliques
        N.append(set())
        for _ in range(random.randint(13,18)): e(0,random.choice(clique(random.choice((14,16,20)))))
        return N
    if t<.45:                   # a large clique, several small ones, each joined to it, and a cycle through the small ones
        a=clique(60);bs=[clique(14) for _ in range(random.randint(2,4))]
        for i,b in enumerate(bs):
            if i==0 or random.random()<.5: e(a[i],b[0])
            if i: e(bs[i-1][1],b[2])
        if len(bs)>2: e(bs[-1][3],a[9])
        return N
    B=[clique(random.choice((14,14,18,24,40)))]
    for i in range(random.randint(1,6)):
        b=clique(random.choice((14,14,18,24,40)));old=B[random.choice((i,random.randrange(i+1)))];hub=random.random()
        for _ in range(random.choice((1,1,2,3,4))): e(old[0] if hub<.6 else random.choice(old),b[0] if hub>.3 else random.choice(b))
        B.append(b)
    if len(B)>2 and random.random()<.5:                              # an edge between two cliques: not a tree
        a,b=random.sample(B,2);e(random.choice(a),random.choice(b))
    return N
runs=multi=two=0;pm=0
for it in range(int(sys.argv[1]) if len(sys.argv)>1 else 300):
    N=graph();n=len(N);d=[len(x) for x in N];L=lcm(*d);cap=[{v:L//d[u]+L//d[v] for v in N[u]} for u in range(n)];p=[0]*n;fl=[0]*n
    for i in range(1,n):
        f,X=flow(cap,i,p[i]);fl[i]=f
        for j in range(i+1,n):
            if j in X and p[j]==p[i]: p[j]=i
    for eps in (F(1,4),F(1,6),F(1,10)):
        if eps*min(d)<=1: continue
        th=1/(2*(1-eps));c=list(range(n))
        for i in range(1,n): c[i]=c[p[i]] if fl[i]>=eps*L else i
        cl=sorted(set(c));D={k:max(d[v] for v in range(n) if c[v]==k) for k in cl}
        inter=[(u,v) for u in range(n) for v in N[u] if u<v and c[u]!=c[v]];random.shuffle(inter);comp={k:k for k in cl};Qe=[]
        def find(k):
            while comp[k]!=k:k=comp[k]
            return k
        for u,v in inter:
            a,b=find(c[u]),find(c[v])
            if a!=b: comp[a]=b;Qe.append((c[u],c[v]))
        for _ in range(3):
            runs+=1;S={random.randrange(n)};o=list(S);A=[F(0)];pays=[];ts=[];a=None
            while len(S)<n:
                bd=[(u,v) for u in S for v in N[u] if v not in S];w=[cap[u][v] for u,v in bd];a=F(sum(w),L);A.append(a);e=random.choices(bd,w)[0]
                if a<eps:
                    I={c[v] for v in S};qb=[(x,y) if x in I else (y,x) for x,y in Qe if (x in I)!=(y in I)];M=max(D[x] for x,y in qb)
                    def pay(k):
                        y=D[k]
                        if len(qb)==1 and k==qb[0][1]: return F(M+y,4)
                        return F(y,2)-F(max(0,y-M),4)
                    ex=sum(F(x,L)*pay(c[v]) for (u,v),x in zip(bd,w));chk('Lemma 7.1 (a)',ex>=1+F(max(0,len(bd)-2),4));chk('(a) with payment y/2',sum(F(x,L)*F(D[c[v]],2) for (u,v),x in zip(bd,w))>=1,ctl);two+=len(qb)>=2
                    ts.append(len(S));pays.append(pay(c[e[1]]))
                S.add(e[1]);o.append(e[1])
            if not ts: continue
            A.append(F(0));g=[0]+ts+[n];pos={v:i for i,v in enumerate(o)};Z=[max(d[v] for v in o[g[i]:g[i+1]]) for i in range(len(g)-1)]
            multi+=any(len({c[v] for v in o[g[i]:g[i+1]]})>1 for i in range(len(g)-1))
            chk('Lemma 7.1 (b)',sum(pays)<=F(Z[0],4)+F(sum(Z[1:]),2));chk('(b) with 0.45 in place of 1/2',sum(pays)<=F(Z[0],4)+F(45*sum(Z[1:]),100),ctl)
            for i in range(len(g)-1):
                lo,hi=g[i],g[i+1];s=hi-lo;x=random.choice([v for v in o[lo:hi] if d[v]==Z[i]]);pi=sum(pos[u]<lo for u in N[x]);q=sum(pos[u]>=hi for u in N[x]);pb=max(pi,1);pm=max(pm,pi);h=s-1+pb-(1-eps)*Z[i]
                chk('p,q<eps D and (5.5)',pi<eps*Z[i] and q<eps*Z[i] and h>=0)
                chk('(7.2)',F(Z[i],2)-F(max(0,pi-2),1)/(4*eps)<=th*(s-h)+th)
                for k in range(lo+1,hi):
                    m=k-lo;L1=min((1-eps)*(2*(m-h)+1)/(s-h),eps+2*(1-2*eps)*(m-h)/(s-1-h));L2=eps+2*(1-2*eps)*(s-m-h)/(s-1-h);l=L1 if pos[x]>=k else L2
                    inn=pos[x]>=k;y=F(sum((2 if lo<=pos[u]<hi else 1) for u in N[x] if (pos[u]<k)==inn),Z[i])
                    chk('(5.10)',A[k]>=max(eps,min(L1,L2)));chk('(5.10), proof',A[k]>=y and (y>=l or l<=eps));chk('(5.10), proof: L+2eps',y>=l+2*eps or l<=eps,ctl)
print('runs',runs,'with an interval of several classes',multi,'thin states with two or more Q-edges',two,'largest p',pm)
for t,x in (('',bad),('control ',ctl)):
    for k,v in x.items(): print('%-40s tested %8d failures %d'%(t+k,*v))
sys.exit(3 if any(v[1] for v in bad.values()) or not all(v[1] for v in ctl.values()) else 0)
