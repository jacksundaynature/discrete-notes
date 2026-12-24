# two families with M=1 where the table is wrong for every a (reports ANS-564, ANS-567); small c; slopes
import sys
from core import *
d=lambda L:direct(sys.argv[1],L)
A=range(1,101)
print('{a,5a+1,7a+2}, a=1..100: l=9a+2, p=4a+1:',all(z[3:]==(9*z[0]+2,4*z[0]+1) for z in d([game(a,3,1,1,0,1,1) for a in A])),'| table a+c:',all(period(a,3,1,1,0,1,7*a+2)==8*a+2 for a in A))
print('{a,5a-1,7a-2}, a=2..100: l=8a-1, p=4a-1:',all(z[3:]==(8*z[0]-1,4*z[0]-1) for z in d([game(a,3,-1,1,0,1,1) for a in A if a>1])),'| table a+c:',all(period(a,3,-1,1,0,1,7*a-2)==8*a-2 for a in A if a>1))
def word(a,s,n):
    U=[0]*a+[1]*a
    if s>0: V=U*2+[2];w=U*3+[2]+U+[2]+[0]*(a-1)+[3]+[1]*(a-1)+[2]
    else: V=[0]*(a-1)+[2]+[1]*(a-1);w=U*2+V*2+[3];V=V+U
    while len(w)<n: w+=V
    return w[:n]
for s in (1,-1): print('words of the families, s=%+d, a<=60, 12c terms:'%s,all(list(grundy(*game(a,3,s,1,0,1,1),12*(7*a+2*s)))==word(a,s,12*(7*a+2*s)) for a in range(1 if s>0 else 2,61)))
for q,w in (((3,16,23),(3,3,1,1,0,1)),((3,28,97),(3,5,1,1,0,1))):
    M,r=divmod(q[2],q[0]+q[1]);a,N,s,D,I,y=w;assert game(*w,M)==q
    print('small c:',q,'M=%d'%M,'l,p =',d([q])[0][3:],'table',period(*w,q[2]))
print('{2,9,c}, h=11:',[z[2:] for z in d([(2,9,c) for c in (199,210,232)])])
print('{3,7,189}, (2) violated: l,p =',d([(3,7,189)])[0][3:],'table',period(3,2,-1,2,1,0,189))
