"""Independent verifier.  usage: python3 verify.py q type x1,y1 x2,y2 ...
type: 'dot' (form x1y1+x2y2) or 'other' (form x1y1 - nu x2y2 with nu a non-square times -1 class swapped), see below.
Points are given in the integer encoding used by gf.h? NO: here coordinates are integers 0..q-1 encoding field elements
by base-p digits (a_0 + a_1 p + ...), the same digit convention as gf.h, BUT the field polynomial may differ; therefore
for non-prime q the verifier re-derives nothing from gf.h and the caller must pass sets produced in THIS encoding
(use search.py) -- for prime q both encodings coincide.
A right angle = three distinct points X,Y,Z with B(Y-X, Z-X) = 0."""
import sys,itertools
from field import GF
def form(F,typ):
    one=F.one
    if typ=='dot': d=one
    elif typ.startswith('c='):   # gf.h convention: perpendicular slope of m is c/m, i.e. d=-1/c
        ci=int(typ[2:]); cc=[];
        for _ in range(F.k): cc.append(ci%F.p); ci//=F.p
        cc=tuple(cc); inv=next(x for x in F.els if F.mul(cc,x)==one); d=F.neg(inv)
    else:
        # the other similarity class: B = x1y1 + d x2y2 with -d in the opposite square class to -1
        minus1=F.neg(one); want=not F.is_square(minus1)
        d=next(F.neg(e) for e in F.els if e!=F.zero and F.is_square(e)==want)
    return lambda u,v: F.add(F.mul(u[0],v[0]),F.mul(d,F.mul(u[1],v[1])))
def enc(F,i):
    t=[];
    for _ in range(F.k): t.append(i%F.p); i//=F.p
    return tuple(t)
def vsub(F,U,V): return (F.sub(U[0],V[0]),F.sub(U[1],V[1]))
def right_angles(F,B,E):
    bad=[]
    for X,Y,Z in itertools.permutations(E,3):
        if Y<Z and B(vsub(F,Y,X),vsub(F,Z,X))==F.zero: bad.append((X,Y,Z))
    return bad
if __name__=='__main__':
    q=int(sys.argv[1]);typ=sys.argv[2];F=GF(q);B=form(F,typ)
    E=[tuple(enc(F,int(c)) for c in s.split(',')) for s in sys.argv[3:]]
    assert len(set(E))==len(E),"repeated point"
    r=right_angles(F,B,E); print('q',q,typ,'n',len(E),'right angles',len(r), 'OK' if not r else 'FAIL', r[:2])
