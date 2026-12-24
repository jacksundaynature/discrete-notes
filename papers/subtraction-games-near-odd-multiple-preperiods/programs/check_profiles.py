# Sections 3 to 5: Lemma 1 on its whole range, the last places (12) to (14) and the values there, the sets used for the least period; Lemma 2
import bisect
from core import *
from collections import Counter
C=Counter()
def ck(k,v): C[k,bool(v)]+=1
def orbit(N,D,I,y,n):
    """phi^t, c^t, b^t on the cells 0..D-1 by (6)"""
    p=[0]+[N]*(D-1);f=lambda p,v:p[v%D]+N*(v//D);P=[p];X=[];B=[]
    for _ in range(n):
        d=[f(p,v)-f(p,v-y)-I for v in range(D)];b=[min(max(z,0),1) for z in d];c=[z-w for z,w in zip(d,b)];X.append(c);B.append(b);p=[p[v]-c[v] for v in range(D)];P.append(p)
    return P,X,B
def test(N,D,I,y):
    r=row(N,D,I,y);HH=packets(N,D,I,y);T=len(HH)-1;M=max(N,T)+2;J=M*N+I;Y=M*D+y;far=M+3;P,X,B=orbit(N,D,I,y,far+3)
    ck((r,'packets of Section 1 = (6)'),all(HH[t][0][w]==X[t][(w+t*y)%D] for t in range(T+1) for w in range(1,D+1)) and all(HH[t][1]==B[t] for t in range(T+1)))
    x,A=seq(N,D,J,Y,(far+3)*(J+N))
    Phi=lambda v:bisect.bisect_left(x,v) if v>0 else 0
    Psi=lambda v:bisect.bisect_left(A,v) if v>0 else 0
    V=lambda w,t,i:w+M*D+t*Y+i*D
    def prof(w,t,i):
        v=V(w,t,i);c=X[t][(w+t*y)%D];new=P[t+1][v%D]+N*(v//D);mu=max(0,N-I-2-i)
        if c>=0: return new+(min(c,mu) if i<=t else 0),new+(min(c,mu) if i<t else 0)
        return new+(c if i<t else 0),new+(c if i<=t else 0)
    ck((r,'Lemma 1 on its whole range'),all((Phi(V(w,t,i)),Psi(V(w,t,i)))==prof(w,t,i) for t in range(M) for w in range(1,D+1) for i in range(max(t,N)-M,M+(w<=y))))
    if I==0: ck((r,'Lemma 2: levels up to M+2, -1<=i'),all((Phi(V(w,t,i)),Psi(V(w,t,i)))==prof(w,t,i) for t in range(far) for w in range(1,D+1) for i in range(-1,M+(w<=y))))
    if r=='H': return
    k,s=(J+1,Y) if r=='A' else (J+N,Y+D);L=len(x)-k;e=N-I-2
    X1=lambda K:x[K+k]-s;A1=lambda K:A[K+k]-s
    if T==0 and (r=='B' or I==N-2): ck((r,'T=0, l=0: no place differs'),all(x[K]==X1(K) and A[K]==A1(K) for K in range(L)));Ks=-1
    elif r=='A' and T<=e:
        q=e-1;Ks=(q+1)*(J+1)+q*N;ck(('A early','(14): x equal, A_K, A\'_K'),x[Ks]==X1(Ks) and A[Ks]==(q+1)*Y+q*D and A1(Ks)==A[Ks]-y)
    else:
        v=HH[-2][0];t=T-1;hh,m=hits(N,D,I,y,HH);hm=[w for w in hh if abs(v[w])==m]
        if r=='B': Ks=T*(J+N)-m;ck(('B','(12): x equal, A_K, A\'_K'),x[Ks]==X1(Ks) and A[Ks]==V(max(w for w in range(1,D+1) if v[w]<=-m),t,t) and A1(Ks)==V(min(hm),t,t)-1<A[Ks])
        else: i=e-m;Ks=T*(J+1)+i*N+m-1;ck(('A late','(13): x=A, x\'=A\' and the values'),x[Ks]==A[Ks]==V(min(w for w in range(1,D+1) if v[w]>=m),t,i)-1<X1(Ks)==A1(Ks)==V(max(hm),t,i))
    ck((r,'all equal after K*'),all(x[K]==X1(K) and A[K]==A1(K) for K in range(Ks+1,L)))
    if r=='B':
        Z=[K for K in range(Ks+1,L) if x[K]<A[K]];st=[K for K in Z if x[K-1]>=A[K-1] and K>Ks+1];cm=max(abs(z) for z in X[T])
        ck(('B','one run of x<A in each period'),len(st)>1 and all(b-a==k for a,b in zip(st,st[1:])) and all((K+cm)%k<cm for K in Z))
        ck(('B','control: the same with the period J+N-1'),all((K+cm)%(k-1)<cm for K in Z))
    else:
        t0=max(T,e);lo=V(1,t0,-1);d=lambda v:Phi(v)+N-Phi(v+D)
        E=[v for v in range(lo,lo+2*Y) if d(v)==1 and d(v+D)==0];W=[w for w in range(1,D+1) if X[T][(w+T*y)%D]>0]
        ck(('A','the set E'),E==sorted(V(w,t,e-1) for w in W for t in (t0,t0+1)))
        ck(('A','control: E one step later'),E==sorted(V(w,t,e) for w in W for t in (t0,t0+1)))
for N in range(2,9):
    for D in range(1,12):
        for I in range(N):
            for y in range(D+1): test(N,D,I,y)
show(C)
# the example of ANS-583 with empty blocks Z, O for D=a
N,D,I,y,M=2,1,1,0,4;x,A=seq(N,D,M*N+I,M*D+y,200);print('{1,4,23}: units with an empty block Z:',[K for K in range(150) if A[K]==1+x[K]][:8],'...')
