"""Checks of Lemma 1, Theorem 1 and Corollary 4."""
import random
from common import *
random.seed(20270102)
pos = {}
for u in FRAMES:
    for name, f, longest in (('P',P,(0,3)), ('Q',Qp,(0,2)), ('H',H,(0,1))): pos.setdefault(place(f(u)), (name, f(u), ED.index(longest)))
n = {k: sum(v[0]==k for v in pos.values()) for k in 'PQH'}
print('positions up to translation, scaling and -1:', n, 'total', len(pos)); assert n == dict(P=12,Q=12,H=12)
# the rules of Lemma 1, for every frame
for u in FRAMES:
    u1,u2,u3 = u; m = lambda v: mul(-1,v); pl = lambda f,*w: place(f(w))
    for T, k, want in ((P(u),2,{pl(Qp,u1,u2,u3),pl(Qp,u3,u2,u1)}), (Qp(u),1,{pl(H,u1,u2,u3),pl(H,u2,m(u1),u3)}), (H(u),0,{pl(P,u1,u2,u3),pl(P,m(u1),u2,u3)})):
        assert {place(C) for C in bisect(T,k)} == want
        assert all(place(C) in pos for C in bisect(T,k))
print('Lemma 1: the children of the 36 positions are as stated, all among the 36 positions')
for name, f in (('P',P),('Q',Qp),('H',H)):
    S = leb(EUC, f(E)); print('orthonormal frame, start', name+':', len(S[0]), 'classes, ties', S[1], ', largest second/longest squared edge', max(sorted(sq(EUC,T))[-2]/F(max(sq(EUC,T))) for T in S[0].values()))
def right(Q): # the marked edge is the unique longest edge in all 36 positions
    for name,T,k in pos.values():
        L = sq(Q,T)
        if any(L[j] >= L[k] for j in range(6) if j != k): return False
    return True
def posdef(Q):
    a1,a2,a3,x,y,z = Q; return a1>0 and a1*a2>x*x and a1*a2*a3+2*x*y*z-a1*z*z-a2*y*y-a3*x*x>0
cnt = [0,0]; r = lambda w: F(random.randint(-10**4,10**4),10**4)*w
while min(cnt) < 2000:
    Q = (1+r(h),1+r(h),1+r(h),r(F(1,3)),r(F(1,3)),r(F(1,3))); c = in_cone(Q)
    if c and not posdef(Q): raise SystemExit('cone element not positive definite')
    if cnt[1-c] >= 2000: continue
    assert c == right(Q); cnt[1-c] += 1
print('4000 random forms: (1),(2) hold exactly when the marked edge is the unique longest edge in all 36 positions')
hist = {}
for _ in range(60):
    while True:
        Q = (1+r(h),1+r(h),1+r(h),r(F(1,4)),r(F(1,4)),r(F(1,4)))
        if in_cone(Q): break
    S,t = leb(Q, random.choice((P,Qp,H))(random.choice(FRAMES))); assert t == 0; hist[len(S)] = hist.get(len(S),0)+1
print('60 random forms in the cone, number of classes: times ', hist)
Q = (20,21,23,1,2,-1); S = leb(Q,H(E)); print('q =', Q, 'in cone:', in_cone(Q), 'classes:', len(S[0]), 'ties:', S[1]); assert len(S[0]) == 36 and in_cone(Q)
# S = ABCD with A = -e3, B = e3, C = -e1-e2, D = e1-e2 (e2 points from the middle of CD to the middle of AB)
def som(Q): T = [mul(-1,E[2]), E[2], (-1,-1,0), (1,-1,0)]; L = sq(Q,T); return T, L[0] == max(L)
hist = {}; w = F(1,10)
for _ in range(60):
    Q = (1+r(w),1+r(w),1+r(w),r(w/2),r(w/2),r(w/2)); T, ok = som(Q)
    if ok and in_cone(Q): S = leb(Q,T); hist[len(S[0])] = hist.get(len(S[0]),0)+1
print('near the Sommerville tetrahedron, number of classes: times ', hist)
S = leb(EUC, som(EUC)[0]); print('Sommerville tetrahedron:', len(S[0]), 'classes')
# Corollary 4: conditions on the squared edges (A,F opposite; o the other four)
def from_edges(A, F_, o): # o[s,t] = |s e1 + e2 + t e3|^2 with |2e1|^2 = F_, |2e3|^2 = A
    b12 = (o[1,1]+o[1,-1]-o[-1,1]-o[-1,-1])/8; b23 = (o[1,1]+o[-1,1]-o[1,-1]-o[-1,-1])/8; b13 = (o[1,1]+o[-1,-1]-o[1,-1]-o[-1,1])/8
    return (F_/4, (sum(o.values())-A-F_)/4, A/4, b12, b13, b23)
def edge_test(A, F_, o): v = sorted(o.values()); return min(A,F_) > v[3] and A+F_ < v[0]+v[1]+v[2] and v[3] <= 2*v[0]
n = 0; hist = {}
while n < 1500:
    o = {(s,t): F(random.randint(500,1000),1000) for s in (1,-1) for t in (1,-1)}; A, F_ = (F(random.randint(700,1600),1000) for _ in 'AF')
    if not edge_test(A,F_,o): continue
    Q = from_edges(A,F_,o); assert in_cone(Q) and posdef(Q); n += 1
    if n % 50 == 0: T = som(Q)[0] if A >= F_ else [mul(2,E[0]),O,add(E[0],E[1],E[2]),add(E[0],E[1],mul(-1,E[2]))]; S = leb(Q,T); assert S[1] == 0 or A == F_; hist[len(S[0])] = hist.get(len(S[0]),0)+1
print('1500 random sets of edges with the conditions of Corollary 4 lie in the cone; numbers of classes of 30 of them: ', hist)
o = {(1,1):F(19,10),(1,-1):F(19,10),(-1,1):F(19,10),(-1,-1):F(1)}; A, F_ = F(28,10), F(195,100); assert edge_test(A,F_,o)
S = leb(from_edges(A,F_,o), som(from_edges(A,F_,o))[0]); print('squared edges 2.8, 1.95; 1.9, 1.9, 1.9, 1:', len(S[0]), 'classes, ties', S[1])
