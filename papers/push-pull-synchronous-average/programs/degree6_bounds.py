"""The numbers in the proof of Theorem 5 (Lemmas 7, 8 and 9), exact (rational).   usage: degree6_bounds.py DM [R]      (maximum degree DM; R replaces DM in the push probability 1/DM: used for controls)
P(d,i)=pi(d,i)=1-(1-i/d)(1-1/DM)^i is a lower bound for the probability that a boundary vertex of degree d with i informed neighbours is informed.
m(t)=rho(t)=min P(d,i) over i>=1, d-i<=t.   lam(h,M)=formula (4.3): loss of a single set whose vertex has degree M and one informed neighbour, of degree h."""
import sys
from fractions import Fraction as F
from itertools import combinations_with_replacement as cw
X=int(sys.argv[1]);R=int(sys.argv[2]) if len(sys.argv)>2 else X;r=1-F(1,R);T=F(1,3);ok=True
P=lambda d,i:1-(1-F(i,d))*r**i
m=lambda t:min(P(d,i) for d in range(1,X+1) for i in range(1,d+1) if d-i<=t)
def mN(N,t):                                    # exactly N neighbours in R, at most t in B
    v=[P(d,d-N-b) for d in range(1,X+1) for b in range(t+1) if d-N-b>=1];return min(v) if v else None
def lam(h,M):return 1/(1-(1-F(1,M))*(1-F(1,h)))-1-F(M-1,3)
def say(name,x,strict=True):
    global ok;g=x>0 if strict else x>=0;ok&=g;print(f'  {name}: smallest margin {x} = {float(x):.4f} {"ok" if g else "FAILS"}')
print(f'maximum degree {X}, push bound 1/{R}')
l={h:max(lam(h,M) for M in range(1,X+1)) for h in range(1,X+1)};print('  largest loss by hub degree',{h:str(x) for h,x in l.items()});say('(1) hub degree 1, 2: no loss',-max(l[1],l[2]),False)
say('(2) i>=2: gain, N>=1',min(1+F(N,3)-1/(1-F(N,N+i)*r**i) for i in range(2,X) for N in range(1,X-i+1)))
pm=m(X);K=2
while K*pm<=1:K+=1
def cover(ps):                                  # ps: list of (N,p); smallest expected number of vertices of R in N(H): nested neighbourhoods
    s=F(0);top=max(N for N,_ in ps)
    for j in range(1,top+1):
        q=F(1)
        for N,p in ps:
            if N>=j:q*=1-p
        s+=1-q
    return s
w=None
for k in range(2,K):
    for Ns in cw(range(X),k):
        ps=[(N,mN(N,k-1)) for N in Ns]
        if any(p is None for _,p in ps):continue
        D=sum(p for _,p in ps)+T*cover(ps)
        if w is None or D-1<w[0]:w=(D-1,k,Ns)
if w:say(f'(3) |B|>=2: D-1 for |B|<{K} (at |B|, N = {w[1:]})',w[0])
say(f'(3) |B|>={K}: D-1',K*pm-1)
KK=2
while (KK-1)*pm-1<=max(l.values()):KK+=1
for h in range(3,X+1):
    a=min((k-1)*m(k-1)+(1+T)*min(P(h,h-1-b) for b in range(0,min(k-1,h-2)+1))-1-l[h] for k in range(2,KK+1));say(f'(T1) h={h}',a)
    a=min((k-1)*m(k-2)+(1-(1-F(1,M))*(1-F(1,h)))*F(M+2,3)-1-lam(h,M) for k in range(2,KK+1) for M in range(1,X+1));say(f'(T2) h={h}',a)
    v=[]
    for k in range(h-1,max(KK,h)+1):
        p=mN(1,k-1);j=h-1;q=(1-p)**j
        if k==j:s=k*p;v.append((T+(s-1)/(1-q) if s<1 else T if s-1<=0 else max(T,s-1+T*(1-q)))-l[h])
        else:v.append(j*p+(k-j)*m(k-1)+T*(1-q)-1-l[h])
    say(f'(T3) h={h}, without the gain of the set Y',min(v))
print('  all ok' if ok else '  NOT all ok');sys.exit(0 if ok else 3)
