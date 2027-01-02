"""Compare max over projections (|v_i|<=B) with max(F(w0,w1,w2), G(w0,w1,w3))."""
import sys, random; sys.path.insert(0,'.')
from fractions import Fraction as F
from covrad import covering_radius
from proj import project, directions, formula
def G(w): w0,w1,w2,w3=map(F,w); return (w1+w3+2*w0)/(w1*w3+2*w0*w1+w0*w3)
B=int(sys.argv[1]); which=sys.argv[2]
if which=='random':
    random.seed(int(sys.argv[3])); W=[]
    while len(W)<int(sys.argv[4]):
        w=sorted([F(1)]+[F(random.randint(4,24),4) for _ in range(3)])
        if random.random()<0.5: w[2]=w[3]-F(random.randint(0,2),8); w=sorted(w)
        W.append(tuple(w))
else:
    W=[tuple(F(x) for x in s.split(':')) for s in sys.argv[3:]]
D=directions(B); bad=0
for w in W:
    best=max((covering_radius(project(w,v))[0],v) for v in D)
    pred=max(formula(w),G(w)); ok=best[0]==pred; bad+= not ok
    print(':'.join(map(str,w)),'max',best[0],'dir',best[1],'F',formula(w),'G',G(w),'OK' if ok else 'MISMATCH',flush=True)
print('mismatches',bad)
