"""Section 10. (T1) Theorem 10.1 against a direct enumeration, for each final word, each m, J+,J-<=B. (T2) Corollary 10.2.
controls: B e_n=(1-t^(n+1))e_{n-1}; T_k e_n=th_k^(n+1)e_n; the denominator without its last factor. usage: check_trace.py l B enum|den"""
import itertools,sys
from collections import Counter,defaultdict
l,B=int(sys.argv[1]),int(sys.argv[2]); R=Counter()
sg=lambda x:(x>0)-(x<0)
def final(u):
    t=0
    while max(map(abs,u))>1: u=[u[n]+sg(u[(n+1)%l])-sg(u[n]) for n in range(l)]; t+=1
    return tuple(u[(n-t)%l] for n in range(l))
def ends(s): return [n for n in range(l) if s[n]!=s[(n+1)%l]]
def tr(w,bad=0):
    "dict m -> Counter (J+,J-). coefficients of the trace, then division by (1-t)^(l-2rho)"
    b=ends(w); kap=[(n-b[i-1])%l or l for i,n in enumerate(b)]; th=[(1,0) if w[n]>0 else (0,1) for n in b]; out=defaultdict(Counter)
    for n0 in range(B+1):
        st={(n0,0):Counter({(0,0):1})}
        for (P,Q),k in zip(th,kap):
            for _ in range(k-1):
                n2=defaultdict(Counter)
                for (n,m),f in st.items():
                    for (a,c),x in f.items():
                        n2[n,m][a,c]+=x; n2[n+1,m][a,c]+=x
                        if a+P<=B and c+Q<=B: n2[n,m][a+P,c+Q]+=x
                        if n:
                            if a+P<=B and c+Q<=B: n2[n-1,m+1][a+P,c+Q]+=x
                            h=n+(bad==1)
                            if a+P+h<=B and c+Q+h<=B: n2[n-1,m+1][a+P+h,c+Q+h]-=x
                st=n2
            n2=defaultdict(Counter)
            for (n,m),f in st.items():
                h=n+(bad==2)
                for (a,c),x in f.items():
                    if a+P*h<=B and c+Q*h<=B: n2[n,m][a+P*h,c+Q*h]+=x
            st=n2
        for (n,m),f in st.items():
            if n==n0: out[m].update(f)
    for m in out:
        for _ in range(l-len(b)):
            f=out[m]
            for a in range(B+1):
                for c in range(B+1):
                    if a and c: f[a,c]+=f[a-1,c-1]
    return out
rg=[(a,c) for a in range(B+1) for c in range(B+1)]; words=[w for w in itertools.product((-1,1),repeat=l) if len(set(w))==2]
def parts(n,k):
    if k==1: yield (n,); return
    for a in range(n+1):
        for r in parts(n-a,k-1): yield (a,)+r
if sys.argv[3]=='enum':
    F=defaultdict(lambda:defaultdict(Counter))
    for s in words:
        P=[n for n in range(l) if s[n]>0]; Q=[n for n in range(l) if s[n]<0]
        for jp,jm in rg:
            if abs(sum(s)+2*(jp-jm))>=l: continue
            for x in parts(jp,len(P)):
                for y in parts(jm,len(Q)):
                    e=dict(zip(P,x)); e.update(zip(Q,y)); w=final([s[n]*(1+2*e[n]) for n in range(l)]); F[w][(len(ends(s))-len(ends(w)))//2][jp,jm]+=1
    for w in words:
        T=tr(w); T1=tr(w,1); T2=tr(w,2)
        for m in set(F[w])|set(T):
            R['(T1) m=%d'%m,all(T[m][k]==F[w][m][k] for k in rg)]+=1
            if m: R['control B, m=%d'%m,all(T1[m][k]==F[w][m][k] for k in rg)]+=1
        R['control T, all m',all(sum(T2[m][k] for m in T2)==sum(F[w][m][k] for m in F[w]) for k in rg)]+=1
else:
    def mul(f,n): return Counter({(a,c):f[a,c]-(f[a-n,c-n] if min(a,c)>=n else 0) for a,c in rg})
    for w in words:
        if w!=min(w[i:]+w[:i] for i in range(l)): continue      # one of each rotation class
        rho=len(ends(w))//2; T=tr(w)
        for m in T:
            f=T[m]
            for n in [1]*(l-2*rho)+[rho+i for i in range(m)]: f=mul(f,n)
            g=mul(f,rho+m); dg=lambda f:max([max(k) for k,v in f.items() if v] or [0])
            R['(T2) m=%d: no term of degree >= B-3'%m,dg(g)<B-3]+=1; R['control (T2) m=%d: without the last factor'%m,dg(f)<B-3]+=1
print('l',l,'J <=',B,sys.argv[3])
for k in sorted(R): print(' ',k,R[k])
