"""Theorems 5.1 and 6.1. (R1) the number of sign runs never grows. (R2) if it is the same at the end as at the start: the boundary to the right of each run of the start moves, in the token frame, by the total excess of this run. (R3) the number of runs is kept iff the shifted boundaries are in strictly increasing cyclic order.
(R4) number of start words that keep the runs = coefficient of p^J+ q^J- in (1+p)^(P-rho)(1+q)^(M-rho)/((1-pq)^(l-2rho)(1-(pq)^rho)).
controls: (R2) with the excess of the run on the right; (R4) for all start words; (R4) with (1-pq) in place of (1-(pq)^rho). usage: check_runs.py l M"""
import itertools,sys
from collections import Counter,defaultdict
from math import comb
from words import run,comps
l,B=int(sys.argv[1]),int(sys.argv[2]); C=Counter(); F=defaultdict(Counter); A=defaultdict(Counter)
def bd(s): return [n for n in range(l) if s[n]!=s[(n+1)%l]]     # boundary n = between n and n+1
def ser(P,Mi,rho,per):
    k=l-2*rho; out={}
    base=[0]*(B+1)
    for i in range(B+1):
        for m in range(0,i//per+1): base[i]+=(comb(i-per*m+k-1,k-1) if k else int(i==per*m))
    for x in range(B+1):
        for y in range(B+1): out[x,y]=sum(comb(P-rho,x-i)*comb(Mi-rho,y-i)*base[i] for i in range(min(x,y)+1))
    return out
for s in itertools.product((-1,1),repeat=l):
    P=[n for n in range(l) if s[n]>0]; Q=[n for n in range(l) if s[n]<0]
    if not P or not Q: continue
    b=bd(s)
    for jp in range(B+1):
        for jm in range(B+1):
            if abs(sum(s)+2*(jp-jm))>=l: continue
            for x in comps(jp,len(P)):
                for y in comps(jm,len(Q)):
                    e=[0]*l
                    for n,z in zip(P,x): e[n]=z
                    for n,z in zip(Q,y): e[n]=z
                    w,_=run([a*(1+2*c) for a,c in zip(s,e)]); A[w][jp,jm]+=1; bw=bd(w); C['(R1)',len(bw)<=len(b)]+=1
                    E=[]
                    for i,n in enumerate(b):
                        L=(n-b[i-1])%l or l; E.append(sum(e[(n-k)%l] for k in range(L)))
                    pos=[n+z for n,z in zip(b,E)]; inc=all(pos[i]<pos[i+1] for i in range(len(b)-1)) and pos[-1]<pos[0]+l
                    keep=len(bw)==len(b); C['(R3)',inc==keep]+=1
                    if keep:
                        F[w][jp,jm]+=1; C['(R2)',{((n+z)%l,s[n]) for n,z in zip(b,E)}=={(n,w[n]) for n in bw}]+=1
                        C['control (R2)',{((n+z)%l,s[n]) for n,z in zip(b,E[1:]+E[:1])}=={(n,w[n]) for n in bw}]+=1
for w in A:
    P=w.count(1); rho=len(bd(w))//2
    g=ser(P,l-P,rho,rho); h=ser(P,l-P,rho,1)
    C['(R4)',all(F[w][k]==g[k] for k in g)]+=1
    C['control (R4): all start words',all(A[w][k]==g[k] for k in g)]+=1; C['control (R4): 1-pq',all(F[w][k]==h[k] for k in h)]+=1
print('l',l,'J <=',B)
for k in sorted(C): print(' ',k,C[k])
