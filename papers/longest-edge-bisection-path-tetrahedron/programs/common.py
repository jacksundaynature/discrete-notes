"""Exact longest-edge bisection of tetrahedra. Vertices are rational coordinate vectors with respect to a basis
e1,e2,e3 and lengths come from a quadratic form q = (a1,a2,a3,b12,b13,b23): q(x) = sum a_i x_i^2 + 2 sum b_ij x_i x_j."""
from fractions import Fraction as F
from itertools import permutations, product
ED = [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
PERMS = list(permutations(range(4)))
EUC = (1,1,1,0,0,0)
def q(Q, x):
    a1,a2,a3,b12,b13,b23 = Q; x1,x2,x3 = x
    return a1*x1*x1+a2*x2*x2+a3*x3*x3+2*(b12*x1*x2+b13*x1*x3+b23*x2*x3)
def sub(p, r): return tuple(s-t for s,t in zip(p,r))
def add(*v): return tuple(map(sum, zip(*v)))
def mul(c, v): return tuple(c*t for t in v)
def sq(Q, T): return [q(Q, sub(T[i],T[j])) for i,j in ED]
def cls(Q, T):
    """the similarity class (reflections allowed): squared lengths divided by the largest, least over all vertex orders"""
    d = dict(zip(ED, sq(Q,T))); m = max(d.values())
    return min(tuple(F(d[min(p[i],p[j]),max(p[i],p[j])])/m for i,j in ED) for p in PERMS)
def bisect(T, k):
    i,j = ED[k]; M = mul(F(1,2), add(T[i],T[j])); A = list(T); B = list(T); A[j] = M; B[i] = M
    return A, B
def leb(Q, T, limit=400):
    """all classes in the orbit -> (dict class: tetrahedron, number of classes with a tie for the longest edge)"""
    seen = {cls(Q,T): T}; todo = [T]; ties = 0
    while todo and len(seen) <= limit:
        T = todo.pop(); L = sq(Q,T); m = max(L); ties += L.count(m) > 1
        for C in bisect(T, L.index(m)):
            c = cls(Q,C)
            if c not in seen: seen[c] = C; todo.append(C)
    return seen, ties
# the three kinds of position; u = (u1,u2,u3) is a signed permutation of the basis
O = (0,0,0)
def P(u): return [O, u[0], add(u[0],u[1]), add(*u)]
def Qp(u): return [O, u[0], add(u[0],u[1]), mul(F(1,2), add(*u))]
def H(u): return [O, mul(2,u[0]), add(u[0],u[1]), add(*u)]
E = ((1,0,0),(0,1,0),(0,0,1))
FRAMES = [tuple(mul(s[i], E[p[i]]) for i in range(3)) for p in permutations(range(3)) for s in product((1,-1), repeat=3)]
def place(T):
    """normal form of T up to translation, positive scaling and x -> -x"""
    m = max(abs(t) for i,j in ED for t in sub(T[i],T[j])); best = None
    for s in (1,-1):
        V = [mul(F(s)/m, v) for v in T]; lo = min(V); k = tuple(sorted(sub(v,lo) for v in V))
        if best is None or k < best: best = k
    return best
def in_cone(Q):
    """the conditions (1) and (2) of Theorem 1"""
    a1,a2,a3,b12,b13,b23 = Q; M = max(q(Q,(1,s,t)) for s in (1,-1) for t in (1,-1))
    return (a1 > 2*abs(b12)+2*abs(b13) and a2 > 2*abs(b12)+2*abs(b23) and a3 > 2*abs(b13)+2*abs(b23)
            and 4*min(a1,a2,a3) > M)
def frame_form(A, B, C, D):
    """q for the tetrahedron ABCD = H(e1,e2,e3) in Euclidean space: e1=(B-A)/2, e2=C-(A+B)/2, e3=D-C"""
    h = F(1,2); e1 = mul(h, sub(B,A)); e2 = sub(C, mul(h, add(A,B))); e3 = sub(D,C)
    d = lambda x,y: sum(s*t for s,t in zip(x,y))
    return (d(e1,e1),d(e2,e2),d(e3,e3),d(e1,e2),d(e1,e3),d(e2,e3))
h = F(1,2)
def family(k, a):
    """the five families of Conjecture 3.1 of Michaud and Korotov, as vertices A,B,C,D"""
    C = (h-a,h,F(0)) if k == 1 else (h,h+a,F(0)) if k == 2 else (h,h,F(0))
    D = (h-a,h,h) if k == 3 else (h,h+a,h) if k == 4 else (h,h,h+a) if k == 5 else (h,h,h)
    return [(F(0),)*3, (F(1),F(0),F(0)), C, D]
