"""Exact checks for Proposition 4 (algorithm), Proposition 5 (a global PAV maximiser
outside wCore) and Section 6 (weights 0,1,2). Standard library only."""
import itertools, random
from fractions import Fraction as Fr
from math import comb, lcm

H = [Fr(0)]
for v in range(1, 200): H.append(H[-1] + Fr(1, v))

def sats(E, n, o): return [sum(E[r][c] >> i & 1 for r, c in enumerate(o)) for i in range(n)]

def core_violated(E, n, o):
    l = len(E); u = sats(E, n, o)
    vec = [[[m >> i & 1 for i in range(n)] for m in c] for c in E]
    good = []                                   # for each R: sets of voters that can all gain
    for R in range(1 << l):
        rs = [r for r in range(l) if R >> r & 1]
        good.append({sum(1 << i for i in range(n) if sum(vec[r][c][i] for r, c in zip(rs, p)) > u[i])
                     for p in itertools.product(*[range(len(E[r])) for r in rs])})
    for S in range(1, 1 << n):
        for T in range(1 << l):
            k = bin(S).count("1") * bin(T).count("1") // n
            if all(any(S & ~g == 0 for g in good[R]) for R in range(1 << l)
                   if R & ~T == 0 and bin(R).count("1") == k):
                return True
    return False

def algorithm(E, n, o):
    """Section 4: PAV improvements, else a neutral change lowering the least satisfaction"""
    o = list(o); steps = 0
    while True:
        u = sats(E, n, o); val = sum(H[x] for x in u); best = None
        for r in range(len(E)):
            for c in range(len(E[r])):
                w = sats(E, n, o[:r] + [c] + o[r+1:]); d = sum(H[x] for x in w) - val
                if d > 0: best = (r, c); break
                if d == 0 and min(w) < min(u) and best is None: best = (r, c)
            else: continue
            break
        if best is None: return o, steps
        o[best[0]] = best[1]; steps += 1

def prop4():
    rng = random.Random(99); most = 0
    for _ in range(600):
        n = rng.randint(2, 5); l = rng.randint(1, 4); p = rng.choice([.25, .4, .6])
        E = [[sum(1 << i for i in range(n) if rng.random() < p) for _ in range(rng.randint(1, 4))] for _ in range(l)]
        o, st = algorithm(E, n, [rng.randrange(len(c)) for c in E])
        assert not core_violated(E, n, o)
        assert st <= (l + 1) * (n * H[l] * lcm(*range(1, l + 1)) + 1); most = max(most, st)
    stable = notcore = 0
    for _ in range(150):                        # every stable outcome provides Core
        n = rng.randint(2, 4); l = rng.randint(1, 4)
        E = [[sum(1 << i for i in range(n) if rng.random() < .5) for _ in range(rng.randint(1, 3))] for _ in range(l)]
        for o in itertools.product(*[range(len(x)) for x in E]):
            if algorithm(E, n, o)[1] == 0: stable += 1; assert not core_violated(E, n, o)
            else: notcore += core_violated(E, n, o)
    assert notcore
    print("Theorem 1: 150 elections,", stable, "stable outcomes, all in Core;", notcore, "of the others are not")
    E = [[1, 6], [2, 5], [4, 3], [8, 3, 5, 6]]
    assert core_violated(E, 4, [0] * 4) and not core_violated(E, 4, algorithm(E, 4, [0] * 4)[0])
    print("Prop 4: 600 elections, Core always reached; most steps", most)

def pav_family(t):
    """rounds 0..t-1, S = 0..t-1, b outsiders. Round r: o_r = {r} + outsiders, or any V in S\\{r}, |V| = 2t/3.
    Returns the largest upper bound of PAV(outcome) - PAV(o) over outcomes with j >= 1 changed rounds."""
    b = t * t // 3 - t; q = t // 3
    def bar(num, den):                          # t-voter concave bound: total num/den spread evenly
        x = Fr(num, den); f = x.numerator // x.denominator
        return H[f] + (x - f) * Fr(1, f + 1)
    loss = lambda j: b * (H[t] - H[t - j])
    res = {1: 2 * q * Fr(1, 2) - 1 - loss(1)}
    best = None                                 # j = 2: exact maximum over all types of pairs (V, V')
    for a in range(2):                          # is r' in V ?
        for a2 in range(2):                     # is r in V' ?
            for both in range(max(0, (2*q - a) + (2*q - a2) - (t - 2)), min(2*q - a, 2*q - a2) + 1):
                one = (2*q - a) + (2*q - a2) - 2 * both
                if both + one > t - 2: continue
                g = sum(H[x] - 1 for x in (a, a2)) + both * (H[3] - 1) + one * (H[2] - 1)
                best = g - loss(2) if best is None else max(best, g - loss(2))
    res[2] = best
    for j in range(3, t + 1):
        res[j] = t * (bar(t - j + 2 * q * j, t) - 1) - loss(j)
    return res

def prop5():
    t = 15; n = 75; res = pav_family(t)
    assert res[1] == 0 and res[2] == Fr(-5, 42) and all(res[j] < 0 for j in range(3, 16))
    assert pav_family(12)[2] > 0                # control: the same family with t = 12 is not PAV-optimal
    k = t * t // n; assert k == 3 and t * t % n == 0
    for R in itertools.combinations(range(t), k):   # every R is blocked by S
        rest = [i for i in range(t) if i not in R]
        P = [{r, *rest[4*j:4*j+4]} for j, r in enumerate(R)]
        V = [set(range(t)) - p for p in P]
        assert all(len(v) == 10 and r not in v for v, r in zip(V, R))
        assert all(sum(i in v for v in V) == 2 for i in range(t))
    print("Prop 5: changes with 1, 2, 3 rounds:", res[1], res[2], "<=", res[3], "; all", comb(15, 3), "sets R blocked")

def weights():
    W = [[2, 0, 1], [1, 2, 0], [0, 1, 2]]       # W[candidate][voter]: a, b, c
    val = lambda i, c: W[c % 3][i % 3] if i // 3 == c // 3 else 0
    def empty(val):
        for o in itertools.product(range(6), repeat=3):
            u = [sum(val(i, c) for c in o) for i in range(6)]
            bad = False
            for s in range(1, 7):
                k = 3 * s // 6
                bad |= any(any(all(sum(val(i, c) for c in p) > u[i] for i in S)
                               for p in itertools.product(range(6), repeat=k))
                           for S in itertools.combinations(range(6), s))
                if bad: break
            if not bad: return False
        return True
    assert empty(val)
    assert not empty(lambda i, c: min(val(i, c), 1))   # control: approvals instead of weights
    print("Weights 0,1,2: no outcome provides wCore (216 outcomes); with 0/1 weights one does")

prop4(); prop5(); weights(); print("ALL CHECKS PASSED")
