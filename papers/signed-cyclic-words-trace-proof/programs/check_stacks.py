"""Lemma 2.1. For all entries with small excess: if |sigma|<l, the stack at the cut becomes periodic and the outputs are the final word
of the rule (1) itself; otherwise no periodic stack whose outputs have both signs is reached from the empty stack."""
import itertools
from collections import Counter
from stack import token

sg = lambda x: (x > 0) - (x < 0)


def final(a):
    l, n = len(a), 0
    while max(map(abs, a)) > 1:
        a = [a[i] + sg(a[(i + 1) % l]) - sg(a[i]) for i in range(l)]
        n += 1
    return tuple(a[(i - n) % l] for i in range(l))


if __name__ == '__main__':
    for l, B in ((2, 4), (3, 3), (4, 2), (5, 1), (6, 1)):
        R = Counter()
        for s in itertools.product((1, -1), repeat=l):
            for e in itertools.product(range(B + 1), repeat=l):
                word = [a * (1 + 2 * b) for a, b in zip(s, e)]
                v, found = (), None
                for _ in range(3 * l + 4 * sum(e) + 4):
                    v0, out = v, []
                    for x in range(l):
                        v, a = token(v, s[x])
                        out.append(a)
                        v = (s[x],) * e[x] + v
                    if v == v0:
                        found = tuple(out)
                        break
                    if len(v) > 60:
                        break
                if abs(sum(word)) < l:
                    R['|sigma|<l', found == final(word)] += 1
                else:
                    R['|sigma|>=l', found is None or len(set(found)) == 1] += 1
        print('length', l, 'excess <=', B, dict(sorted(R.items())))
