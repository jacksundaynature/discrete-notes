"""Exact checks for Lemma 4.2 (two centres on opposite sides)."""
from fractions import Fraction as F
from math import comb
def G(K,y0=F(1,2),lo=3,full=False):
    n=b1=b2=0;w=0
    for A in range(lo,K+1):
        for B in range(lo,K+1):
            N=A+B-1
            for m in range(A+1):
                for t in range(B+(1 if full else 0)):
                    j=m+t
                    if not j or j>N: continue
                    n+=1;num=comb(j,m)*A**m*B**t;den=N**j
                    b1+=num>den
                    if t:
                        r=F(num,den)*t/B/(y0+F(1,A)); b2+=r>1
                        if r>w: w=r;at=(A,B,m,t)
    return n,b1,b2,round(float(w),5),at
print("(G) 3<=D<=26:",G(26)); print("control y=0.3+1/D1:",G(20,F(3,10))); print("control D>=2 and t<=D2:",G(12,lo=2,full=True))
E3=F(27183,10000)
beta=lambda m,t:F(comb(m+t,m)*m**m*t**t,(m+t)**(m+t))
Gam=lambda m,t:beta(m,t)*F(t+1,t)**(t-1)
for m,lim in ((3,F(62,100)),(5,F(55,100)),(8,F(1,2))):
    t0=next(t for t in range(2,2000) if beta(m,t)*E3<=lim)
    v=[Gam(m,t) for t in range(2,t0)]
    print(f"Gamma({m},t)<={float(lim)}: tail from t0={t0}; max for t<t0 = {float(max(v)):.5f}; ok={max(v)<=lim}")
g3=lambda t:F(9*t*(t+2)*(t+1)**t,2*(t+3)**(t+2))
print("m=2, D1=3: max t<=12 =",round(float(max(g3(t) for t in range(2,13))),5),"<=0.7:",max(g3(t) for t in range(2,13))<=F(7,10))
print("0.62*(5/4)^5/4 =",float(F(62,100)*F(5,4)**5/4))
