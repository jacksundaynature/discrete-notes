"""Theorem 2: the number of classes is the number of orbits of the symmetry group of q on the 36 positions."""
import random
from common import *
random.seed(7)
REP = {}
for u in FRAMES:
    for f in (P,Qp,H): REP.setdefault(place(f(u)), f(u))
def act(g, v): return add(*(mul(v[i],g[i]) for i in range(3)))
TAB = {g: {p: place([act(g,v) for v in T]) for p,T in REP.items()} for g in FRAMES}
def pull(Q, g):
    b = lambda x,y: F(q(Q,add(x,y))-q(Q,x)-q(Q,y))/2
    return (q(Q,g[0]),q(Q,g[1]),q(Q,g[2]),b(g[0],g[1]),b(g[0],g[2]),b(g[1],g[2]))
def group(Q): return [g for g in FRAMES if pull(Q,g) == tuple(Q)]
def orbits(K):
    seen = set(); n = 0
    for p in REP:
        if p not in seen: n += 1; seen |= {TAB[g][p] for g in K}
    return n
def involutions(K): # number of elements of order two in K/{1,-1}
    neg = tuple(mul(-1,e) for e in E); square = lambda g: tuple(act(g,act(g,e)) for e in E)
    return sum(g not in (E,neg) and square(g) in (E,neg) for g in K)//2
# averaging a form near the identity over a subgroup keeps it in the (convex, invariant) cone
def near(): r = lambda w: F(random.randint(-10**4,10**4),10**4)*w; return [1+r(F(1,12)) for _ in range(3)]+[r(F(1,12)) for _ in range(3)]
def mean(Q, K): return tuple(sum(c)/len(K) for c in zip(*(pull(Q,g) for g in K)))
def gen(S):
    K = {E, tuple(mul(-1,e) for e in E)} | set(S)
    while True:
        N = K | {tuple(act(b,act(a,e)) for e in E) for a in K for b in K}
        if N == K: return K
        K = N
found = {}
flip = [tuple(mul(s[i],E[i]) for i in range(3)) for s in ((-1,1,1),(1,-1,1),(1,1,-1))]
START = [[], flip[:1], [((0,1,0),(1,0,0),(0,0,1))], flip, [((0,1,0),(1,0,0),(0,0,1)), flip[2]]]
for t in range(150):
    K0 = gen(START[t%10] if t%10 < 5 else random.sample(FRAMES, 2)); Q = mean(near(), K0); assert in_cone(Q)
    K = group(Q); n = orbits(K); i = involutions(K); assert n*len(K)//2 == 36+4*i
    if (len(K),n) in found and found[len(K),n] >= 8: continue
    S,t = leb(Q, random.choice((P,Qp,H))(random.choice(FRAMES))); assert len(S) == n and t == 0
    found[len(K),n] = found.get((len(K),n),0)+1
print('order of the symmetry group / number of classes: forms tested ', {f'{a//2}/{b}': c for (a,b),c in sorted(found.items())})
assert {b for a,b in found} == {36,20,12,8,7,3}
