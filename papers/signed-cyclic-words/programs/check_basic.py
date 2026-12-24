"""Lemma 2.1, Theorem 3.1, Propositions 4.1 and 4.2. all start words of length l (labelled places), both final signs, excess J+ and J- up to the bounds.
(L) token picture = rule, after each step (signs and excess); (T) T<=l-2+min(J+,J-), and the maximum for each (J+,J-) that occurs; (P-), (P+) the two families of conversions in the proof of (T), for T>=l-1, for each last conversion, each token x and each later conversion of x: they exist, are different, and are at least T-l+2; (1) one sign of piles: product of Narayana numbers; (2) one minus in the end: N(l-1,D+1)*C(j+l-2,l-2).
controls: the bound l-3+min; the two families with one index more. usage: check_basic.py l M"""
import itertools,sys
from collections import Counter,defaultdict
from math import comb
from words import run,comps
C=Counter(); l,M=int(sys.argv[1]),int(sys.argv[2]); F=defaultdict(Counter); TM=Counter()
def nar(g): return [1] if g==0 else [comb(g,k)*comb(g,k+1)//g for k in range(g)]
def mul(p,q):
    r=[0]*(len(p)+len(q)-1)
    for i,x in enumerate(p):
        for j,y in enumerate(q): r[i+j]+=x*y
    return r
sgn_=lambda x:(x>0)-(x<0)
def families(sg,w,T,log):
    "sg: signs of the start word = signs of the places while they have excess"
    for (d,m0,n) in log:
        if d!=T: continue
        a=sg[n]
        for x in range(l):
            if w[x]!=-a: continue
            s=T-(T-(x-n))%l                                  # the time in [T-l+1,T] with x at n
            for (d2,m2,k) in log:
                if m2!=x or d2<=s or sg[k]!=-a: continue
                dl=d2-s
                def fam(site,sign,first,num):                # conversions to sign, of the tokens at site at the times 0..num-1
                    out=set()
                    for t in range(num):
                        c=[(p,m,h) for (p,m,h) in log if m==(site+t)%l and t<p<=t+first and sg[h]==sign]
                        if not c: return None
                        out.add(c[0])
                    return len(out)==num
                yield (0<=s<T and 1<=dl<=l-1, fam(n,-a,dl,s+1) and s+1>=T-l+2, fam(k,a,l-dl,T-l+dl+1) and T-l+dl+1>=T-l+2, fam(n,-a,dl,s+2), fam(k,a,l-dl,T-l+dl+2))
def tok(sg,e):
    e=list(e); q=list(sg); d=0; last=0; log=[]
    u=[a*(1+2*b) for a,b in zip(sg,e)]; ok=True
    while any(e):
        d+=1; u=[u[n]+sgn_(u[(n+1)%l])-sgn_(u[n]) for n in range(l)]
        for m in range(l):
            n=(m-d)%l
            if e[n] and q[m]!=sg[n]: q[m]=sg[n]; e[n]-=1; last=d; log.append((d,m,n))
        ok&=all(sgn_(u[n])==q[(n+d)%l] and abs(u[n])==1+2*e[n] for n in range(l))
    return tuple(q),last,log,ok
for s in itertools.product((-1,1),repeat=l):
    P=[n for n in range(l) if s[n]>0]; Q=[n for n in range(l) if s[n]<0]
    if not P or not Q: continue
    for jp in range(M+1):
        for jm in range(M+1):
            if abs(sum(s)+2*(jp-jm))>=l: continue
            for x in comps(jp,len(P)):
                for y in comps(jm,len(Q)):
                    e=[0]*l
                    for n,z in zip(P,x): e[n]=z
                    for n,z in zip(Q,y): e[n]=z
                    w,T,log,ok=tok(s,e); C['(L) after each step',ok]+=1; F[w][jp,jm]+=1; TM[jp,jm]=max(TM[jp,jm],T)
                    w2,t2=run([a*(1+2*b) for a,b in zip(s,e)]); C['(L) final word and time',(w2,t2)==(w,T)]+=1
                    C['(T)',T<=max(0,l-2+min(jp,jm))]+=1; C['control: l-3+min',T<=l-3+min(jp,jm)]+=1
                    if T>=l-1:
                        fs=list(families(s,w,T,log)); C['(P) a choice of x and k exists',len(fs)>0]+=1
                        for f in fs:
                            for nm,v in zip(('(P) times','(P-)','(P+)','control: (P-) with one index more','control: (P+) with one index more'),f): C[nm,bool(v)]+=1
C['(T) sharp for each (J+,J-)>(0,0) that occurs',all(v==l-2+min(k) for k,v in TM.items() if k!=(0,0))]+=1
for w,c in F.items():
    for sgn in (1,-1):
        m=[n for n in range(l) if w[n]==-sgn]; p=[1]
        for i,n in enumerate(m): p=mul(p,nar((m[(i+1)%len(m)]-n-1)%l))
        for J in range(M+1): C['(1)',c[(J,0) if sgn>0 else (0,J)]==(p[J] if J<len(p) else 0)]+=1
        if len(m)==1:
            for D in range(0,l-1):
                for j in range(0,M+1-D): k=(j+D,j) if sgn>0 else (j,j+D); C['(2)',c[k]==comb(l-1,D)*comb(l-1,D+1)//(l-1)*comb(j+l-2,l-2)]+=1
print('l',l,'J+,J- <=',M)
for k in sorted(C,key=str): print(' ',k,C[k])
