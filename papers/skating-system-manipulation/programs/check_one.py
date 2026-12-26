"""One manipulator: matching algorithm against all m! ballots. usage: check_one.py"""
import itertools, random, sys
from sks import winners, manipulate
P = {m: list(itertools.permutations(range(m))) for m in range(1, 6)}
def brute(m, V, w, w0):
    U, N = set(), set()
    for b in P[m]:
        W = winners(m, list(V)+[b], None if w is None else list(w)+[w0]); N |= set(W)
        if len(W) == 1: U.add(W[0])
    return U, N
def compare(m, V, w=None, w0=1):
    global inst, yes
    U, N = brute(m, V, w, w0)
    for a in range(m):
        for uq, truth in ((True, a in U), (False, a in N)):
            for T in (None, [1]):
                x = manipulate(m, V, a, w, w0, uq, T); assert (x is not None) == truth, (m, V, w, w0, a, uq, T)
                if x is not None:
                    W = winners(m, list(V)+[x], None if w is None else list(w)+[w0]); assert W == [a] if uq else a in W
            inst += 1; yes += truth
for m, top in ((1, 6), (2, 8), (3, 6), (4, 3), (5, 1)):
    inst = yes = k = 0
    for n in range(top+1):
        for V in itertools.combinations_with_replacement(P[m], n): compare(m, V); k += 1
    print('m=%d, 0..%d other voters: %d profiles, %d instances (both winner models), %d yes; no disagreement' % (m, top, k, inst, yes), flush=True)
R = random.Random(111)
for name, m, cnt, weighted in (('random', 4, 1500, False), ('random', 5, 400, False), ('random weighted', 4, 1500, True), ('random weighted', 5, 300, True)):
    inst = yes = 0
    for _ in range(cnt):
        n = R.randint(1, 9); near = R.random() < .5; pool = R.sample(P[m], min(3, n)) if near else P[m]
        V = [R.choice(pool) for _ in range(n)]; compare(m, V, [R.randint(0, 5) for _ in V] if weighted else None, R.randint(1, 5) if weighted else 1)
    print('%s m=%d: %d profiles, %d instances, %d yes; no disagreement' % (name, m, cnt, inst, yes), flush=True)
# control: dropping the condition on stages before t must be noticed
import sks, inspect
src = inspect.getsource(sks.manipulate).replace('(S(c, p, t-1) < Q) and ', ''); ns = dict(vars(sks)); exec(src, ns); bad = 0
for V in itertools.chain.from_iterable(itertools.combinations_with_replacement(P[4], n) for n in range(4)):
    U, _ = brute(4, V, None, 1)
    bad += any((ns['manipulate'](4, V, a) is not None) != (a in U) for a in range(4))
print('control (condition for earlier stages dropped), m=4: %d profiles with a wrong answer' % bad); assert bad
