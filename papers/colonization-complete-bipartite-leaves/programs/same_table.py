"""b>=a, exact tests.  Table: phase-0 k/D1 (k=rho+b..), chain V(u) (leaves with the smaller weight first, then B: at most b-1), t specials.
(1) local claim: if l>=1,i>=1 and both tops <= tau=j/N then t=a-1 (so a in {2,3}).
(2) in those cases prod*S*N^j/j! >= 1 with S=1/2 (a=2,t=1), 2/9 (a=3,t=2).  Also the inequality for all l,i>=0,t<=min(2,a-1)."""
from fractions import Fraction as F
from math import factorial as fac
import sys
def run(bs,LS,full):
    cases=loc=badloc=bad=0;w=None;wl=None
    for b in bs:
        for a in range(2,b+1):
            sp={0:F(1),1:F(1,2) if a==2 else F(1,3) if a==3 else 1-F(2,a)}
            if a>=3: sp[2]=(1-F(1,a))*(1-F(2,a))
            for L1 in LS:
                for L2 in LS:
                    D1=b+L1;D2=b+L2;N=a+b+L1+L2-1
                    for rho in range(L1+1):
                        W=F(1,D1)+F(1,D2);wt=sorted([F(1,D1)]*rho+[F(1,D2)]*L2)+[W]*(b-1)
                        P=[F(1)];V=[F(0)]
                        for x in wt: V.append(V[-1]+x);P.append(P[-1]*V[-1])
                        Q=[F(1)]
                        for k in range(rho+b,D1+1): Q.append(Q[-1]*F(k,D1))
                        for m in range(len(P)):
                            for i in range(len(Q)):
                                for t,S in sp.items():
                                    j=m+i+t
                                    if not j or j>N or t>a-1: continue
                                    cases+=1;l=m-rho-L2
                                    lc=l>=1 and i>=1 and V[m]<=F(j,N) and F(rho+b+i-1,D1)<=F(j,N)
                                    if not (full or lc): continue
                                    r=P[m]*Q[i]*S*N**j/fac(j);bad+=r<1
                                    if lc:
                                        loc+=1;badloc+=t<a-1
                                        if wl is None or r<wl[0]: wl=(r,a,b,L1,L2,rho,l,i,t)
                                    if w is None or r<w[0]: w=(r,a,b,L1,L2,rho,l,i,t)
    f=lambda z:z and (round(float(z[0]),4),)+z[1:]
    print(f"b in {list(bs)} L in {list(LS)}: cases={cases} inequality<1: {bad} min={f(w)} | local cases={loc} with t<a-1: {badloc} min there={f(wl)}",flush=True)
run(range(2,6),range(1,6),True)
run((2,3,4),(1,2,3,8,20,45),False)
