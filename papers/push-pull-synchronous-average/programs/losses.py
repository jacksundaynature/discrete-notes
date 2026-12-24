"""Checks of Lemma 4 for all connected graphs, c = 1/2; kappa = 3/2-sqrt(2) is kappa' of the paper.  S informed, B boundary, R rest, k=|B|, H = set informed in the next round, D(S) = E(|H| + |N(H) and R|/2), p(S) = P(H not empty),
L(S) = (1-D(S))/p(S), for synchronous push&pull.   usage: losses.py FILE NMIN NMAX [exact]      exact: D and p in rational arithmetic (the comparison with kappa, the sums and the mean times are always floating point)
1. L(S) > 0 only for k=1, i=1, or for k=2 with adjacent boundary vertices, one informed neighbour each, m >= 1 common neighbours in R.   2. k=1: L <= kappa e - beta(e), e = d(u)-1, beta(e) = sqrt2/(1+sqrt(1+1/e)) - 1/2;   k=2: L <= m/(2(N1+N2+3)).
3. the sum of the positive losses along every order <= kappa (n-1).   4. (n <= 7) mean time <= (3-sqrt2)(n-1) - d(s)/2 (slightly stronger than Theorem 4)."""
import sys
from fractions import Fraction
F=Fraction if len(sys.argv)>4 else (lambda a,b=1:a/b);K=1.5-2**.5;c={};top={};kk={}
def chk(k,v,ctl=False):b=c.setdefault(('control ' if ctl else '')+k,[0,0]);b[0]+=1;b[1]+=not v
pc=lambda x:bin(x).count('1');e=1e-10
for l in open(sys.argv[1]):
    l=l.strip();n=ord(l[0])-63
    if not int(sys.argv[2])<=n<=int(sys.argv[3]):continue
    bits=[(ord(x)-63)>>i&1 for x in l[1:] for i in range(5,-1,-1)];nb=[0]*n;t=0
    for j in range(1,n):
        for i in range(j):
            if bits[t]:nb[i]|=1<<j;nb[j]|=1<<i
            t+=1
    d=[pc(x) for x in nb];full=(1<<n)-1;W=[0.]*(full+1);T=[0.]*(full+1)
    for S in range(full-1,0,-1):
        B=[v for v in range(n) if not S>>v&1 and nb[v]&S];bm=sum(1<<v for v in B);R=full&~S&~bm;k=len(B)
        def none(X):
            q=F(1)
            for v in range(n):
                if X>>v&1:q*=1-F(pc(nb[v]&S),d[v])
                elif S>>v&1 and nb[v]&X:q*=1-F(pc(nb[v]&X),d[v])
            return q
        D=sum(1-none(1<<v) for v in B)+sum((1-none(nb[w]&bm))/2 for w in range(n) if R>>w&1);p=1-none(bm);L=(1-D)/p;L=0 if abs(L)<e else L
        if L>0:
            I=[pc(nb[v]&S) for v in B];N=[pc(nb[v]&R) for v in B];m=pc(nb[B[0]]&nb[B[-1]]&R)
            ok=I==[1] or (k==2 and I==[1,1] and nb[B[0]]>>B[1]&1 and m>0);chk('positive loss only in the two cases',ok);kk[k]=kk.get(k,0)+1
            if k==1:u=[x for x in range(n) if S>>x&1 and nb[B[0]]>>x&1][0];a=d[u]-1;b=2**.5/(1+(1+1/a)**.5)-.5;chk('k=1: e >= 3',a>=3);chk('k=1: L <= kappa e - beta(e)',L<=K*a-b+e);chk('k=1: L <= kappa e - beta(e) - 0.05',L<=K*a-b-.05+e,1)
            if k==2:chk('k=2: L <= m/(2(N1+N2+3))',L<=m/(2*(sum(N)+3))+e);chk('k=2: L <= 0.7 m/(2(N1+N2+3))',L<=.7*m/(2*(sum(N)+3))+e,1)
        W[S]=max(0.,float(L))+max(W[S|1<<v] for v in B)
        if n<=7:
            f=[float(none(bm&~sum(1<<B[i] for i in range(k) if m>>i&1))) for m in range(1<<k)]
            for i in range(k):
                for m in range(1<<k):
                    if m>>i&1:f[m]-=f[m^(1<<i)]
            T[S]=(1+sum(f[m]*T[S|sum(1<<B[i] for i in range(k) if m>>i&1)] for m in range(1,1<<k)))/(1-f[0])
    for s in range(n):
        chk('sum of positive losses <= kappa (n-1)',W[1<<s]<=K*(n-1)+e);chk('sum of positive losses <= 0.2 kappa (n-1)',W[1<<s]<=.2*K*(n-1)+e,1);top[n]=max(top.get(n,0),W[1<<s]/(n-1))
        if n<=7:chk('mean <= (3-sqrt2)(n-1)-d/2',T[1<<s]<=(3-2**.5)*(n-1)-d[s]/2+e);chk('mean <= 1.2(n-1)-d/2',T[1<<s]<=1.2*(n-1)-d[s]/2+e,1)
for k,(a,b) in sorted(c.items()):print(f'{k:48s} tested {a:8d} failures {b}')
print('largest sum/(n-1), kappa = %.5f:'%K,{n:round(x,5) for n,x in top.items()})
print('losing sets by k:',kk)
sys.exit(3 if any((b>0)!=k.startswith('control') for k,(a,b) in c.items()) else 0)
