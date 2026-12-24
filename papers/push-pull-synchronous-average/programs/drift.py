"""Checks for Theorems 2 and 3 (all graphs), exact fractions except where kappa occurs.  usage: drift.py data/connected_3_8.g6 NMAX
S informed, B its boundary, R the rest, k=|B|, H the set informed in the next round, D_c(S) = E(|H| + c |N(H) and R|), kappa = (1-sqrt(3/5))^2."""
import sys,random
from fractions import Fraction as F
random.seed(8);K=(1-.6**.5)**2;c={}
def chk(k,v,ctl=False):b=c.setdefault(('control ' if ctl else '')+k,[0,0]);b[0]+=1;b[1]+=not v
pc=lambda x:bin(x).count('1')
for l in open(sys.argv[1]):
    l=l.strip();n=ord(l[0])-63
    if n>int(sys.argv[2]):continue
    bits=[(ord(x)-63)>>i&1 for x in l[1:] for i in range(5,-1,-1)];nb=[0]*n;k=0
    for j in range(1,n):
        for i in range(j):
            if bits[k]:nb[i]|=1<<j;nb[j]|=1<<i
            k+=1
    d=[pc(x) for x in nb];full=(1<<n)-1;W=[0.]*(full+1);ast=[[0.]*(full+1) for _ in range(2)]
    for S in range(full-1,0,-1):
        B=[v for v in range(n) if not S>>v&1 and nb[v]&S];bm=sum(1<<v for v in B);R=[w for w in range(n) if not (S|bm)>>w&1];k=len(B)
        def none(X,push):                          # P(no vertex of X learns the rumour in this round)
            q=F(1)
            for v in range(n):
                if X>>v&1:q*=1-F(pc(nb[v]&S),d[v])
                elif push and S>>v&1:q*=1-F(pc(nb[v]&X),d[v])
            return q
        for push in(0,1):
            h=sum(1-none(1<<v,push) for v in B);r=sum(1-none(nb[w]&bm,push) for w in R);name='push&pull ' if push else 'pull only '
            chk(name+'D_1 >= 1',h+r>=1)
            if k>=2:chk(name+'k>=2: D_{3/5} >= 1',h+F(3,5)*r>=1)
            if not push:
                chk('pull only D_{9/10} >= 1',h+F(9,10)*r>=1,1)
                if k>=2:chk('pull only k>=2: D_{59/100} >= 1',h+F(59,100)*r>=1,1)
            f=[float(none(bm&~sum(1<<B[i] for i in range(k) if m>>i&1),push)) for m in range(1<<k)]
            for i in range(k):
                for m in range(1<<k):
                    if m>>i&1:f[m]-=f[m^(1<<i)]
            ast[push][S]=(1+sum(f[m]*ast[push][S|sum(1<<B[i] for i in range(k) if m>>i&1)] for m in range(1,1<<k)))/(1-f[0])
        L=0.
        if k==1:
            v=B[0];p=1-none(bm,1);L=1/p-1-F(3,5)*len([w for w in R if nb[v]>>w&1]);i=pc(nb[v]&S)
            if i>1:chk('k=1, i>=2: loss <= 0',L<=0)
            else:u=[x for x in range(n) if S>>x&1 and nb[v]>>x&1][0];chk('k=1, i=1: loss <= kappa(d(u)-1)',float(L)<=K*(d[u]-1)+1e-12)
        W[S]=max(0.,float(L))+max(W[S|1<<v] for v in B)
    for v in range(n):
        chk('positive losses of every order <= kappa(n-1)',W[1<<v]<=K*(n-1)+1e-12)
        a=(1.6+K)*(n-1)-.6*d[v];chk('Theorem 2',ast[1][1<<v]<=a+1e-9);chk('Theorem 2 with 1.2(n-1)-0.6d',ast[1][1<<v]<=1.2*(n-1)-.6*d[v]+1e-9,1)
        chk('Theorem 3 (pull only)',ast[0][1<<v]<=2*(n-1)-d[v]+1e-9);chk('Theorem 3 with bound - 0.01',ast[0][1<<v]<=2*(n-1)-d[v]-.01,1)
for _ in range(20000):                               # abstract configurations with p_v = 1/(k+N_v), the smallest possible: random incidence of B and R
    k=random.randint(2,7);m=random.randint(0,9);z=random.random();A=[[random.random()<z for _ in range(m)] for _ in range(k)];p=[F(1,k+sum(a)) for a in A];r=F(0)
    for w in range(m):
        q=F(1)
        for v in range(k):
            if A[v][w]:q*=1-p[v]
        r+=1-q
    chk('random configurations, k>=2: D_{3/5} >= 1',sum(p)+F(3,5)*r>=1);chk('random configurations, D_{1/2} >= 1',sum(p)+r/2>=1,1)
for k,(a,b) in sorted(c.items()):print(f'{k:52s} tested {a:7d} failures {b}')
sys.exit(3 if any((b>0)!=k.startswith('control') for k,(a,b) in c.items()) else 0)
