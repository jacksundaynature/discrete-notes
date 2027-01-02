"""Theorem 3: the five families of Michaud and Korotov, in exact arithmetic."""
from math import sqrt
from common import *
r2, r3, r6 = sqrt(2), sqrt(3), sqrt(6)
IV = {1:((1-r2)/4,(r2-1)/4), 2:((r3-2)/4,(r2-1)/4), 3:((1-r2)/2,(r2-1)/2), 4:((1-r2)/2,(r2-1)/2), 5:(1/r6-.5,(r2-1)/2)}
CONJ = {1:(1,10), 2:(-6,10), 3:(1,20), 4:(-20,20), 5:(-9,20)}   # intervals of the conjecture, in hundredths
def parent(Q): # squared edges of the tetrahedron with child H(e1,e2,e3): 4a1, 4a3 (opposite), and the other four
    return [4*Q[0],4*Q[2]], [q(Q,(s,1,t)) for s in (1,-1) for t in (1,-1)]
def r1plus(Q): # the family R1+ of [TPS], [PTS]
    o, x = parent(Q); return min(o) >= max(x) and 2*max(o) <= 3*min(x+o)
for k in range(1,6):
    lo, hi = IV[k]; f = lambda a: frame_form(*family(k,a)); d = F(1,10**7)
    flo, fhi = F(round(lo*10**9),10**9), F(round(hi*10**9),10**9)
    assert in_cone(f(flo+d)) and in_cone(f(fhi-d)) and not in_cone(f(flo-d)) and not in_cone(f(fhi+d))
    a, b = CONJ[k]; assert flo+d < F(a,100) and F(b,100) < fhi-d
    grid = [F(i,100) for i in range(a,b+1) if i] + [flo+d, fhi-d]; res = set()
    for x in grid:
        Q = f(x); assert in_cone(Q); S,t = leb(Q, H(E)); S2,t2 = leb(EUC, family(k,x)); assert set(S) == set(S2) and t == t2 == 0; res.add(len(S))
    old = [i for i in range(a,b+1) if i and r1plus(f(F(i,100)))]
    assert old == [i for i in range(old[0],old[-1]+1) if i]
    out = [len(leb(f(F(i,100)),H(E),300)[0]) for i in (11,) ] if k < 3 else []
    print(f'family {k}: cone for alpha in ({lo:.5f}, {hi:.5f}); classes {sorted(res)} at {len(grid)} values, no ties; conjecture [{a/100}, {b/100}]; parent in R1+ for 100*alpha = {old[0]}..{old[-1]}', f'; at alpha = 0.11 more than 300 classes' if out and out[0] > 300 else '')
