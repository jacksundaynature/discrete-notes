"""A word, uniform in k, for the residue c = hq + ka + s (k=2m, 0<s<a, h=(k+1)a).
E=0^a1^a, T=2^a, B=E^mT, X=0^{a-s}2^s1^{a-s}3^s, Y=0^{a-s}3^s1^{a-s}2^s,
D_i=E^{m-i}2^sE^i2^{a-s},  G0=B^{q+1}3^sX^{m-1},
S_t=E^t T' B^{q+1-t} D_1...D_t 2^s Y^{m-1-t}  (T'=2^{a-s}3^s for t=1, T'=T for t>=2),
C=B^{q+2-m}D_1...D_{m-1}2^s.   claim: g = G0 S_1 ... S_{m-2} (head E^{m-1}T' of S_{m-1}) C^oo"""
import sys
from prover import exact
def parts(m,a,s,q,bump=None):
    E='0'*a+'1'*a;T='2'*a;B=E*m+T
    X='0'*(a-s)+'2'*s+'1'*(a-s)+'3'*s; Y='0'*(a-s)+'3'*s+'1'*(a-s)+'2'*s
    D=lambda i:E*(m-i)+'2'*s+E*i+'2'*(a-s)
    DD=lambda t:''.join(D(i) for i in range(1,t+1))
    T1=lambda t:'2'*(a-s)+'3'*s if t==1 else T
    G0=B*(q+1)+'3'*s+X*(m-1)
    U=G0+''.join(E*t+T1(t)+B*(q+1-t)+DD(t)+'2'*s+Y*(m-1-t) for t in range(1,m-1))+E*(m-1)+T1(m-1)
    C=B*(q+2-m)+DD(m-1)+'2'*s
    return U,C
def ok(m,a,s,q):
    U,C=parts(m,a,s,q); c=(2*m+1)*a*q+2*m*a+s; b=2*m*a
    if len(C)!=c+a: return 'len'
    g=U+C*2; L=len(U)
    for n in range(L+2*len(C)):
        o={g[n-d] for d in (a,b,c) if d<=n}; v=0
        while str(v) in o: v+=1
        if g[n]!=str(v): return ('mex',n,L)
    return True
if __name__=='__main__':
    n=bad=lb=0
    for m in range(2,9):
        for a in range(2,7):
            for s in range(1,a):
                for q in range(max(0,m-2),m+3):
                    r=ok(m,a,s,q); n+=1
                    if r is not True: bad+=1; print('NG',m,a,s,q,r) if bad<6 else None
                    c=(2*m+1)*a*q+2*m*a+s; k=2*m
                    L=c+6*a if m==2 else (m-1)*c+(k*k//2-k-2)*a
                    if exact(a,k*a,c)!=(L,c+a): lb+=1; print('formula fails',m,a,s,q,exact(a,k*a,c),(L,c+a)) if lb<6 else None
    print('words',n,'failures',bad,' (l,p) differ',lb)
