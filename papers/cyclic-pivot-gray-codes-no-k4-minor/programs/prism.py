# Explicit Hamiltonian paths of the prism P_2 x C_q from (0,0) to v (layer i, column y).
def zigzag(cols, layer):
    out=[]
    for c in cols:
        out += [(layer,c),(1-layer,c)]; layer=1-layer
    return out,layer
def path(q,i,y):
    if y==0:
        assert i==1
        return [(0,c) for c in range(q)]+[(1,c) for c in range(q-1,0,-1)]+[(1,0)]
    for d in (1,-1):                       # d=1: first columns 0,q-1,...,y+1 ; d=-1: the mirror image
        yy = y if d==1 else q-y
        k = q-yy                           # number of columns in the zigzag
        l = k%2                            # layer in which the zigzag ends
        if i==1-l:
            first,end=zigzag([0]+list(range(q-1,yy,-1)),0)
            assert end==l
            rest=[(l,c) for c in range(yy,0,-1)]+[(1-l,c) for c in range(1,yy+1)]
            return [(a,(d*c)%q) for a,c in first+rest]
    raise AssertionError('no path')
def adj(a,b,q):
    return (a[0]!=b[0] and a[1]==b[1]) or (a[0]==b[0] and (a[1]-b[1])%q in (1,q-1))
n=0
for q in range(3,61):
    for i in (0,1):
        for y in range(q):
            if (i,y)==(0,0): continue
            if q%2==0 and (i+y)%2==0: continue
            p=path(q,i,y); n+=1
            assert p[0]==(0,0) and p[-1]==(i,y) and len(p)==len(set(p))==2*q
            assert all(adj(a,b,q) for a,b in zip(p,p[1:]))
print('checked',n,'endpoint pairs, q=3..60')
