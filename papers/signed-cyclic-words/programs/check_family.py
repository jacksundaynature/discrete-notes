"""Theorem 3.1, equality. the words that attain the maximal time: + pile J+=j+c at place 1, - (excess j) at place 0, c of the places 2..l-1 are -1 (for j=0 place l-1 is one of them), the others +1."""
import itertools
from words import run
n=bad=0
for l in range(2,10):
    for j in range(0,9):
        for c in range(0 if j else 1,l-1):
            for S in itertools.combinations(range(2,l),c):
                if j==0 and l-1 not in S: continue
                u=[1]*l; u[0]=-1-2*j; u[1]=1+2*(j+c)
                for x in S: u[x]=-1
                w,t=run(u); n+=1; bad+=t!=l-2+j
print('words',n,'with another time',bad)
