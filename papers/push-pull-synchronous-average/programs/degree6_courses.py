"""Inequality (4.2) of the paper: sums of L along courses, c = 1/3, synchronous push&pull, exact (rational).   usage: degree6_courses.py FILE NMIN NMAX [SHIFT]
D(S) = E(|H| + |N(H) and R|/3), p(S) = P(H not empty), L(S) = (1-D(S))/p(S).  W(s) = largest sum of L over a course from {s} (all steps of positive probability).
Claim (maximum degree <= 6): W(s) <= (d(s)-2)/3 - SHIFT (SHIFT=0; other values are controls), equality only for a path started at an end; D >= 1 if |B| >= 2.  The table shows every maximum degree."""
import sys
from fractions import Fraction as F
Z=F(sys.argv[4]) if len(sys.argv)>4 else F(0);pc=lambda x:bin(x).count('1');t={}
for l in open(sys.argv[1]):
    l=l.strip();n=ord(l[0])-63
    if not int(sys.argv[2])<=n<=int(sys.argv[3]):continue
    bits=[(ord(x)-63)>>i&1 for x in l[1:] for i in range(5,-1,-1)];nb=[0]*n;z=0
    for j in range(1,n):
        for i in range(j):
            if bits[z]:nb[i]|=1<<j;nb[j]|=1<<i
            z+=1
    d=[pc(x) for x in nb];full=(1<<n)-1;V=[F(0)]*(full+1);r=t.setdefault(max(d),[0,0,0,0,None,0]);r[0]+=1
    for S in range(full-1,0,-1):
        B=[v for v in range(n) if not S>>v&1 and nb[v]&S];bm=sum(1<<v for v in B);R=full&~S&~bm;k=len(B)
        def none(Y):
            q=F(1)
            for v in range(n):
                if Y>>v&1:q*=1-F(pc(nb[v]&S),d[v])
                elif S>>v&1 and nb[v]&Y:q*=1-F(pc(nb[v]&Y),d[v])
            return q
        D=sum(1-none(1<<v) for v in B)+sum(1-none(nb[w]&bm) for w in range(n) if R>>w&1)*F(1,3);p=1-none(bm);r[1]+=k>=2 and D<1
        f=[none(bm&~sum(1<<B[i] for i in range(k) if m>>i&1)) for m in range(1<<k)]
        for i in range(k):
            for m in range(1<<k):
                if m>>i&1:f[m]-=f[m^(1<<i)]
        V[S]=(1-D)/p+max(V[S|sum(1<<B[i] for i in range(k) if m>>i&1)] for m in range(1,1<<k) if f[m])
    for s in range(n):
        x=V[1<<s]-F(d[s]-2,3)+Z;r[2]+=1;r[3]+=x>0;path=max(d)<=2 and d[s]==1 and sum(d)==2*n-2;r[5]+=(x==0)!=path and Z==0
        if not path and (r[4] is None or x>r[4]):r[4]=x
bad=0
for D,(g,a,s,b,m,q) in sorted(t.items()):
    print(f'max degree {D}: graphs {g}, sets with |B|>=2 and D<1: {a}, starts {s}, W > bound: {b}, wrong equality: {q}, largest W - bound without path ends: {float(m) if m is not None else None}')
    if D<=6:bad+=a+b+q
sys.exit(3 if bad else 0)
