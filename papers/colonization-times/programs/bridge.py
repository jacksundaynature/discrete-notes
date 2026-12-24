# The bridge decomposition, rational arithmetic.
# (a) the binomial inequality of Lemma 3.1(2)   (b) M(G,r) <= M(G1+,r)+M(G2+,x)-1 for all connected graphs with n<=6,
# all bridges without a leaf and all starts r in G1   (c) the size of the class D   (d) control: -2 in place of -1
# Usage: python3 bridge.py
import sys; sys.argv=['x','2']
from exact_graphs import classes,run
from math import comb
from fractions import Fraction as F
bad=tot=eq=0
for M in range(1,31):
    for c in range(1,31):
        for a in range(0,M+1):
            for b in range(0,c+1):
                tot+=1; L=comb(a+b,b)*M**a*(c+1)**b; R=(M+c)**(a+b); bad+=L>R; eq+=(L==R and a+b>0)
print('binomial cases',tot,'viol',bad,'equalities',eq)
bc=sum(comb(a+b,b)*M**a*(c+1)**b>(M+c)**(a+b) for M in range(1,8) for c in range(1,8) for a in range(M+1) for b in range(c+3))
print('control (b up to c+2): viol',bc)
def comp(b,n,s,cut=None):
    S=1<<s;o=0
    while S!=o:
        o=S
        for i in range(n):
            if S>>i&1:
                nb=b[i]
                if cut and i in cut: nb&=~(1<<(cut[0]+cut[1]-i))
                S|=nb
    return S
def induced(b,n,mask):
    vs=[i for i in range(n) if mask>>i&1]; ix={v:i for i,v in enumerate(vs)}
    return [sum(1<<ix[j] for j in vs if b[i]>>j&1) for i in vs],ix
def diam(b,n):
    m=0
    for s in range(n):
        S=1<<s;k=0
        while S!=(1<<n)-1:
            T=S
            for i in range(n):
                if S>>i&1:T|=b[i]
            S=T;k+=1
        m=max(m,k)
    return m
for n in range(4,8):
    t=v=v2=tight=0; cl=classes(n); inD=d2=0
    for b in cl:
        br=[(i,j) for i in range(n) for j in range(i) if b[i]>>j&1 and not comp(b,n,i,(i,j))>>j&1]
        if n<=6 and br:
            X=run(b,n,False)[1]
            for i,j in br:
                for x,w in ((i,j),(j,i)):
                    S1=comp(b,n,x,(x,w)); S2=((1<<n)-1)&~S1
                    if bin(S1).count('1')<2 or bin(S2).count('1')<2: continue
                    g1,i1=induced(b,n,S1|1<<w); g2,i2=induced(b,n,S2|1<<x)
                    X1=run(g1,len(g1),False)[1]; m2=run(g2,len(g2),False)[1][1<<i2[x]]
                    for r in range(n):
                        if S1>>r&1:
                            t+=1; q=X1[1<<i1[r]]+m2-1; v+=X[1<<r]>q; tight+=X[1<<r]==q; v2+=X[1<<r]>q-1
        # pieces
        c=list(b)
        for i,j in br: c[i]&=~(1<<j); c[j]&=~(1<<i)
        ok=True;seen=0
        for s in range(n):
            if seen>>s&1: continue
            C=comp(c,n,s);seen|=C;P=C
            for i,j in br:
                if C>>i&1:P|=1<<j
                if C>>j&1:P|=1<<i
            p,_=induced(b,n,P); ok&=diam(p,len(p))<=2
        inD+=ok;d2+=diam(b,n)<=2
    print('n',n,'classes',len(cl),'diam<=2:',d2,'class D:',inD,'| bridge ineq cases',t,'viol',v,'tight',tight,'control(-2) viol',v2,flush=True)
