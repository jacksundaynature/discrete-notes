# Section 10: (20), Lemma 11 in its whole range, the bounds for a_k, (a)-(d), the last place that is not final; then Theorem 2 against direct computation
import bisect,sys
from core import *
from collections import Counter
C=Counter()
def hist(N,D,I,y):
    f=lambda p,v:p[v%D]+N*(v//D);p=[0]+[N]*(D-1);P=[p];X=[]
    while 1:
        d=[f(p,v)-f(p,v-y)-I for v in range(D)];b=[min(max(z,0),1) for z in d];c=[z-w for z,w in zip(d,b)];X.append(c)
        if not any(c): return P,X
        p=[p[v]-c[v] for v in range(D)];P.append(p)
def lemma(N,D,I,y):
    P,X=hist(N,D,I,y);T=len(P)-1;M=max(N,T)+2;J=M*N+I;Y=M*D+y
    assert T==turns(N,D,I,y)[0]
    x,A=seq(N,D,J,Y,(T+3)*(J+N)+2*N);f=lambda t,v:P[min(t,T)][v%D]+N*(v//D)
    Phi=lambda v:bisect.bisect_left(x,v) if v>0 else 0
    Psi=lambda v:bisect.bisect_left(A,v) if v>0 else 0
    C['equations (20)',all(Psi(v)==min(Phi(v-D)+N,Phi(v-Y)+J+1) and Phi(v)==max(Psi(v),Psi(v-D)+N-1,Psi(v-Y)+J if v>Y else 0) for v in range(D+1,(T+1)*Y))]+=1
    ok=rg=ct=last=True
    for w in range(1,D+1):
        for t in range(T+1):
            c=X[t][(w+t*y)%D]
            if c>0:
                if t==0: a={k:0 for k in range(1,c+1)}
                else:
                    ls=X[t-1][(w+(t-1)*y)%D]-c;a={k:al[k+ls] for k in range(1,c+1)}
                al={k:max(a[k],a[k-1]+1 if k>1 else -10**9) for k in a}
                L=N-I-1-c;rg&=all(L<=a[k]<=L+k-1 for k in a)
            for i in range(-M+max(N,T),M+(w<=y)):
                v=w+M*D+t*Y+i*D;old=f(t,v);new=old-c
                if c>0: S=old-max([k for k in a if i>=a[k]],default=0);F=old-max([k for k in al if i>=al[k]],default=0)
                elif c<0: F=old if i<t else new;S=old if i<=t else new
                else: F=S=old
                ok&=Phi(v)==F and Psi(v)==S and new==f(t+1,v)
                if i>=max(N-I-2,t+1): last&=Phi(v)==Psi(v)==new
                if c: ct&=Psi(v)==(old if i<=t+1 else new)
    C['Lemma 11',ok]+=1;C['Lemma 11: bounds for a_k',rg]+=1;C['Lemma 11: last statement',last]+=1
    if T:
        C['control: Psi one step later',ct]+=1;_,p,q=turns(N,D,I,y);u=lambda K:max(v for v in range((K//N-1)*D,(K//N+2)*D+1) if f(T,v)<=K);ist=N-I-3
        if q: K=T*(J+N)-1;C['W-: Kn, (a), (b), and x_Kn final if not Kn<=Kp',A[K]==T*(Y+D)-y-(D-max(q)) and u(K)==T*Y+(T-1)*D and (x[K]==u(K) or bool(p) and K<=T*(J+1)+ist*N)]+=1
        if p: K=T*(J+1)+ist*N;C['W+: Kp, (c), (d)',u(K)==T*Y+ist*D and x[K]==T*Y+ist*D-y-1+min(p)]+=1
        Kl=max(T*(J+N)-1 if q else 0,T*(J+1)+ist*N if p else 0);C['last K with (x,A) not final',(x[Kl],A[Kl])!=(u(Kl),u(Kl)) and all(x[K]==A[K]==u(K) for K in range(Kl+1,len(x)))]+=1
for N in range(1,9):
 for D in range(1,12):
  for I in range(N):
   for y in range(D+1):
    if I*D<=N*y<=(I+1)*D: lemma(N,D,I,y)
mT={}
for N in range(1,11):
 for D in range(1,14):
  Z=[(I,y) for I in range(N) for y in range(D+1) if I*D<=N*y<=(I+1)*D];TT={z:turns(N,D,*z)[0] for z in Z};mT[N]=max([mT.get(N,0)]+list(TT.values()))
  for s in (1,-1):
   for a in sorted({D,D+1,(3*D+1)//2,2*D-1,2*D,2*D+1,3*D+2}):
    W=[(I,y,m) for I,y in Z if admissible(a,N,s,D,I,y) for m in (2,3,7)]
    if not W: continue
    R=direct(sys.argv[1],[game(a,N,s,D,I,y,max(N,TT[I,y])+m) for I,y,m in W])
    for (I,y,m),(_,b,c,l,p) in zip(W,R):
        T=TT[I,y];e=l-ell(a,N,s,D,I,y,c);exc=s<0 and N==2 and I==0 and T>0 and a<D+y
        k='Theorem 2, s=+1' if s>0 else 'Theorem 2, s=-1, a>=2D' if a>=2*D else 's=-1, D<a<2D, N=2, I=0, T>=1, a<D+y' if exc else 's=-1, D<a<2D, others'
        C[k,'l - formula','0' if e==0 else 'a' if e==a else 'other']+=1;C[k,'period',p==period(a,N,s,D,I,y,c)]+=1;C['control: T+1 for T in l',e==c]+=1
for s in (1,-1):
 for N in range(1,8):
  for D in range(1,9):
   for a in (D,D+1,2*D,2*D+3):
    W=[(I,y) for I in range(N) for y in range(D+1) if I*D<=N*y<=(I+1)*D and admissible(a,N,s,D,I,y) and (s>0 or a>=2*D)]
    for (I,y),z in zip(W,direct(sys.argv[1],[game(a,N,s,D,I,y,2*N) for I,y in W]) if W else ()):
        C['Theorem 2 with M=2N, s=%+d'%s,z[3]==ell(a,N,s,D,I,y,z[2]) and z[4]==period(a,N,s,D,I,y,z[2])]+=1
show(C);print('largest T for N=1..10, D<=13:',[mT[N] for N in range(1,11)])
