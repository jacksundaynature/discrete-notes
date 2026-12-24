"""Lemma 6.5 for cyclic words alone: M places, value -B where n*beta mod M >= M-beta and A elsewhere, A, B odd and positive; u_n -> u_n+sgn u_{n+1}-sgn u_n until all |u_n|=1 or one sign is left.
usage: check_words.py Mmax Amax"""
import sys
from collections import Counter
from math import gcd
C=Counter(); sg=lambda x:1 if x>0 else -1
def prim(w): return not any(len(w)%k==0 and w[k:]+w[:k]==w for k in range(1,len(w)))
for M in range(2,int(sys.argv[1])+1):
    for be in range(1,M):
        for A in range(1,int(sys.argv[2])+1,2):
            for B in range(1,int(sys.argv[2])+1,2):
                g='gcd(beta,M)=1' if gcd(be,M)==1 else 'control, gcd(beta,M)>1'; u=[-B if n*be%M>=M-be else A for n in range(M)]
                while True:
                    C[g,'state','constant' if len(set(u))==1 else 'primitive' if prim(u) else 'neither']+=1
                    if max(map(abs,u))==1 or len({sg(x) for x in u})==1: break
                    u=[u[n]+sg(u[(n+1)%M])-sg(u[n]) for n in range(M)]
                C[g,'end','one sign' if len({sg(x) for x in u})==1 else 'both signs, primitive' if prim(u) else 'both signs, not primitive']+=1
for k in sorted(C): print(*k,C[k])
