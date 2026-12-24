"""Exact tests of the individual steps of Sections 5 and 6 (both centres on side A)."""
import sys
from fractions import Fraction as F
from math import factorial as fac,comb,log
from same_conditions import R,cond3,y
from same_small import yh
from scan import solve
# --- Lemma 5.1: rates outside the centres, b>=a ;  Lemma 6.1: slots for a>b
n=bad=0;ex=set()
for a in range(2,13):
    for b in range(a,14):
        for f in range(1,b+1):
            for c in (0,1,2):
                for g in range(1,a-c+1):
                    r=R(a,b,c,g,f);n+=1;e=a-c-g
                    if r<1:
                        ok=(c==1 and e==0 and f==1) or (c==2 and e==0 and (f==1 or (a==3 and f==2)))
                        bad+=not ok; ex.add((c,'e=0','f=%d'%f)+(('a=3',) if f==2 else ()))
print("Lemma 5.1 (b>=a): cases",n,"unexpected:",bad,"exceptions",sorted(ex))
n=bad=ctl=0
for b in range(2,9):
    for a in range(b+1,16):
        for L2 in range(1,6):
            K=L2+a-1;D2=b+L2
            for f in range(1,b+1):
                for g in range(0,a-1):
                    for r2 in range(L2+1):
                        v=R(a,b,2,g,f)+F(b-f+r2,D2);n+=1;bad+=v<F(g+r2,K);ctl+=v<F(g+r2,K-b)if K>b else 0
print("Lemma 6.1 (a>b): cases",n,"bad",bad,"control (K-b):",ctl)
bad=0
for a in range(6,61):
    for b in range(2,a//2+1):
        bad+=y(a,b)!=sorted([min(F(1),F(g*b,a)) for g in range(1,a-2)]+[1-F(2,a),1-F(1,a)])
print("shape of y_g, 6<=a<=60, a>=2b: mismatches",bad)
bad=0
for a in range(20,61):
    for b in range(2,a//2+1):
        M=a-1-b;p=F(1)
        for t in range(1,a): p*=min(F(1),F(t*b,a))*F(M,t);bad+=p<1
        bad+=not cond3(a,b)
print("P_t>=1 and cond3, 20<=a<=60, a>=2b: failures",bad)
# --- (4,2), g=1 in G: p (t/K)^2 <= 3/8
w=max((F(comb(m+t,m)*D**m*K**t*t*t,(D+K)**(m+t)*K*K),D,K,m,t) for D in range(3,16) for K in range(4,31) for t in range(2,K+1) for m in range(0,D+1))
print("(4,2) bound: max p(t/K)^2 =",float(w[0]),w[1:],"<=3/8:",w[0]<=F(3,8))
# --- end to end, b>=a
def bound(a,b,L1,L2,up=F(1)):
    N=a+b+L1+L2-1;B=[F(1)]+[None]*N
    sp={0:F(1),1:F(1,2) if a==2 else F(1,3) if a==3 else 1-F(2,a)}
    if a>=3: sp[2]=(1-F(1,a))*(1-F(2,a))
    for l1,l2 in ((L1,L2),(L2,L1)):
        D1=b+l1;D2=b+l2
        for rho in range(l1+1):
            wt=sorted([F(1,D1)]*rho+[F(1,D2)]*l2)+[F(1,D1)+F(1,D2)]*(b-1);P=[F(1)];s=F(0)
            for x in wt: s+=x;P.append(P[-1]*s)
            Q=[F(1)]
            for k in range(rho+b,D1+1): Q.append(Q[-1]*F(k,D1))
            for m in range(len(P)):
                for i in range(len(Q)):
                    for t,S in sp.items():
                        j=m+i+t
                        if j and j<=N:
                            x=P[m]*Q[i]*S*up
                            if B[j] is None or x<B[j]: B[j]=x
    for j in range(1,N+1): B[j]=B[j-1] if B[j] is None else min(B[j],B[j-1])   # stages of rate >=1 are dropped
    return B
c=f=g=k=0;nm=int(sys.argv[1])
for nn in range(6,nm+1):
    for a in range(2,nn-3):
        for b in range(a,nn-a-1):
            L=nn-a-b
            for L1 in range((L+1)//2,L):
                N=nn-1;M=solve(a,b,(L1,L-L1)+(0,)*(a-2),(0,)*b)[1];P=[F(1)]+[M[j]*fac(j)/F(N)**j for j in range(1,N+1)]
                B=bound(a,b,L1,L-L1);c+=1;f+=any(x<z for x,z in zip(P,B));g+=any(B[j]*N**j<fac(j) for j in range(N+1))
                k+=any(x<z for x,z in zip(P,bound(a,b,L1,L-L1,F(5,4))))
print(f"end to end b>=a, n<={nm}: graphs={c} truth<bound={f} bound<j!/N^j={g} control bound*1.25 truth<bound={k}")
# --- analytic estimate for a>=20 (floats): endpoints b=2 and b=a/2
g=lambda a,b:(a-1)*(1+log(1-b/(a-1)))-a/b-1-0.5*log(a-1)
print("estimate at a=20: b=2: %.3f  b=10: %.3f; min over 20<=a<=400: %.3f"%(g(20,2),g(20,10),min(min(g(a,2),g(a,a/2)) for a in range(20,401))))
