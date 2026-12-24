"""Section 10. Lemmas 10.4 and 10.5 and Theorem 10.3, with c_m(d) from the definition by D_1, D_2. needs sympy."""
from collections import Counter
from functools import lru_cache
from sympy import symbols,expand,Poly,cancel
R=Counter(); t,x,th,tb,u=symbols('t x theta thetabar u')
@lru_cache(None)
def c(m,d):
    g=Counter({(d,0,0):1})
    for _ in range(m):
        f=Counter()
        for (i,j,a),v in g.items():
            for s in range(i): f[i-1-s,j+s,a]+=v
        g=Counter()
        for (i,j,a),v in f.items():
            for s in range(j): g[i+s,j-1-s,a+s]+=v
    return sum(v*t**a for (i,j,a),v in g.items())
def poly(lam,n):
    a,b=x**0,x
    if n==0: return a
    for k in range(1,n): a,b=b,expand(x*b-lam(k)*a)
    return b
H=lambda n:poly(lambda k:1-t**k,n); h=lambda n:poly(lambda k:t*(1-t**k),n)
def B(Y): return expand(sum(v*sum((1-t)**(2*m)*c(m,d)*x**(d-2*m) for m in range(d//2+1)) for (d,),v in Poly(Y,x).terms()))
for n in range(11):
    b=B(H(n)); R['Lemma 10.4',expand(b-h(n))==0]+=1
    if n>1: R['control Lemma 10.4',expand(b-H(n))==0]+=1
def P(n,w,T): return sum(v.subs(t,T)*(u*w)**((n-d)//2)*(1-T)**(d-n)*x**d for (d,),v in Poly(H(n),x).terms())
T=th*tb
for n in range(10):
    a=P(n,th,T); M=sum(v*sum(u**m*th**(d-m)*expand(c(m,d)).subs(t,T)*x**(d-2*m) if m or d else 1 for m in range(d//2+1)) for (d,),v in Poly(a,x).terms()); r=P(n,tb,T)
    R['Lemma 10.5',cancel(M-th**n*r)==0]+=1; R['control Lemma 10.5',cancel(M-th**(n+1)*r)==0]+=1
def dyck(m,e):
    st={0:1}
    for _ in range(2*m):
        n={}
        for k,v in st.items():
            n[k+1]=n.get(k+1,0)+v
            if k: n[k-1]=n.get(k-1,0)+v*sum(t**i for i in range(k))**e
        st=n
    return expand(st[0])
for m in range(8):
    R['Theorem 10.3',expand(dyck(m,2)-c(m,2*m))==0]+=1
    if m>1: R['control Theorem 10.3',expand(dyck(m,1)-c(m,2*m))==0]+=1
for k in sorted(R): print(k,R[k])
