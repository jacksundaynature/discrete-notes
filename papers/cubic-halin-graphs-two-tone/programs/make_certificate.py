"""Finds the families of Theorems 1 and 2 by closing up, and writes certificate1.json, certificate2.json.
Not part of the proof: only the files that it writes are used by the checkers."""
import json, os
from relations import *
HERE = os.path.dirname(os.path.abspath(__file__))

def close(start, with_u):
    base = {n: (relation(parse(n)),) for n in start}
    base = {n: (v[0], expand(v[0])) for n, v in base.items()}
    fam, done = {}, set()
    def add(n, m):
        if any(contains(m, v[0]) for v in fam.values()):
            return 0
        for k in [k for k, v in fam.items() if contains(v[0], m)]:
            del fam[k]
        fam[n] = (m, expand(m))
        return 1
    new = 1
    while new:
        new = 0
        names = list(base) + list(fam)
        for a in names:
            for b in names:
                if (a in base or a in fam) and (b in base or b in fam) and (a, b) not in done:
                    done.add((a, b))
                    A, B = (base.get(z) or fam[z] for z in (a, b))
                    new += add('(' + a + b + ')', join(A[1], B[1]))
        if with_u:
            for a in list(fam):
                if a in fam and a not in done:
                    done.add(a)
                    new += add('u' + a, sub_root(fam[a][1]))
    key = lambda n: (n.count('.'), len(n), n)
    F = sorted(fam, key=key)
    allv = {**base, **fam}
    names = start + F
    first = lambda m: next(i for i, n in enumerate(F) if contains(m, fam[n][0]))
    cert = {'one_leaf': start, 'family': F, 'sizes': [size(fam[n][0]) for n in F],
            'join': [[first(join(allv[a][1], allv[b][1])) for b in names] for a in names]}
    if with_u:
        cert['sub_root'] = [first(sub_root(fam[a][1])) for a in F]
    return cert

for name, start, u in (('certificate1', ['.'], False),
                       ('certificate2', ['u' * r + 'c' * s + '.' for r in range(3) for s in range(3)], True)):
    c = close(start, u)
    print(name, 'one-leaf', len(c['one_leaf']), 'family', len(c['family']), 'max leaves', max(n.count('.') for n in c['family']))
    with open(os.path.join(HERE, name + '.json'), 'w') as f:
        f.write('{\n' + ',\n'.join(json.dumps(k) + ': ' + json.dumps(v) for k, v in c.items()) + '\n}\n')
