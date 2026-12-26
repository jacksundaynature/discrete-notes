"""Program A: exact integers, uses the structure of the two elections (S = voters 0..14)."""
from itertools import combinations
from fractions import Fraction as F
from math import lcm
L=lcm(*range(1,16)); H=[0]
for j in range(1,16): H.append(H[-1]+L//j)
droop=lambda s,t,n:-(-s*(t+1)//n)-1
# Example 1: every 3 rounds allow a deviation; Droop level
for R in combinations(range(15),3):
    rest=[i for i in range(15) if i not in R]
    P=[{r,*rest[4*j:4*j+4]} for j,r in enumerate(R)]
    assert all(len(p)==5 for p in P) and all(sum(i not in p for p in P)==2 for i in range(15))
print('Example 1: all 455 sets R allow a deviation; k =',droop(15,15,76),'for n = 76 (Hare: ',15*15//76,')')
# Example 2: two candidates per round, all 2^15 outcomes
c=[{(r+x)%15 for x in range(1,11)} for r in range(14)]+[set(range(15))]
best=None;arg=[]
for M in range(1<<15):
    u=[sum((i in c[r]) if M>>r&1 else (i==r) for r in range(15)) for i in range(15)]
    m=bin(M&0x3fff).count('1'); a=bin(M).count('1')
    v=sum(H[x] for x in u)+56*H[14-m]+(0 if M>>14&1 else 7*L)+H[15-a]
    if best is None or v>best: best,arg=v,[M]
    elif v==best: arg.append(M)
print('Example 2: PAV maximisers (0 = always *):',arg,' PAV(o) =',F(best,L))
print('  sizes of the largest agreeing groups in S:',sorted((len(x) for x in c),reverse=True),' level for (10,15), n = 79:',droop(10,15,79))
assert arg==[0]
