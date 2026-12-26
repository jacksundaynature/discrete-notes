"""Floating-point test of each lemma on random / adversarial reversible chains; and controls that must fail."""
import numpy as np
from constants_light import c
rng=np.random.default_rng(20261226)
def chain(n):
    k=rng.choice([1,3,6]); C=np.exp(rng.normal(0,k,(n,n))); C=np.triu(C)+np.triu(C,1).T
    if rng.random()<.5: C*=1-np.eye(n)*rng.choice([1,.99,.9999])
    if rng.random()<.4: # near the known negative family
        C=C*1e-4+0; h=0
        for j in range(1,n):
            if rng.random()<.7: C[h,j]=C[j,h]=np.exp(rng.normal(0,1))
    return C/C.sum()
def spec(C,v):
    n=len(C); B=[i for i in range(n) if i!=v]; pi=C.sum(1); s=np.sqrt(pi[B]); A=C[np.ix_(B,B)]/np.outer(s,s)
    lam,U=np.linalg.eigh(A); return pi,(U.T@s)**2/(1-pi[v]),lam
w=dict(F=9,M=9,light=9,bad=9,G=9,GG=9,total=9,flip=9); cnt=0; neg=0; TT=[(2,1),(4,1),(2,3),(6,1),(2,5),(4,3),(8,3),(2,13),(12,1)]
g=lambda y,k:max(0,k)
A3=.2095;A5=.025
for it in range(60000):
    n=int(rng.integers(3,7)); C=chain(n); pi=C.sum(1); data=[]
    for v in range(n):
        _,nu,lam=spec(C,v); data.append((nu,lam))
    tot={t:0. for t in TT}
    Gs=[]
    for v in range(n):
        nu,lam=data[v]; p=pi[v]; q=1-p; pos=lam>0
        P=lambda k:(nu[pos]*lam[pos]**k).sum(); N=lambda k:(nu[~pos]*(-lam[~pos])**k).sum()
        for k in (1,3,5,9): w['F']=min(w['F'],(nu*(1-lam)**2*lam**k).sum())
        w['flip']=min(w['flip'],(nu*(1-lam)**2*lam**2).sum()-(nu*(1-lam)**2*lam).sum())
        w['M']=min(w['M'],p-q*(nu*(1-lam)).sum()); Gs.append(q*N(2))
        for r,s in TT:
            T=r+s; m=lambda k:q*(nu*lam**k).sum(); D=m(T)-m(r)*m(s); tot[(r,s)]+=D; cnt+=1
            if p<=.35: w['light']=min(w['light'],(D-c(p)*p*q*P(T))/(p*q*P(T)+1e-300) if P(T)>1e-12 else 9)
            de=p-.125-32/243*q; at=A3 if T==3 else A5*2.**(5-T)
            w['bad']=min(w['bad'],D-q*(de*P(T)-at*N(2)-q*2.**(2-r)*N(2)*P(s))); neg+=D<-1e-13
    for v in range(n):
        for u in range(n):
            if u!=v:
                L=1-pi[v]-pi[u]; w['G']=min(w['G'],2*(1+L/pi[u])*L-Gs[v],(1-pi[v])/27-Gs[v]); w['GG']=min(w['GG'],3*(1+L/2/min(pi[u],pi[v]))*L-Gs[u]-Gs[v])
    w['total']=min(w['total'],min(tot.values()))
print('vertex/time cases',cnt,'with D_v<0:',neg)
for k,v in w.items(): print(k,'min slack %.3e'%v,'(control, must be negative)' if k=='flip' else '')
bad=[k for k,v in w.items() if (v<-1e-11) != (k=='flip')]; print('ALL OK' if not bad else bad); raise SystemExit(int(bool(bad)))
