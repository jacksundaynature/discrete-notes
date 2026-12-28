"""Finite regression checks for the limiting construction."""
from check import K, arrangement, dot, edges, minus, normal, require, volume

A,B = K[:2]
e = minus(B,A)
f = (-e[1],e[0],0)
g = normal(e,f)
outside = [minus(b,a) for a,b in edges(K)[1:]]
triples = [abs(volume(e,d,h)) for i,d in enumerate(outside) for h in outside[i+1:]]
heights = [dot(g,d) for d in outside]
print('absolute determinants', triples)
print('signed heights', heights)
require(min(triples)>0 and all(heights))

def chain(base,m):
    origin = base[0]
    u = minus(base[1],origin)
    v = (-u[1],u[0],0)
    z = normal(u,v)
    R = 100*m*m
    D = 10**60 * R**m
    scale = (R**m-1)*D**2
    p = [tuple(scale*x for x in origin)]
    for i in range(m):
        step = (R-1)*R**i
        direction = [D**2*a+D*i*b+i*i*c for a,b,c in zip(u,v,z)]
        p.append(tuple(x+step*d for x,d in zip(p[-1],direction)))
    return p + [tuple(scale*x for x in q) for q in base[2:]]

triangle = [(0,0,0),(1,0,0),(0,0,-1)]
print('m U(finite,infinity) K(finite,infinity)')
for m in range(3,13):
    rows = []
    for base,cap in [(triangle,5),(K,6)]:
        result = arrangement(chain(base,m))
        require(max(result) <= cap)
        rows.append(result)
    print(m,*rows)
