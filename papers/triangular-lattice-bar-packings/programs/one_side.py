"""Checks for Section 8 (integers and fractions only).
1. The bars of the construction are disjoint, block every window of R_k and have deficiency D_k (k <= 60). Control: leave out one bar.
2. Lemma 11 on random sets of bars.  3. Lemmas 12-14 on random sets of labels (for Lemma 14 the stronger bound 12 F_{n+1}).
4. Closed form of D_k.  5. The bound of Theorem 1(d) against Theorem 1(a) and Theorem 6 with the certificate of 57 windows only;
   the comparison in the text, with all certificates, is in windows_m4.py."""
import random
from fractions import Fraction as Q
F = [0, 1]
while len(F) < 60: F.append(F[-1]+F[-2])
V = {1: (1, 0), 2: (0, 1), 3: (1, 1)}
def D(k): return (k-1)+sum(k+1-f for f in F[3:] if f <= k)
def two(U, W, t): return any(u <= t and w <= t and u+w >= t+1 for u in U for w in W)
def rowok(U, W, t, k): return two(U, W, t) or any(u+w == t+k+1 for u in U for w in W)
def cells(k, bars):
    S = set()
    for d, x, y in bars:
        for j in range(k):
            z = (x+j*V[d][0], y+j*V[d][1])
            if z in S: return None
            S.add(z)
    return S
def first(k, S):
    A = {}
    for x in range(k):
        for typ in (0, 1):
            for t in range(1, k):
                if (x+typ*t, t) in S: A[typ, k-x if typ else x+1] = t; break
    return A
def blocked(k, S): return all(any((x+j, t) in S for j in range(k)) for t in range(1, k) for x in range(t+1))
def bars(k): return [(3, k-1, f-1) if i % 2 == 0 else (2, f-2, f-1) for i, f in enumerate(f for f in F[3:] if f <= k)]
bad = ctl = tot = 0
for k in range(2, 61):
    B = bars(k); S = cells(k, B); ok = S is not None and not any(y == 0 for x, y in S)
    bad += not (ok and blocked(k, S) and sum(k-s for s in first(k, S).values()) == D(k))
    for i in range(len(B)): tot += 1; ctl += not blocked(k, cells(k, B[:i]+B[i+1:]))
print('construction: k 2 to 60 wrong %d, removed bars detected %d of %d' % (bad, ctl, tot))
rng = random.Random(3); n = bad = 0
for _ in range(4000):
    k = rng.randint(2, 9); B0 = {(x, 0) for x in range(k)}; S = set()
    for _ in range(rng.randint(1, 14)):
        d = rng.choice((1, 2, 3)); x, y = rng.randint(-k, 2*k), rng.randint(1-k, k-1)
        C = {(x+j*V[d][0], y+j*V[d][1]) for j in range(k)}
        if not C & (S | B0): S |= C
    A = first(k, S)
    for t in range(1, k):
        g = all(any((x+j, t) in S for j in range(k)) for x in range(t+1))
        U, W = ({a for (ty, a), s in A.items() if ty == z and s <= t} for z in (0, 1)); n += g; bad += g and not rowok(U, W, t, k)
print('lemma 11: blocked rows %d wrong %d' % (n, bad))
n = b = c = d = 0
for _ in range(60000):
    k = rng.randint(4, 120); U, W = set(), set(); N = rng.randint(2, 11); reach = 0
    while len(U)+len(W) < N:
        t = reach+1
        if t >= k: break
        q = rng.random()
        if q < .35 and W: U.add(rng.choice([t, k, max(1, min(k, t+k+1-rng.choice(sorted(W))))]))
        elif q < .7 and U: W.add(rng.choice([t, k, max(1, min(k, t+k+1-rng.choice(sorted(U))))]))
        elif q < .85: a = rng.randint(t+1, k) if t < k else k; U.add(a); W.add(max(1, min(k, t+k+1-a)))
        else: (U if rng.random() < .5 else W).add(rng.randint(1, k))
        while reach+1 < k and rowok(U, W, reach+1, k): reach += 1
    m = len(U)+len(W)
    for t in {reach, min(reach, k//2)}:
        if t < 1: continue
        n += 1; b += t+1 > (1+m*m//4)*F[m+1]; e = [0]+sorted([u for u in U if u <= t]+[w for w in W if w <= t])+[t+1]
        for j in range(len(e)-1):
            mj = sum(not two(U, W, s) for s in range(max(1, e[j]), e[j+1])); c += e[j+1] > (1+mj if j == 0 else e[j]+e[j-1]+mj)
        if 2*t <= k: d += t+1 > 12*F[m+1]
print('lemmas 12 to 14: label sets %d wrong %d %d %d' % (n, c, b, d))
bad = 0
for k in range(2, 3000):
    I = max(i for i in range(3, 40) if F[i] <= k); bad += D(k) != (I-1)*(k+1)-F[I+2]+1
print('closed form: k 2 to 2999 wrong %d' % bad)
def a(k): return Q(3*k, 2*k*k+1)
def six(k): q = (k+1)//2; return Q(210*k, 510*q*q+187*(2*q+k-1))
def new(k): return Q(3*k, 2*k*k+2*k-1-D(k))
assert all(six(k) == Q(420*k, 255*k*k+748*k-374) for k in range(2, 100, 2))
G = [k for k in range(10, 61) if new(k) > max(a(k), six(k))]
print('comparison with the certificate of 57 windows only: larger for 10 to 55, 57, 59:', G == list(range(10, 56))+[57, 59])
for k in (10, 20, 30, 40, 50, 60): print('57 windows only, k %d:' % k, *['%.4f' % float(k*z) for z in (a(k), six(k), new(k), Q(2*k, k*k+1))])
