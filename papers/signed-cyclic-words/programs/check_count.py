"""Section 9. (K1) c_m(d) is a polynomial in t with coefficients >=0; (K2) Lemma 9.1, once, with l=4; (K3) Theorem 9.5 = enumeration for each final word, each m, each J+,J-<=B. control: a wrong exponent in Theorem 9.3. usage: check_count.py l B"""
import itertools,sys
from collections import Counter,defaultdict
from words import run,comps
from blocks import cm,ends,formula
l,B=int(sys.argv[1]),int(sys.argv[2]); C=Counter()
for m in range(6):
    for d in range(0,2*m+12): c=cm(m,d); C['(K1)',c is not None and min(c)>=0]+=1
F=defaultdict(lambda:defaultdict(Counter))
for s in itertools.product((-1,1),repeat=l):
    P=[n for n in range(l) if s[n]>0]; Q=[n for n in range(l) if s[n]<0]
    if not P or not Q: continue
    K=len(ends(s))
    for jp in range(B+1):
        for jm in range(B+1):
            if abs(sum(s)+2*(jp-jm))>=l: continue
            for xx in comps(jp,len(P)):
                for yy in comps(jm,len(Q)):
                    e=dict(zip(P,xx)); e.update(zip(Q,yy)); w,_=run([s[n]*(1+2*e[n]) for n in range(l)]); F[w][(K-len(ends(w)))//2][jp,jm]+=1
rg=[(a,b) for a in range(B+1) for b in range(B+1)]
for w in F:
    f=formula(w,B); g=formula(w,B,1)
    for m in range(0,l//2):
        if m in F[w] or m in f: C['(K3) m=%d'%m,all(f[m][k]==F[w][m][k] for k in rg)]+=1
        if m in F[w] and m>1: C['control m=%d'%m,g is not None and all(g[m][k]==F[w][m][k] for k in rg)]+=1
if l==4:
    def red(x):
        if len(x)==1: return True
        I=[i for i in range(len(x)-2) if x[i]>=x[i+1]<x[i+2]]; R={red(x[:i]+(x[i]-x[i+1]+x[i+2],)+x[i+3:]) for i in I}
        assert len(R)<2; return bool(R) and R.pop()
    for n,H in ((3,6),(5,5),(7,3)):
        for x in itertools.product(range(H),repeat=n):
            m=n//2; o=[x[2*j]-x[2*j+1] for j in range(m)]; v=[x[2*j+2]-x[2*j+1] for j in range(m)]
            C['(K2) length %d'%n,red(x)==(all(sum(o[:j+1])>=0 for j in range(m)) and all(sum(v[j:])>0 for j in range(m)))]+=1
print('l',l,'J <=',B)
for k in sorted(C): print(' ',k,C[k])
