"""Section 9: the numbers c_m(d), and the formula of Theorem 9.5 as truncated series."""
from collections import Counter,defaultdict
from fractions import Fraction
from functools import lru_cache
from math import comb
def ends(s): l=len(s); return [n for n in range(l) if s[n]!=s[(n+1)%l]]
def padd(f,g,c=1,sh=0):
    r=list(f)+[0]*max(0,len(g)+sh-len(f))
    for i,x in enumerate(g): r[i+sh]+=c*x
    return r
def divide(f,n):
    "f/(1-t)^n, or None if this is not a polynomial"
    for _ in range(n):
        q=[]; a=0
        for x in f: a+=x; q.append(a)
        if a: return None
        f=q[:-1] or [0]
    f=list(f)
    while len(f)>1 and f[-1]==0: f.pop()
    return tuple(f)
@lru_cache(None)
def cm(m,d,bad=0):
    "Theorem 9.3. bad=1: a wrong exponent, i(d-2M+i)"
    if d<2*m: return (0,)
    tot=[0]
    for M in range(m+1):
        L=m-M; j=d-2*M; s=[comb(d,M)]
        for i in range(M):
            f=comb(d,M-1-i); a=i*(j+i+1-bad); s=padd(padd(s,[f],-1,a),[f],1,a+j+2*i+2)
        k=Fraction(j,j-L)*comb(j-L,L) if L else 1
        assert k==int(k); tot=padd(tot,s,(-1)**L*int(k),L)
    return divide(tot,2*m)
def smul(f,g,B):
    r=Counter()
    for (a,b),x in f.items():
        for (c,d),y in g.items():
            if a+c<=B and b+d<=B: r[a+c,b+d]+=x*y
    return r
def formula(w,B,bad=0):
    "dictionary m -> coefficients of p^i q^j in Gamma_m, i,j<=B"
    l=len(w); b=ends(w); K=len(b); kap=[(n-b[i-1])%l or l for i,n in enumerate(b)]; pos=[w[n]>0 for n in b]; mx=(l-K)//2; out=defaultdict(Counter); gam=[]
    for i in range(K):
        g=Counter()
        for j in range(B+1): g[j,j]+=1; g[(j+1,j) if pos[i] else (j,j+1)]+=1
        g=Counter({k:v for k,v in g.items() if max(k)<=B}); pw=[Counter({(0,0):1})]
        for _ in range(kap[i]): pw.append(smul(pw[-1],g,B))
        gam.append(pw)
    for r in range(B+1):
        st={(r,0):Counter({(0,0):1})}
        for i in range(K):
            n2=defaultdict(Counter)
            for (e,m0),f in st.items():
                for jj in range(kap[i]):
                    d=e+jj; f1=None
                    for m in range(0,min(d//2,mx-m0)+1):
                        if d-m>B: continue
                        c=cm(m,d,bad)
                        if c is None: return None
                        if not any(c): continue
                        if f1 is None: f1=smul(f,gam[i][kap[i]-1-jj],B)
                        w0=Counter({((d-m+x,x) if pos[i] else (x,d-m+x)):y*comb(kap[i]-1,jj) for x,y in enumerate(c) if y})
                        for k,v in smul(f1,w0,B).items(): n2[d-2*m,m0+m][k]+=v
            st=n2
        for (e,m0),f in st.items():
            if e==r: out[m0].update(f)
    return out
