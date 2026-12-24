"""Sections 4 and 5. Identities (4); the functional equation (3) in both expansions at one point (p,q,u,z), four highest orders;
Lemma 5.2 for V, n<=4; U_p V = 1, n<=3, with symbols. Controls. needs sympy"""
from check_recursion import *
S=symbols('sigma'); g,gq=(1+p)/(1-t),(1+q)/(1-t); w=g-(p*S+u/S)/(1-t); om=lambda x:gq-(x+q*u/x)/(1-t); sb=u/(p*S); O=om(S); R=w/O
a,b=R/(p-R),R/(1-R*q)
print('identities (4) and symmetries',cancel(w**2+(a-b)*w+(u-1)*a*b)==0,cancel(O*(p-R)-(u/S-1))==0,cancel(O*(1-R*q)-(1-S))==0,cancel(om(q*u/S)-O)==0,cancel(w.subs(S,sb)-w)==0)
V=lambda h:cancel((S*h.subs(z,O)-sb*h.subs(z,om(sb)))/(S-sb))
for n in range(5): v=V(sympify(Pq[n])); print('V P_n^- = p^-n P_n^+',n,cancel(v-p**-n*sympify(Pp[n]).subs(z,w))==0,'control',cancel(v-p**-(n+1)*sympify(Pp[n]).subs(z,w))==0)
def topoly(f):
    out=0; f=cancel(f)
    while f!=0:
        N,D=fraction(f); d=degree(N,S)-degree(D,S)
        if d<0: return out,f
        c=cancel(LC(N,S)/LC(D,S)/(-p/(1-t))**d); out+=c*z**d; f=cancel(f-c*w**d)
    return expand(out),f
for n in range(4): h,rest=topoly(V(z**n)); print('U_p V z^%d'%n,rest==0,cancel(TU(h)-z**n)==0)
num={p:Rational(2,7),q:Rational(3,5),u:Rational(16,9)}; z0=Rational(5,3); x=symbols('x'); N=5
for side in (0,1):
    s=x if side else 1/x; f=lambda y:cancel(y.subs(num).subs(S,s)); w_,o_=f(w),f(O)
    A=sum(UW(n)[0].subs(r,p).subs(num).subs(z,z0)*w_**(-n-1) for n in range(N)); B=sum(UW(n)[1].subs(r,1/q).subs(num).subs(z,z0)*(o_/num[q])**(-n-1) for n in range(N))
    for bad in (0,1):
        # p sigma R = (sigma-1)/(omega-z) + W_{1/q}[..]/q ; divided by the size of sigma
        d=(num[p]*s*A-(s-1+bad)/(o_-z0)-B/num[q])*(1 if side else x); print('(3)','y=0' if side else 'y=oo','control' if bad else '',Poly(series(together(d),x,0,N-1).removeO(),x).all_coeffs())
