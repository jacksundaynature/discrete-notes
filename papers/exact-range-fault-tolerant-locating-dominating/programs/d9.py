"""ERR:LD, d=9, n=52: s=16=2d-2 detectors, delta=4: every point in 6 triples (a system with k=6, delta=0) and in one of four disjoint sets with 4 elements.  Full definition."""
import random,sys
from base import system,good
from compose import eg
C=system(16,6,0);assert good(16,6,0,C);R=random.Random(1)
while 1:
    p=R.sample(range(16),16);A=C+[sorted(p[i:i+4]) for i in range(0,16,4)]
    if good(16,7,4,A):break
n=16+len(A);B=[{(v+1)%16,(v-1)%16} for v in range(16)]+[set(a) for a in A];deg=[2]*16
for a in A:
    for v in a:deg[v]+=1
T=[B[v]|{v} if v<16 else B[v] for v in range(n)]
ok=n==52 and deg==[9]*16 and min(map(len,T))>=3 and all(len((B[u]^B[v])-{u,v})>=3-(u<16)-(v<16) for u in range(n) for v in range(u)) and eg([9-len(a) for a in A])
print('ERR:LD d 9 n',n,'s 16 F',-(-3*n//10),'definition and degrees',ok);print(A);sys.exit(not ok)
