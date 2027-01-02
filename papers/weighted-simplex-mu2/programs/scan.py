"""For each weight vector, max covering radius over projections along primitive v with |v_i|<=B."""
import sys, itertools, time; sys.path.insert(0,'.')
from fractions import Fraction as F
from covrad import covering_radius
from proj import project, directions, formula
B=int(sys.argv[1]); mode=sys.argv[2]
if mode=='grid':
    vals=[F(1),F(3,2),F(2),F(3),F(5)]
    W=[(F(1),a,b,c) for a,b,c in itertools.combinations_with_replacement(vals,3)]
else:
    W=[(1,1,c,c) for c in map(F,sys.argv[3].split(','))]
D=directions(B)
for w in W:
    res=[]
    for v in D:
        pts=project(w,v)
        mu,p,U=covering_radius([(x,y) for x,y in pts])
        res.append((mu,v,p))
    res.sort(key=lambda r:-r[0])
    top=res[0][0]; fm=formula(w)
    tops=[r[1] for r in res if r[0]==top]
    print(' '.join(str(x) for x in w),'| formula',fm,'| best',top,'ratio %.4f'%(top/fm),'| dirs',tops,'| hole',res[0][2], flush=True)
