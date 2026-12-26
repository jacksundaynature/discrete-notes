"""Exact checks of the temporal Core theorem, from the definitions. Standard library only.
Election: E[r] = list of candidates of round r, each a bitmask of the voters approving it.
An outcome is a list of candidate indices."""
import itertools, random, sys
from fractions import Fraction as Fr

def sat(E, i, rounds, pick):
    return sum(1 for r, c in zip(rounds, pick) if E[r][c] >> i & 1)

# checker A: literal quantifiers
def violation_A(E, n, o, mode="core"):
    l = len(E); u = [sat(E, i, range(l), o) for i in range(n)]
    for s in range(1, n + 1):
        for S in itertools.combinations(range(n), s):
            Ts = ([T for t in range(l + 1) for T in itertools.combinations(range(l), t)]
                  if mode != "wcore" else [tuple(range(l))])
            for T in Ts:
                k = len(T) * s // n
                if mode == "nonint" and len(T) * s % n == 0: continue
                def beaten(R):
                    return any(all(sat(E, i, R, p) > u[i] for i in S)
                               for p in itertools.product(*[range(len(E[r])) for r in R]))
                Rs = itertools.combinations(T, k)
                if (any(map(beaten, Rs)) if mode == "score" else all(map(beaten, Rs))):
                    return S, T
    return None

# checker B: for each R the set of reachable satisfaction vectors, computed by DP
def violation_B(E, n, o, mode="core"):
    l = len(E)
    vec = [[tuple(m >> i & 1 for i in range(n)) for m in E[r]] for r in range(l)]
    u = [sum(vec[r][o[r]][i] for r in range(l)) for i in range(n)]
    blocked = {}                       # R -> family of maximal-gain voter sets
    reach = {0: {tuple([0] * n)}}
    for R in range(1, 1 << l):
        r = R.bit_length() - 1
        reach[R] = {tuple(a + b for a, b in zip(v, w)) for v in reach[R ^ (1 << r)] for w in vec[r]}
    for R in range(1 << l):
        blocked[R] = {sum(1 << i for i in range(n) if v[i] > u[i]) for v in reach[R]}
    for S in range(1, 1 << n):
        bad = {R for R in blocked if any(S & ~g == 0 for g in blocked[R])}
        for T in (range(1 << l) if mode != "wcore" else [(1 << l) - 1]):
            k = bin(T).count("1") * bin(S).count("1") // n
            if mode == "nonint" and bin(T).count("1") * bin(S).count("1") % n == 0: continue
            Rs = [R for R in range(1 << l) if R & ~T == 0 and bin(R).count("1") == k]
            if (any if mode == "score" else all)(R in bad for R in Rs):
                return S, T
    return None

def local_opt(E, n, o, tie=1, eps=Fr(0)):
    """lexicographic (PAV, g) local search by single-round changes.
    tie=0: PAV only; tie=-1: reversed tie-break; eps>0: only PAV gains >= eps"""
    o = list(o); l = len(E); K = n + 1
    while True:
        u = [sat(E, i, range(l), o) for i in range(n)]
        for r in range(l):
            old = E[r][o[r]]
            for c, new in enumerate(E[r]):
                d1 = d2 = Fr(0)
                for i in range(n):
                    a, b = old >> i & 1, new >> i & 1
                    if b and not a: d1 += Fr(1, u[i] + 1); d2 -= Fr(1, (u[i] + 1) * K ** (u[i] + 1))
                    if a and not b: d1 -= Fr(1, u[i]); d2 += Fr(1, u[i] * K ** u[i])
                if (d1 >= eps if eps else d1 > 0 or (d1 == 0 and tie * d2 > 0)):
                    o[r] = c; break
            else: continue
            break
        else: return o

def main():
    rng = random.Random(20261226)
    # 1. a PAV-local optimum WITHOUT the tie-break that violates Core
    E = [[0b0001, 0b0110], [0b0010, 0b0101], [0b0100, 0b0011], [0b1000, 0b0011, 0b0101, 0b0110]]
    o = [0, 0, 0, 0]
    assert local_opt(E, 4, o, tie=0) == o
    assert local_opt(E, 4, o, tie=-1) == o      # control: reversed tie-break keeps the bad outcome
    a, b = violation_A(E, 4, o), violation_B(E, 4, o)
    assert a and b
    o2 = local_opt(E, 4, o)
    assert o2 != o and not violation_A(E, 4, o2) and not violation_B(E, 4, o2)
    print("example: PAV-local optimum violates Core with", a, "; after tie-break:", o2, "in Core")
    # 2. random elections
    st = dict(elections=0, rand_out=0, rand_viol=0, score_viol=0, pav_only_viol=0, wcore_rand_viol=0, nonint_rand_viol=0)
    for it in range(int(sys.argv[1]) if len(sys.argv) > 1 else 1500):
        n = rng.randint(2, 5); l = rng.randint(1, 4)
        p = rng.choice([.25, .4, .6])
        E = [[sum(1 << i for i in range(n) if rng.random() < p) for _ in range(rng.randint(1, 4))] for _ in range(l)]
        x = [rng.randrange(len(c)) for c in E]
        for mode in ("core", "wcore", "nonint"):
            va, vb = violation_A(E, n, x, mode), violation_B(E, n, x, mode)
            assert (va is None) == (vb is None)
            st[{"core": "rand_viol", "wcore": "wcore_rand_viol", "nonint": "nonint_rand_viol"}[mode]] += va is not None
        st["rand_out"] += 1
        y = local_opt(E, n, x)
        assert violation_A(E, n, y) is None and violation_B(E, n, y) is None, (E, n, y)
        st["score_viol"] += violation_B(E, n, y, "score") is not None
        st["pav_only_viol"] += violation_B(E, n, local_opt(E, n, x, tie=0)) is not None
        z = local_opt(E, n, x, eps=Fr(1, 2 * l * l))
        assert violation_A(E, n, z, "nonint") is None and violation_B(E, n, z, "nonint") is None
        st["elections"] += 1
    print(st)
    assert st["rand_viol"] and st["wcore_rand_viol"] and st["score_viol"] and st["nonint_rand_viol"]
    print("ALL CHECKS PASSED")
main()
