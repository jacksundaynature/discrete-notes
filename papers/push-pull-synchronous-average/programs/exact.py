"""Exact largest mean time ast_s of synchronous push&pull over graphs in graph6 format, all starts (rational arithmetic, no rounding).
usage: exact.py FILE NMIN NMAX [LOWER]    Exit status 3 if a graph has ast_s > (4/3)n-2-LOWER, or one that is not a path has ast_s >= (4/3)n-2-LOWER."""
import sys
from fractions import Fraction as F
from math import gcd,prod
LO=F(sys.argv[4]) if len(sys.argv)>4 else F(0);res={};bad=0
for l in open(sys.argv[1]):
    l=l.strip();n=ord(l[0])-63
    if not int(sys.argv[2])<=n<=int(sys.argv[3]):continue
    bits=[(ord(x)-63)>>i&1 for x in l[1:] for i in range(5,-1,-1)];nb=[0]*n;k=0
    for j in range(1,n):
        for i in range(j):
            if bits[k]:nb[i]|=1<<j;nb[j]|=1<<i
            k+=1
    d=[bin(x).count('1') for x in nb];D=prod(d);full=(1<<n)-1;N=[0]*(full+1);Q=[1]*(full+1)        # E(S)=N[S]/Q[S]
    for S in range(full-1,0,-1):
        B=[v for v in range(n) if not S>>v&1 and nb[v]&S];b=len(B);f=[];X=[]
        for m in range(1<<b):                      # D * P(nobody outside S and X learns the rumour), an integer
            x=0
            for i in range(b):
                if m>>i&1:x|=1<<B[i]
            o=full^S^x;q=1
            for v in range(n):q*=d[v]-bin(nb[v]&(o if S>>v&1 else S if o>>v&1 else 0)).count('1')
            f.append(q);X.append(S|x)
        for i in range(b):
            for m in range(1<<b):
                if m>>i&1:f[m]-=f[m^(1<<i)]
        assert min(f)>=0 and sum(f)==D
        a,c=D,1                                    # a/c = D + sum f[m] E(X[m])
        for m in range(1,1<<b):
            if f[m] and X[m]!=full:
                y,z=N[X[m]],Q[X[m]];g=gcd(c,z);a,c=a*(z//g)+f[m]*y*(c//g),c//g*z
        c*=D-f[0];g=gcd(a,c);N[S],Q[S]=a//g,c//g
    M=max(F(N[1<<v],Q[1<<v]) for v in range(n));path=sum(d)==2*n-2 and max(d)<=2;t=F(4*n,3)-2-LO
    bad+=M>t or (M==t and not path) or (LO>0 and M==t);r=res.setdefault(n,[0,F(0),F(0)]);r[0]+=1
    if path:r[1]=M
    else:r[2]=max(r[2],M)
for n,(c,p,o) in sorted(res.items()):print(f'n {n} graphs {c} path {p} (4/3)n-2 = {F(4*n,3)-2} equal {p==F(4*n,3)-2}  largest value of another graph {o} = {float(o):.6f}')
print(f'violations with LOWER = {LO}: {bad}');sys.exit(3 if bad else 0)
