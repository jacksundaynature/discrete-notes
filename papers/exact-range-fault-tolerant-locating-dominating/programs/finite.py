"""ERR:LD, 4<=d<=40: for every s with 2d-1<=s<=4d-1 one (d-2,delta) system with the least delta; for d<=13 one for every delta<=d with delta = s(d-2) mod 3.  Exit status 1 if one is missing."""
import sys
from base import system,good
fail=0
for d in range(int(sys.argv[1]),int(sys.argv[2])+1):
    n=0;miss=[]
    for s in range(2*d-1,4*d):
        d0=s*(d-2)%3
        for delta in range(d0,(d if d<14 else d0)+1,3):
            n+=1;C=system(s,d-2,delta,seeds=20000 if d==4 else 60)
            if C is None or not good(s,d-2,delta,C):miss.append((s,delta))
    fail|=miss!=[]
    print('ERR:LD d',d,'s',2*d-1,'-',4*d-1,'systems',n,'missing',miss,flush=True)
sys.exit(fail)
