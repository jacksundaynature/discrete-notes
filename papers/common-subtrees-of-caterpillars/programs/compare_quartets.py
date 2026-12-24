#!/usr/bin/env python3
"""Two pairs of caterpillars on 12 leaves without a common subtree on 5 leaves: the grid of Section 4 (t=4) and the
example of Humphries (Theorem 7.3.6, quoted from the review report).  Different numbers of common quartets."""
import itertools
from check_kappa import cfg,grid
def common(p):
    c=0
    for Q in itertools.combinations(range(len(p)),4):
        s=sorted(Q,key=lambda a:p[a]); c+=frozenset(s[:2]) in (frozenset(Q[:2]),frozenset(Q[2:]))
    return c
for name,p in (('grid',[x+1 for x in grid(4,1)]),('Humphries',[6,4,5,2,3,1,12,10,11,8,9,7])):
    print(name,p,'largest common subtree',cfg(p),'common quartets',common(p),'of 495')
