# Checks for paper.md: exact polynomial positivity (sympy) and 50-digit sanity checks (mpmath).
import sympy as S
from mpmath import mp, mpf, log, sqrt
mp.dps=50
k,t,x,B=S.symbols('k t x B'); e=k-1; N=k**2-k+1
def pos(name,expr,k0,want=True):
    num,den=S.fraction(S.together(expr.subs(k,k0+t)))
    a=S.Poly(S.expand(num),t).all_coeffs(); b=S.Poly(S.expand(den),t).all_coeffs()
    if b[0]<0: a=[-c for c in a]; b=[-c for c in b]
    ok=all(c>=0 for c in a+b) and a[-1]>0 and b[-1]>0
    print(("OK  " if ok==want else "FAIL"),name,"k0=%d"%k0,"positive" if ok else "NOT certified","num",a,"den",S.factor(den))
pos("(P1) k^2(3-4/e)-2N",k**2*(3-4/e)-2*N,8)
pos("(P2) eN-2(k+1)^2",e*N-2*(k+1)**2,8)
fp=1/(k-2)-e/k**2-(k+1)**2/(e*N*(k-2)**2)-2/N
pos("(P3) f'(k-2)",fp,8)
g=6/(2*k-1)-1/e-2*e/k**2-(2*k-4+9/(k-2))/(e*N)
pos("(P4) -upper bound of f(k-2)",g,8)
pos("(P5) (k^2+k-1)/4-(2k+1)",(k**2+k-1)/S.Integer(4)-(2*k+1),8)
pos("control P4 at k0=5",g,5,False); pos("control P5 at k0=7",(k**2+k-1)/S.Integer(4)-(2*k+1),7,False)
D3=k**2*(k-2)**2*e*N; D4=k**2*(k-2)*e*(2*k-1)*N
for name,expr,den,num,cs in [("P1",k**2*(3-4/e)-2*N,e,k**3-3*k**2-4*k+2,[1,21,140,290]),("P2",e*N-2*(k+1)**2,S.Integer(1),k**3-4*k**2-2*k-3,[1,20,126,237]),
  ("P3",fp,D3,k**5-5*k**4+8*k**3-20*k**2+16*k-4,[1,35,488,3372,11472,15228]),("P4",g,D4,k**5-5*k**4-k**3-23*k**2+22*k-4,[1,35,479,3153,9702,10476])]:
    print("table",name,S.simplify(expr-num/den)==0,S.Poly(S.expand(num.subs(k,8+t)),t).all_coeffs()==cs)
print("table control (P4 constant -4 -> -5):",S.simplify(g-(k**5-5*k**4-k**3-23*k**2+22*k-5)/D4)==0)
print("q' factor:",S.expand((x-1)*((1-B)*x**2-B*x-B)-((1-B)*x**3-x**2+B)))
def P(k):
    k=mpf(k);e=k-1;N=k*k-k+1;l=log(k*k/e);g=(N/e-l)/N**2
    return e,N,l,g,1/e+2*g*e,log(e)-1-g*e*e,(log(e)+l/N)/2
def Gf(K):
    e,N,l,g,b,a,C=P(K); s=e*(g+1/(2*mpf(K)**2))
    w=lambda r: sqrt(mpf(K+1)/r) if r<K else mpf(K)/r
    h=lambda r:(-log(w(r))+a/2-C+s*K+g*(r*w(r)**2)**2)/r
    return lambda r,c:h(r)+h(c)+(b-2*g*(r*w(r)**2+c*w(c)**2))*w(r)*w(c)+g*(w(r)*w(c))**2-2*s
for K in [8,9,10,15,16,17,20,30]:
    G=Gf(K);m=max((G(r,c),r,c) for r in range(1,4*K+1) for c in range(r,4*K+1) if (r,c)!=(K,K))
    print("G",K,"max off (k,k)",mp.nstr(m[0],6),m[1:],"G(k,k)",mp.nstr(G(K,K),3))
for K in [2,3,4,5,6,8,15,50]:
    e,N,l,g,b,a,C=P(K);be=K*g;K=mpf(K)
    gk=log(K)-be*(K-1)+(1-be)*(1/K-1); q=log(K)-(1-be)*(1-1/K)-be/2*(K*K-1)
    ck=(K*K-1)**((K-1)/(4*K))*K**(1/(2*K))
    print("k",int(K),"g(k)",mp.nstr(gk,8),"q(1/k)",mp.nstr(q,8),"e^C",mp.nstr(mp.e**C,8),"Scheinerman c_k",mp.nstr(ck,8),"k(1-e^C/sqrt k)",mp.nstr(K*(1-mp.e**C/sqrt(K)),6))
print("k=3 closed form",mp.nstr((69*log(3)-10*log(2))/49-mpf(29)/21,8),"k=2",mp.nstr(mpf(11)/9*log(2)-mpf(5)/6,8))
