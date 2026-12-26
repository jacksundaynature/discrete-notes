"""The case 9d/20 < s < (d+8)/2 with a long next edge (e > 23d/10): sweep local configurations directly.
The segment runs from (0,0) to (X_z, 2k); s = X_z/(2k).  Named disk as in the proof."""
from fractions import Fraction as Fr
import random, json
from obst import seg_hits
from cert import rowseq
random.seed(5); cases={}; fail=0; tot=0
for d in list(range(1000,1300))+[random.randint(1300,40000) for _ in range(300)]:
    for e in ((23*d)//10+1, (23*d)//10+random.randint(2,200), 20*d, random.randint((23*d)//10+1, 40*d)):
        r2=rowseq(e)
        for k in (3,4,5,8):
            lo = (2*k*9*d)//20+1; hi = k*(d+8)-1
            # all X_z with X = 4s-d in [d-32, d+16) (where the rarer branches live) plus a sample of the rest
            win = [x for x in range(k*d-16*k, k*(d+8)+1) if lo<=x<=hi]
            samp = [random.randint(lo,hi) for _ in range(20)] if hi>=lo else []
            for Xz in set(win+samp):
                s=Fr(Xz,2*k); X=4*s-d
                if not (Fr(9*d,20)<s<Fr(d+8,2)): continue
                i=next(i for i,p in enumerate(r2) if p>=X); p=r2[i]; P=(0,0); Q=(Xz,2*k)
                if p==X: nm,c='center',(d+p,4)
                else:
                    q=r2[i-1]
                    if not p<=2*q: fail+=1
                    nm,c=('q',(d+q,4)) if q>=3*s-d else ('p',(d+p,4))
                tot+=1; cases[nm]=cases.get(nm,0)+1
                if not seg_hits(P,Q,c): fail+=1
print(json.dumps(dict(tested=tot, cases=cases, fail=fail)))
# control: always take the next offset p (skipping the case distinction) must miss sometimes
bad=0; n=0
for d in range(1000,1300):
    r2=rowseq(20*d)
    for Xz in range(2*d+1, 3*(d+8), 3):
        s=Fr(Xz,6); X=4*s-d
        if not (Fr(9*d,20)<s<Fr(d+8,2)): continue
        i=next(i for i,p in enumerate(r2) if p>=X); n+=1
        if not seg_hits((0,0),(Xz,6),(d+r2[i],4)): bad+=1
print(json.dumps(dict(control_always_p_tested=n, misses=bad)))
