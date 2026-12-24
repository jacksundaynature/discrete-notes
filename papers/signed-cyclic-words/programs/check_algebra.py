"""identities in the proof of Theorem 7.3 and Corollaries 7.4 and 7.5. needs sympy."""
from sympy import *
w,wb,z,p,q,x=symbols('w wb z p q x')
T=w*wb; zs=(1+wb)/(1-T); vs=(1+w)/(1-T); v=1+w*z; X=1+wb*v; U=1+w*X
print('deviations: v',simplify(v-vs-w*(z-zs))==0,' U',simplify(U-vs-w*T*(z-zs))==0,' U-v=w(X-z)',expand(U-v-w*(X-z))==0)
def B(e,kap):
    "the operator on z^e from the data (a, c, E_A, E_B, E_C)"
    r=0; n=kap-1+e
    for c in range(1,n+1):
        for EA in range(0,n-c+1):
            for a in range(0,EA):
                for EB in range(0,EA-a):
                    for EC in range(0,c+EB): r+=binomial(n-c,EA)*w**EA*binomial(EA-a-1,EB)*wb**EB*binomial(c-1+EB,EC)*w**EC*z**(EC+a)
    return expand(r)
def dd(n,u,v): return sum((r+1)*v**r*u**(n-2-r) for r in range(n-1))      # y^n [u,v,v]
prs=[(e,k) for e in range(6) for k in range(1,5) if e+k<=6]
print('operator B = w y^n[U,v,v]',sum(expand(B(e,k)-w*dd(k-1+e,U,v))==0 for e,k in prs),'of',len(prs),'  control, y^n[U,U,v]:',sum(expand(B(e,k)-w*dd(k-1+e,v,U))==0 for e,k in prs),'of',len(prs))
def full(P,M):
    t=p*q; l=P+M; c=lambda n:binomial(n,2)
    A=(1+p)**(P-1)*(1+q)**(M-1)/((1-t)**(l-2)*(1-t))
    N=c(P-1)*p*(1+t)*(1+p)**(P-3)*(1+q)**(M-1)+2*(P-1)*(M-1)*t*(1+p)**(P-2)*(1+q)**(M-2)+c(M-1)*q*(1+t)*(1+p)**(P-1)*(1+q)**(M-3)
    return factor(together(A+N/((1-t)**(l-2)*(1-t**2))))
for P,M in ((2,2),(3,1),(4,1),(3,2)): print('rho=1, P,M =',P,M,':',full(P,M))
g=expand(simplify(full(2,2)*(1-p*q)**2*(1-(p*q)**2)).subs(q,x/p)); g0=g.coeff(p,0); print('(2,2), part J+=J-: numerator over (1-x)^2(1-x^2):',g0)
h=(1+4*x+x**2)/((1-x)**2*(1-x**2)); print('equal to Corollary 7.5:',simplify(g0/((1-x)**2*(1-x**2))-h)==0,[series(h,x,0,13).removeO().coeff(x,j) for j in range(7)])
nar=lambda n,j:binomial(n,j)*binomial(n,j+1)/n
print('Proposition 4.2, l=4,5:',[simplify(full(l-1,1)-sum(nar(l-1,j)*p**j for j in range(l-1))/(1-p*q)**(l-1))==0 for l in (4,5)])
