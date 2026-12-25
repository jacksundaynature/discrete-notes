"""The example of the reviewer (5-regular, 98 vertices, ID code of size 90, two components) for which an earlier version of join.py failed:
in the case A2 of ID a second collision can occur if the vertex u is not taken in the piece of Lemma 3."""
import sys,random
import join
from codes import *
E=[(0,i) for i in range(1,6)]+[(i,j) for i in(1,2) for j in(3,4,5)]+[(3,9),(3,10),(4,6),(4,7),(5,8),(5,11)]
E+=[(i,j) for i in range(6,12) for j in range(i+1,12) if (i,j) not in((6,11),(7,9),(8,10))]
leaf='02 06 07 08 12 13 14 15 16 23 24 25 34 35 38 46 47 57 58 67 68 78'.split()
for w,c,O in((12,1,(13,22,31,40)),(49,2,(50,59,68,77))):
    E.append((w,c))
    for o in O:E+=[(w,o)]+[(o+int(e[0]),o+int(e[1])) for e in leaf]
E+=[(86+i,92+j) for i in range(6) for j in range(6) if i!=j]
N=[0]*98
for a,b in E:N[a]|=1<<b;N[b]|=1<<a
S=((1<<92)-1)&~(1<<12)&~(1<<49)
K1,K2=comps(N);ok=len(E)==245 and all(pc(x)==5 for x in N) and pc(S)==90 and valid('ID',N,S)
# without the condition on u: exchange (0,1),(90,93) as in the report
bad=not valid('ID',change(N,[(0,1),(90,93)],[(0,93),(1,90)]),S)
f=0;L=set()
for seed in range(200):
    join.R=random.Random(seed);lab,M=join.step('ID',N,S,K1,K2,5);L.add(lab)
    f+=not(valid('ID',M,S) and len(comps(M))==1 and all(pc(x)==5 for x in M))
print('regression: input correct',ok,'; the wrong exchange destroys the code',bad,'; seeds 200 failures',f,sorted(L))
sys.exit(not(ok and bad and f==0))
