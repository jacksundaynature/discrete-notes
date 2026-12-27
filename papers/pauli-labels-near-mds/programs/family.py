"""Exhaust small mixed-term tests, with direct checks on the five coordinates."""
from itertools import combinations, product
from collections import Counter


def linear_maps(p, d):
    V = list(product(range(p), repeat=d))
    for cols in product(V, repeat=d):
        T = [tuple(sum(a*b for a,b in zip(x,row)) % p for row in zip(*cols))
             for x in V]
        if len(set(T)) == len(V) and all(x != y for x,y in zip(V[1:],T[1:])):
            yield dict(zip(V,T))


def forms(p, d):
    V = list(product(range(p), repeat=d))
    for coeff in product(range(p), repeat=d*(d-1)//2):
        terms = [(a,i,j) for a,(i,j) in zip(coeff, combinations(range(d),2)) if a]
        def value(x,y):
            return sum(a*(x[i]*y[j]-x[j]*y[i]) for a,i,j in terms) % p
        if all(any(value(x,y) for y in V) for x in V[1:]):
            yield {(x,y):value(x,y) for x in V for y in V}


def verify(p, d):
    pool = list(forms(p, d))
    V = list(product(range(p), repeat=d))
    basis = [v for v in V if sum(v)==1]
    zero = V[0]
    def add(x,y):
        return tuple((a+b)%p for a,b in zip(x,y))
    def word(x,y):
        return x, x, y, add(x,y), add(x,T[y])
    counts = Counter()
    for T in linear_maps(p,d):
        successful = 0
        for B in pool:
            # The fourth pairing is forced by the two axes.
            if any(B[x,T[x]] for x in V):
                continue
            successful += 1
            def pairing(w,v):
                return (-B[w[0],v[0]] + B[w[1],T[v[1]]] + B[w[2],T[v[2]]]
                        - B[T[w[2]],T[v[2]]] - B[w[3],T[v[3]]] + B[w[4],v[4]]) % p
            rows = [word(x,zero) for x in basis] + [word(zero,y) for y in basis]
            assert all(pairing(r,s)==0 for r,s in combinations(rows, 2))
            # Omitting the fifth coordinate must break commutation.
            assert any((pairing(r,s) - B[r[4],s[4]]) % p
                       for r,s in combinations(rows, 2))
        counts[successful] += 1
    print('p, dimension, forms, histogram of compatible form counts:',
          p, d, len(pool), sorted(counts.items()))
    return counts


assert verify(2,2) == {0:2}
assert verify(3,2) == {0:26, 2:1}
hist = verify(2,4)
assert hist == {0:5712, 3:112}


# On F9 use pairs in the basis 1,i with i^2=-1.
def ternary_signs(t):
    a,b = t
    rows = []
    for x,u,y,v in ((1,0,0,0),(0,1,0,0),(0,0,1,0),(0,0,0,1)):
        rows.append([(x,u), (x,u), (y,v), (x+y,u+v), (x+a*y-b*v,u+b*y+a*v)])
    signs = []
    for coeff in product((1,-1), repeat=5):
        for left,right in combinations(rows,2):
            if sum(c*(i*l-j*k) for c,(i,j),(k,l) in zip(coeff,left,right)) % 3:
                break
        else:
            signs.append(coeff)
    print('scalar',t,'successful sign choices',signs)
    return signs


assert len(ternary_signs((2,0))) == 2
assert not ternary_signs((0,1))
