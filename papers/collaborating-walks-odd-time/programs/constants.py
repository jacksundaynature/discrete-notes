"""Exact (rational) verification of every numerical inequality used in the proof. Exit 0 iff all hold."""
from fractions import Fraction as F
from math import isqrt
ok=True
def check(name,c):
    global ok; ok&=bool(c); print('OK  ' if c else 'FAIL',name)
def sqrt_up(x):            # rational upper bound of sqrt(x), x>=0
    D=10**8; return F(isqrt((x.numerator*D*D)//x.denominator+1)+1,D)
N=4000
cell=[(F(i,N),F(i+1,N)) for i in range(N)]
# (K1) y^2 <= (1+y)^2 (2/25 + y^2/5) on [0,1]
check('K1',all((1+a)**2*(F(2,25)+a*a/5)>=b*b for a,b in cell))
# (K2) A3 = sup y(1-2y^2(1+y)^2)+ <= 0.2095 ; A5 = sup y^3(1-2y^2(1+y)^2)+ <= 0.0250 ; zero for y>=1/2
A3,A5=F(2095,10000),F(250,10000)
g=lambda y:max(F(0),1-2*y*y*(1+y)**2)
check('K2 A3',all(b*g(a)<=A3 for a,b in cell)); check('K2 A5',all(b**3*g(a)<=A5 for a,b in cell)); check('K2 cut',g(F(1,2))==0)
check('K3 cut',1-F(8,9)*F(1,2)*F(9,4)==0)
a3,a5=8*A3,32*A5
delta=lambda q:(1-q)-F(1,8)-F(32,243)*q
# light vertices
r=lambda p:(1-2*p)/(1-p)           # 1-kappa
def c(p): return 1-(F(1,50)+F(27,1280))*(1-p)**2/(1-2*p)**3-(1-p)**2/(16*(1-2*p)**2)
check('light: c(7/20)>0',c(F(7,20))>0)
def h(p,T):
    v=c(p)*(1-p)*(2*r(p))**T
    if T==3 and r(p)>=F(53,100): v=max(v,8*(1-p)*r(p)*(r(p)**3-F(53,100)*p/(1-p)**2))
    return v
Q=F(13,20); S3=lambda G,q:G*(a3+F(8,3)*q*sqrt_up(4*G/(3*delta(q)))); S5=lambda G,q:G*(a5+4*q)
S={3:S3,5:S5}
check('4qN2<delta for q<=13/20',4*Q/27<delta(Q))
P0=F(13,40)
def Lcells(lo,hi,n): return [(lo+(hi-lo)*i/n,lo+(hi-lo)*(i+1)/n) for i in range(n)]
for T in (3,5):
    U=S[T](Q/27,Q); L0=F(9,1000) if T==3 else F(4,1000)
    # case 1 : one negative vertex. (a) L0<=L<=3/10
    m=min(a*h(b,T)/U for a,b in Lcells(L0,F(3,10),3000)); check(f'T{T} case1a  min ratio {float(m):.3f}',m>=1)
    # (b) L>=3/10 , all p_x<=3/10
    check(f'T{T} case1b ratio {float(F(3,10)*h(F(3,10),T)/U):.3f}',F(3,10)*h(F(3,10),T)>=U)
    # (c) some p_x in (3/10,13/40): then p_w in (3/10,7/20]
    if T==3: check(f'T3 case1c ratio {float(F(3,10)*h(P0,3)/U):.3f}',F(3,10)*h(P0,3)>=U)
    else:
        x=F(3,10)*(h(P0,5)+h(F(1,3),5)); y=F(3,10)*h(F(19,60),5)
        check(f'T5 case1c ratios {float(x/U):.3f} {float(y/U):.3f}',x>=U and y>=U)
    # (d) L<=L0 : eps=L/p_w<=1/5 or >=1/5
    G=F(12,5)*L0; check(f'T{T} case1d eps<=1/5 ratio {float(L0*h(L0,T)/S[T](G,Q)):.3f}',L0*h(L0,T)>=S[T](G,Q))
    G=6*L0/27; check(f'T{T} case1d eps>=1/5 ratio {float(L0*h(L0,T)/S[T](G,Q)):.3f}',L0*h(L0,T)>=S[T](G,Q))
    # case 2 : two negative vertices, q_v+q_w=1+L, 7/20+L<=q<=13/20
    L1=F(12,1000) if T==3 else F(5,1000)
    worst=F(99)
    def cells2(la,lb,nq):
        s=1+lb          # q_v<=u1, q_w<=s-u0
        out=F(0)
        lo=(1+la)/2
        for u0,u1 in Lcells(lo,Q,nq):
            qv,qw=u1,min(Q,s-u0); yield qv,qw
    for la,lb in Lcells(L1,F(3,10),600):
        up=max(S[T](qv/27,qv)+S[T](qw/27,qw) for qv,qw in cells2(la,lb,20)); worst=min(worst,la*h(lb,T)/up)
    check(f'T{T} case2a min ratio {float(worst):.3f}',worst>=1)
    # (b) L<=L1 : G_v<=2(1+e)L, G_v+G_w<=3(1+e/2)L, e=L/p<=L*20/7 ; everything / L is monotone, so take L=L1.
    e=L1*F(20,7); tot=3*(1+e/2)*L1; worst=F(99)
    for g0,g1 in Lcells(tot/2,min(tot,2*(1+e)*L1),40):
        up=max(S[T](g1,qv)+S[T](tot-g0,qw) for qv,qw in list(cells2(F(0),L1,40))+[(b,a) for a,b in cells2(F(0),L1,40)]); worst=min(worst,L1*h(L1,T)/up)
    check(f'T{T} case2b min ratio {float(worst):.3f}',worst>=1)
print('ALL OK' if ok else 'SOME FAILED'); raise SystemExit(0 if ok else 1)
