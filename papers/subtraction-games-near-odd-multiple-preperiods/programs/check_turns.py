# Section 8: Theorem 3 against T from the packets, Lemma 6, the extreme letters, Corollary 4, the observation in Section 11
from core import *
from fractions import Fraction as F
from collections import Counter,defaultdict
C=Counter();G=defaultdict(bool)
def ck(k,v): C[k,bool(v)]+=1
def letters(N,D,I,y):
    """the time of every letter after t1: (H) letters O that are not 0, forwards; (A),(B) letters J, backwards"""
    t,P,Q,j,o,z,E=normal(N,I,y,D);lam=j+P;R={};H=row(N,D,I,y)=='H'
    if Q==0: return t,R
    for v0 in range(1,E+1):
        if (v0<=z)==H or (H and P>=Q and (v0+z-1)%E+1<=z): continue
        m,n=(0,1) if H else (1,0);v=v0
        while 1:
            v=(v+(z if H else -z)-1)%E+1
            if v<=z: m+=1
            else: n+=1
            S=m*lam-n*Q
            if H and v<=z and S>=0: R[v0]=(n-1)*o+m*j-S;break
            if not H and v>z and S<=0: R[v0]=(n-1)*o+m*j;break
        ck('m<=Q and n<=lambda',m<=Q and n<=lam)
    return t,R
for N in range(2,14):
    for D in range(2,46):
        for I in range(N):
            for y in range(1,D):
                r=row(N,D,I,y);T=len(packets(N,D,I,y))-1;f=T_formula(N,D,I,y);t,R=letters(N,D,I,y);ty,_,P,Q,j,o,z,E=rounds(N,I,y,D)
                ck((r,'Theorem 3'),T==f);ck(('control: Theorem 3 plus 1',),T==f+1)
                ck(('control: counts rounded up','T=t1' if T==t else 'T>t1'),T==T_formula(N,D,I,y,1))
                ck((r,'T = t1 + maximum over the letters'),T==t+max(R.values(),default=0))
                if R: ck((r,'the maximum is at the letter y\'+1 (H), 1 (A),(B)'),max(R.values())==R.get(normal(N,I,y,D)[5]+1 if r=='H' else 1))
                if r!='H': ck((r,'type '+ty),True)
                ck((r,'(22)'),T<=(2*N-1-Q-o if ty=='J' else 2*N-1-P-j) or T==t);ck((r,'T<=2N-3'),T<=2*N-3);C[r,'T=2N-3']+=T==2*N-3;G[r,N]|=T==2*N-3
for r in 'ABH': C[r,'T=2N-3 occurs for each N',all(G[r,N] for N in range(2,14))]+=1
for E in range(2,26):
    for z in range(1,E):
        for v in range(1,E+1):
            n=0;w=v
            for L in range(1,2*E+1):
                n+=w<=z;w=(w+z-1)%E+1;ck('Lemma 6',n==(v-1-z+L*z)//E-(v-1-z)//E>=L*z//E and (v!=z+1 or n==L*z//E))
V=defaultdict(set)
for N in range(2,8):
    Fa=sorted({F(p,q) for q in range(1,N+1) for p in range(q+1)})
    for D in range(1,61):
        for I in range(N):
            for y in range(D+1):
                H=packets(N,D,I,y);r=row(N,D,I,y);T=len(H)-1;u=F(y,D);k=max(i for i in range(len(Fa)) if Fa[i]<=u)
                V['point' if Fa[k]==u else 'open interval',N,I,k].add((r,T,hits(N,D,I,y,H)[1] if T and r!='H' else 0))
for k,q in V.items(): C['Farey sequence: '+k[0],'one value of (row,T,m)',len(q)==1]+=1
show(C)
