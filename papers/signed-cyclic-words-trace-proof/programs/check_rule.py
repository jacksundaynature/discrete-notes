"""Theorem C from the definition in Section 4: all entries (s_i,e_i), 1<=i<=2m, with all sign sequences and 0<=e_i<=d+1, are run through the places.
The part with u^m z^b of U_p z^d is compared with p^(b+m) c_m(d); only the signs (-+)^m may occur; the permutations are all different and
have the statistic J_-. Control: p^b in place of p^(b+m)."""
import itertools
from collections import Counter
from check_perm import Dop, words, pat, perm


def flow(k, d):
    "minus signs of the last tokens go through the places k; None if a place is good; also the numbers k_N"
    f, ks = [-1] * (d + 1 - len(k)), []
    for s, e in reversed(k):
        g, c = [s], e
        for x in f:
            if x == -s and c:
                g.append(s)
                c -= 1
            else:
                g.append(x)
        if s == -1 and all(x == -1 for x in g):
            return None
        f = g
        ks.append(f[:-1].count(-1))
    return f, ks


for m, b in ((1, 0), (1, 1), (1, 2), (1, 3), (1, 4), (2, 0), (2, 1), (2, 2)):
    d = b + 2 * m
    G, seen, perms, stat = Counter(), set(), [], True
    for s in itertools.product((1, -1), repeat=2 * m):
        if sum(x != y for x, y in zip((1,) + s, s + (-1,))) != 2 * m + 1:
            continue
        for e in itertools.product(range(d + 2), repeat=2 * m):
            r = flow(list(zip(s, e)), d)
            if r is None or r[0][-1] != -1:
                continue
            seen.add(s)
            jm = sum(x for x, y in zip(e, s) if y == -1)
            G[r[1][-1] + sum(e) - jm, jm] += 1
            x = perm(tuple(range(b)) + tuple(r[1]))
            perms.append(x)
            stat &= pat(x, b) == jm
    c = Dop(m, d)
    want = lambda k: Counter({(k + a, a): v for a, v in c.items()})
    print('m', m, 'b', b, 'entries', sum(G.values()), G == want(b + m), 'signs', seen == {(-1, 1) * m},
          'bijection', sorted(perms) == sorted(words(b, m)), 'statistic', stat, 'control', G == want(b))
