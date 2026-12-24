# (4), (5), Lemma 1, Lemma 2; controls: the vector q-p, bounds lowered by 1, M=1
from core import seq,show
from collections import Counter
C=Counter()
for N in range(1,8):
 for D in range(1,8):
  for M in (1,2,3,4):
   for I in range(N):
    for y in range(D+1):
     J=M*N+I;Y=M*D+y;n=10*(J+N);x,A=seq(N,D,J,Y,n+2*J+4*N+3);m='M=1' if M==1 else 'M>=2'
     C['(4) initial values',all(x[K]==A[K]==D*(K//N) for K in range(J+1))]+=1
     C['(5) monotone',all(x[K-1]<=x[K]<=A[K]<=A[K+1] for K in range(1,n))]+=1
     if N==1: C['N=1: x_K=A_K=KD',all(x[K]==A[K]==K*D for K in range(n))]+=1
     for nm,d,w in (('0',0,0),('p',N-1,D),('-p',1-N,-D),('q',J,Y),('-q',-J,-Y),('p-q',N-1-J,D-Y),('control q-p',J-N+1,Y-D)):
        C['Lemma 1 vector '+nm,all(A[i]+w<=x[i+d]+D for i in range(max(0,-d),n))]+=1
     if N==1: continue
     E=0 if I<=N-2 else D-y
     v7=max(A[i]-x[i+N-2] for i in range(n))-E;v8=max(A[i]-x[i-N-1] for i in range(N+1,n))-2*D;v9=max(A[i]+Y-x[i+J-N] for i in range(n))-2*D
     for nm,v in (('(8)',v7),('(9)',v8),('(10)',v9)):
        C['Lemma 2 '+nm,m,v<=0]+=1
        if M>1: C['control '+nm+' bound lowered by 1',v<=-1]+=1
show(C)
