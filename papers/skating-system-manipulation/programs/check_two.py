"""Two manipulators: exact solver, checked by brute force, then compared with the source problem of the reduction."""
import itertools, random
from sks import winners, tables, perfect
from reduction import counts, profile
def solve(m, V, a, unique=True, k=2):
    """Exact, for any profile: chooses for every candidate its multiset of k positions, every position used k times (such a choice splits into k ballots).
    It uses only that a wins iff a beats every rival in the comparison of the two; no structure of the reduction."""
    s, b = tables(m, V); Q = (len(V)+k)//2+1; multis = list(itertools.combinations_with_replacement(range(1, m+1), k))
    def vec(c, ps): return [(s[c][j]+sum(p <= j for p in ps), -(b[c][j]+sum(p for p in ps if p <= j))) for j in range(1, m+1)]
    for pa in multis:
        va = vec(a, pa); t = next(j for j in range(m) if va[j][0] >= Q)
        opts = {}
        for c in range(m):
            if c != a: opts[c] = [ps for ps in multis for v in [vec(c, ps)] if (t == 0 or v[t-1][0] < Q) and (v[t:] < va[t:] or (not unique and v[t:] == va[t:]))]
        left = [k]*(m+1); left[0] = 0
        for p in pa: left[p] -= 1
        if min(left) < 0: continue
        dead = set(); choice = {a: pa}
        def go(rest):
            if not rest: return True
            key = (tuple(sorted(rest)), tuple(left))
            if key in dead: return False
            fit = {c: [ps for ps in opts[c] if all(left[p] >= ps.count(p) for p in ps)] for c in rest}; c = min(rest, key=lambda x: len(fit[x]))
            for ps in fit[c]:
                for p in ps: left[p] -= 1
                choice[c] = ps
                if go(rest-{c}): return True
                for p in ps: left[p] += 1
            dead.add(key); return False
        if go(frozenset(opts)):
            M = [[0]+[choice[c].count(p) for p in range(1, m+1)] for c in range(m)]; B = profile(M); W = winners(m, list(V)+B)
            assert len(B) == k and (W == [a] if unique else a in W); return B
    return None
def perms(u):
    n = len(u); u = sorted(u)
    return any(sorted(x+y for x, y in zip(range(1, n+1), q)) == u for q in itertools.permutations(range(1, n+1)))
if __name__ == '__main__':
    R = random.Random(111); P = list(itertools.permutations(range(4))); yes = tot = 0; wrong = 0
    for _ in range(250):
        V = [R.choice(P) for _ in range(R.randint(1, 9))]; res = [winners(4, V+[x, y]) for x, y in itertools.combinations_with_replacement(P, 2)]
        for a in range(4):
            for uq in (True, False):
                truth = any(w == [a] if uq else a in w for w in res); assert (solve(4, V, a, uq) is not None) == truth; yes += truth; tot += 1
    print('exact solver against all pairs of ballots, m=4: %d instances, %d yes; no disagreement' % (tot, yes), flush=True)
    for n in range(2, 6):
        U = [u for u in itertools.combinations_with_replacement(range(2, 2*n+1), n) if sum(u) == n*(n+1)]; y = 0
        for u in U:
            truth = perms(u); y += truth; w = list(u); R.shuffle(w)
            for uq in (True, False):
                V = profile(counts(w, uq)); assert len(V) == 4*n*n+6*n
                assert (solve(2*n+1, V, 0, uq) is not None) == truth, (w, uq)
                other = solve(2*n+1, V, 0, not uq) is not None      # control: the profile of one winner model used in the other
                if uq: wrong += other != truth
                else: assert not other
                if n == 2:
                    P5 = list(itertools.permutations(range(5))); D = {}
                    s = any((lambda W: W == [0] if uq else 0 in W)(winners(5, V+[x, z])) for x, z in itertools.combinations(P5, 2) if x[0] == 0 or z[0] == 0 or R.random() < .02); assert s == truth
        print('n=%d: %d sequences, %d are sums of two permutations; reduction correct in both winner models (m=%d, %d other voters)' % (n, len(U), y, 2*n+1, 4*n*n+6*n), flush=True)
    print('control: in the unique-winner profiles the question for co-winners has a different answer in %d cases; in the co-winner profiles a is never the unique winner' % wrong); assert wrong
