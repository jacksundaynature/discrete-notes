#!/usr/bin/env python3
"""Controls for check_scales.py: two steps of the proof are weakened, and the assertions must fail.
 1. left and right children of a chain are put into one group: the chosen sets are no longer a one-sided comb;
 2. single leaves are allowed as tiny classes to be ignored: case (a) is entered without the condition on the
    tiny classes, and two large separated sets need not exist (two opposite combs)."""
import random
import check_scales as S
from check_mast import lcomb,rcomb,rnd,product
rg=random.Random(5); N=4096
orig=S.classes
def merged(d,X,num,den):
    out,ch=orig(d,X,num,den); return [(c[0],c[1],'l') for c in out],ch
def count(tuples,B):
    ok=bad=0
    for ds in tuples:
        try: S.run(ds,N,B); ok+=1
        except AssertionError: bad+=1
    return ok,bad
T=[[rnd(N,rg),rnd(N,rg)] for _ in range(10)]+[[product(lcomb(64),rnd(64,rg)),rcomb(N)] for _ in range(10)]
# zigzag trees: single leaves split off alternately on the left and on the right
def zigzag(n): return [2*i if 2*i<n-1 else 2*(n-2-i)+1 for i in range(n-1)]
T+=[[zigzag(N),zigzag(N)] for _ in range(1)]
print('unchanged: passed, failed =',count(T,[1,4]))
S.classes=merged; r=count(T,[1,4]); print('CONTROL 1, sides merged: passed, failed =',r); assert r[1]>0
S.classes=orig
def best_pair(ds,cap):
    """largest size s such that two cells of >=s leaves are in different classes of every tree"""
    k=len(ds); X=list(range(N)); C=S.cells([orig(d,X,N,cap)[0] for d in ds]); L=list(C.items()); random.Random(3).shuffle(L); L.sort(key=lambda z:-len(z[1])); b=0
    for i,(a,c) in enumerate(L[:200]):                  # 200 of the largest cells, ties in random order
        for a2,c2 in L[i+1:200]:
            if all(x!=y for x,y in zip(a,a2)): b=max(b,len(c2)); break
    return b
b=best_pair([lcomb(N),rcomb(N)],8); g=best_pair([product(lcomb(64),lcomb(64)),product(rcomb(64),rcomb(64))],8)
print('CONTROL 2, tiny classes not excluded: opposite combs of single leaves give pairs of',b,'leaves; nested combs 64x64 give',g); assert b==1<g
