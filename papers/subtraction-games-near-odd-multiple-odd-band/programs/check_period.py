# Theorem 1 against least period and preperiod from the definition; control: the table for y+1
import random,sys
from core import *
from collections import Counter
C=Counter();ex=[]
def row(N,D,I,y):
    u=N*y-I*D
    return 'Ny<ID' if u<0 else 'Ny=ID' if u==0 else 'middle' if u<D else 'Ny=(I+1)D' if u==D else 'Ny>(I+1)D'
for s in (1,-1):
 for N in range(1 if s>0 else 2,8):
  for a in range(1,19 if N<5 else 13):
   W=[(D,I,y) for D in range(1,a+1 if s>0 else a) for I in range(N) for y in range(D+1)]
   for (D,I,y),(_,b,c,l,p) in zip(W,direct(sys.argv[1],[game(a,N,s,D,I,y,4*N+10) for D,I,y in W])):
    q=period(a,N,s,D,I,y,c)
    if admissible(a,N,s,D,I,y):
        C['grid','s=%+d'%s,row(N,D,I,y),p==q]+=1
        if gcd(N,D)>1 and row(N,D,I,y)=='middle': C['grid: middle row with gcd(N,D)>1',p==q]+=1
        if y<D: C['control y+1',p==period(a,N,s,D,I,y+1,c)]+=1
    else:
        C['s=-1, (2) violated',p==q]+=1
        if p!=q and len(ex)<4: ex.append(((a,b,c),'l,p',l,p,'table',q))
random.seed(48);W=[]
while len(W)<4000:
    s=random.choice((1,-1));a=random.randint(2,45);N=random.randint(1,7);D=random.randint(1,a);I=random.randrange(N);y=random.randint(0,D)
    if admissible(a,N,s,D,I,y): W.append((a,N,s,D,I,y))
R=direct(sys.argv[1],[game(*w,4*w[1]+m) for w in W for m in (10,11,13)])
for i,(a,N,s,D,I,y) in enumerate(W):
    q=R[3*i:3*i+3];h=2*N*a+s*D;d=q[1][3]-q[0][3]
    C['random','s=%+d'%s,'period',all(z[4]==period(a,N,s,D,I,y,z[2]) for z in q)]+=1
    C['random','s=%+d'%s,'l(c+h)-l(c)=ih, the same i twice',q[2][3]-q[0][3]==3*d and d%h==0]+=1
show(C)
for e in ex: print('(2) violated:',*e)
