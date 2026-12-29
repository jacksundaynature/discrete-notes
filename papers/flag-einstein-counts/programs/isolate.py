"""Recover centers from terminal boxes and certify them using integers and fractions."""
from fractions import Fraction as Q
from itertools import combinations, permutations, product
from math import prod
from pathlib import Path
import sys

def system(t):
    # Generate root lines, then test signed dependencies from scratch.
    d = 5 if t == 'A' else 3
    roots = []
    for sign in ([-1] if t == 'A' else [-1, 1]):
        for i,j in combinations(range(d),2):
            roots.append(tuple(int(k==i)+sign*int(k==j) for k in range(d)))
    if t != 'A':
        roots.extend(tuple((1 if t=='B' else 2)*int(k==i) for k in range(d)) for i in range(d))
    tri = []
    for i,j,k in combinations(range(len(roots)),3):
        if any(all(a+s*b+u*c==0 for a,b,c in zip(roots[i],roots[j],roots[k]))
               for s,u in product([-1,1], repeat=2)):
            l = Q(1,5) if t!='C' else Q(1,4 if k>=6 else 8)
            tri.append(((i,j,k),l))
    assert len(tri)==10
    group = set()
    for p in permutations(range(d)):
        signs = [(1,)*d] if t=='A' else product([-1,1],repeat=d)
        for s in signs:
            row = []
            for root in roots:
                v = tuple(root[i]*s[i] for i in p)
                row.append(roots.index(v if v in roots else tuple(-a for a in v)))
            group.add(tuple(row))
    assert len(group)==(120 if t=='A' else 24)
    return len(roots),tri,sorted(group)

def evaluate(x,tri,exact):
    n=len(x)
    f=[2*v-4 for v in x]
    J=[[2*int(i==j) for j in range(n)] for i in range(n)]
    for indices,l in tri:
        if not exact:
            l=float(l)
        for i in indices:
            j,k=sorted(set(indices)-{i})
            f[i]+=l*(x[j]*x[k]/x[i]-x[i]*(x[j]/x[k]+x[k]/x[j]))
            J[i][i]-=l*(x[j]*x[k]/x[i]**2+x[j]/x[k]+x[k]/x[j])
            for a,b in [(j,k),(k,j)]:
                J[i][a]+=l*(x[b]/x[i]-x[i]/x[b]+x[i]*x[b]/x[a]**2)
    return f,J

def inverse(A):
    n=len(A)
    rows=[row+[float(i==j) for j in range(n)] for i,row in enumerate(A)]
    for k in range(n):
        p=max(range(k,n),key=lambda i:abs(rows[i][k]))
        rows[p],rows[k]=rows[k],rows[p]
        rows[k]=[v/rows[k][k] for v in rows[k]]
        for i in range(n):
            if i!=k:
                rows[i]=[a-rows[i][k]*b for a,b in zip(rows[i],rows[k])]
    return [r[n:] for r in rows]

def propose(mid,tri):
    x=list(map(float,mid))
    for _ in range(6):
        f,J=evaluate(x,tri,False)
        x=[v-sum(a*b for a,b in zip(row,f)) for v,row in zip(x,inverse(J))]
    return tuple(round(v*10**10) for v in x)

small=Q(1,10**8)
large=Q(1,1000)
def prove(center,tri):
    x=[Q(a,10**10) for a in center]
    assert min(x)>1 and max(x)<16
    assert max(x)+small < 10*(min(x)-small)
    f,J=evaluate(x,tri,True)
    B=[[Q(round(a*10**10),10**10) for a in row] for row in inverse([list(map(float,r)) for r in J])]
    # Bound row sums of Jacobian variations on the large cube.
    delta=[Q(0)]*len(x)
    for indices,l in tri:
        for i in indices:
            j,k=sorted(set(indices)-{i})
            def spread(a,b,c,d):
                return (a+large)*(b+large)/((c-large)*(d-large))-a*b/(c*d)
            err=l*(spread(x[j],x[k],x[i],x[i])+
                   sum((x[r]+large)/(x[i]-large)-x[r]/x[i] for r in [j,k]))
            for r in indices:
                delta[r]+=err
    defect=max(abs(sum(a*b for a,b in zip(row,f))) for row in B)
    norm=max(sum(abs(int(i==j)-sum(a*b for a,b in zip(row,col)))
                 for j,col in enumerate(zip(*J)))+
             sum(abs(a)*b for a,b in zip(row,delta)) for i,row in enumerate(B))
    assert defect<small/2 and norm<Q(1,2), (float(defect),float(norm))
    return prod(a-small for a in x),prod(a+small for a in x)

def read_boxes(t):
    rows=iter((Path('output')/(t+'.txt')).read_text().splitlines())
    for pivot in ([0] if t=='A' else [0,6]):
        assert next(rows)==f'case {t} {pivot}'
        count=0
        for line in rows:
            if line.startswith('end '):
                _,nodes,total=line.split()
                assert int(total)==count and int(nodes)>0
                print(t,pivot,'nodes',nodes,'leaves',count)
                break
            vals=[Q(float.fromhex(z)) for z in line.split()]
            assert len(vals)==(22 if t=='A' else 20)
            assert all(0<a<=b for a,b in zip(vals[::2],vals[1::2]))
            count+=1
            yield [(4*a/vals[-1],4*b/vals[-2]) for a,b in zip(vals[:-2:2],vals[1:-2:2])]
        else:
            raise ValueError('unfinished')
    assert next(rows,None) is None

def classify(t,mutate=False):
    n,tri,group=system(t)
    if mutate:
        tri.pop()
    centers=set()
    for box in read_boxes(t):
        point=propose([(a+b)/2 for a,b in box],tri)
        assert all(Q(c,10**10)-large<=a<=b<=Q(c,10**10)+large for c,(a,b) in zip(point,box))
        centers.add(min(tuple(point[i] for i in p) for p in group))
    volumes=[]
    total=0
    for center in sorted(centers):
        lo,hi=prove(center,tri)
        assert all(hi<a or b<lo for a,b in volumes)
        volumes.append((lo,hi))
        assert all(a==b or abs(a-b)>200 for a,b in combinations(center,2))
        images={tuple(center[i] for i in p) for p in group}
        total+=len(images)
        print(t,len(images),*center)
    print(t,'classes',len(centers),'labels',total)
    assert (len(centers),total)==dict(A=(12,396),B=(5,48),C=(4,64))[t]

if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('assertions required')
    for t in sys.argv[1:]:
        classify(t[0],len(t)>1)
