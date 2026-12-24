# Lemmas 5 and 6 and Section 6: turns, orbits of G, late (x,A); profiles for two values of M; control: G replaced by the identity
from core import *
from collections import Counter
C=Counter();mT=Counter()
for N in range(1,17):
 for D in range(1,61):
  for I in range(N):
   for y in range(D+1):
    T,k,u=orbit(N,D,I,y);q=N*y-I*D
    C['Lemma 6: case as in the table',k==('B' if q<0 else 'HB' if q==0 else 'H' if q<D else 'HA' if q==D else 'A')]+=1;mT[N]=max(mT[N],T)
def test(N,D,I,y):
    T,k,_=orbit(N,D,I,y);S=T+N+8;M=2*(S+3*N)+4;J=M*N+I;Y=M*D+y;x,A=seq(N,D,J,Y,S*(J+1));L=len(x);st=states(N,D,I,y,S+2);f=lambda t,K:val(st[t],K,N,D)
    C['Lemma 5: x=A=u^t on C_t',all(x[K]==A[K]==f(t,K) for t in range(S-1) for K in range(t*(J+1+N),min((t+1)*J,L)))]+=1
    if T: C['control: u^(t-1) on C_t for 1<=t<=T',all(x[K]==f(t-1,K) for t in range(1,T+1) for K in range(t*(J+1+N),(t+1)*J))]+=1
    C['Lemma 5: bounds on R_t',all(min(f(t-1,K),f(t,K))<=x[K]<=A[K]<=max(f(t-1,K),f(t,K)) for t in range(1,S-1) for K in range(t*J,min(t*(J+1+N),L)))]+=1
    if 'H' in k: C['Lemma 7 (H)',all(x[K]==A[K]==f(T,K) for K in range(T*(J+1+N),L))]+=1
    if k=='B':
        K0=(T+N+3)*J
        C['Lemma 7 (B), Claim 1',all(A[K]<=A[K-N]+D for K in range(K0-J,L))]+=1
        C['Lemma 7 (B), Claim 2',all(x[K]==A[K-J]+Y and A[K]==A[K-J-N]+Y+D for K in range(K0,L))]+=1
    if k=='A':
        # normalized turns; k0, k1, k2 as in the text
        t0=T+1;k0=t0*J;k1=t0*(J+1+N);k2=k1+(N-I-2)*(N-1);W=[]
        w=lambda K:f(T,K);v=lambda K:f(T+1,K);ok=okz=True
        for t in range(t0,S-1):
            sh=(t-t0)*(J+1);vy=(t-t0)*Y;prof=[]
            for K in range(k0-N,k2+N):
                if K+sh>=L: break
                X,B=x[K+sh]-vy,A[K+sh]-vy;prof.append((X,B))
                ok&=(X==B==w(K) if K<k0 else X==B==v(K) if K>=k2 else w(K)<=X<=B<=v(K))
                z=w(K) if K<k1 else min(v(K),w(K+(K-k1)//(N-1)+1));okz&=X>=z
            W.append(prof)
        C['Lemma 7 (A): fixed window [k0,k2)',ok]+=1;C['Lemma 7 (A): lower barrier z',okz]+=1
        i=next(i for i in range(len(W)) if all(W[j]==W[i] for j in range(i,len(W)-1)));C['Lemma 7 (A): the window is constant from the turn T+%d on'%(1+i)]+=1
    # Lemma 8(a): profiles do not depend on M
    P=[]
    for m in (M,M+1):
        j=m*N+I;X,B=seq(N,D,j,m*D+y,(T+4)*(j+1));P.append([[(X[t*m*N+K]-t*m*D,B[t*m*N+K]-t*m*D) for K in range(-3*N,(t+3)*(N+I+1))] for t in range(1,T+3)])
    C['Lemma 8(a): profiles for M and M+1 equal',P[0]==P[1]]+=1
for N in range(1,8):
 for D in range(1,9):
  for I in range(N):
   for y in range(D+1): test(N,D,I,y)
show(C);print('largest T for N=1..16, D<=60:',[mT[N] for N in range(1,17)])
