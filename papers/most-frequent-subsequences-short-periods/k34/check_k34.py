"""Independent full-coordinate integer verification of the k=3,4 bounds."""
import copy
import hashlib
import json
from pathlib import Path

BASE = Path(__file__).resolve().parent

def check(c):
    word = c['w']
    numerator, denominator, scale = c['num'], c['den'], c['scale']
    assert all(type(v) is int for v in (numerator, denominator, scale))
    assert numerator > denominator > 0 and scale > 0
    p, k = len(word), len(c['V'])
    assert set(word) == set(map(str, range(k)))
    vertices = {}
    for letter, group in enumerate(c['V']):
        positions = [i for i, a in enumerate(word) if a == str(letter)]
        assert any(len(v) == len(positions) and all(t > 0 for t in v) for v in group)
        for index, v in enumerate(group):
            assert len(v) == len(positions)
            assert all(type(t) is int and t >= 0 for t in v)
            full = [0] * p
            for position, t in zip(positions, v):
                full[position] = t
            vertices[letter, index] = full
    common = numerator ** p - denominator ** p
    transfer = [[denominator ** (1 + (r-s-1) % p) * numerator ** (p-1-(r-s-1) % p)
                 for s in range(p)] for r in range(p)]
    needed = {(a, i, b) for a, i in vertices for b in range(k)}
    seen = set()
    for a, i, b, weights in c['comb']:
        key = (a, i, b)
        assert key in needed and key not in seen
        seen.add(key)
        assert all(type(q) is int and q >= 0 and (b, j) in vertices for j, q in weights)
        assert sum(q for j, q in weights) <= scale
        for r in range(p):
            left = scale * sum(transfer[r][s] * vertices[a, i][s] for s in range(p)) if word[r] == str(b) else 0
            right = common * sum(q * vertices[b, j][r] for j, q in weights)
            assert left <= right, ('inequality', key, r)
    assert seen == needed
    return len(vertices), len(seen), p * len(seen)

for name in ('k3p18', 'k4p16', 'k3p3'):
    path = BASE / (name + '.json')
    c = json.loads(path.read_text())
    print(name, 'PASS', check(c), 'bound', (c['num'], c['den']), 'sha256', hashlib.sha256(path.read_bytes()).hexdigest(), flush=True)
    controls = []
    d = copy.deepcopy(c); d['num'] = {'k3p18':137100,'k4p16':129000,'k3p3':146000}[name]; controls.append(('lower_bound',d))
    d = copy.deepcopy(c); d['comb'].pop(); controls.append(('missing_edge',d))
    d = copy.deepcopy(c); d['comb'][0][3] = []; controls.append(('zero_rhs',d))
    d = copy.deepcopy(c); d['comb'][0][3][0][1] = -1; controls.append(('negative_weight',d))
    for label, broken in controls:
        try:
            check(broken)
        except (AssertionError, KeyError, IndexError):
            print(name, 'REJECTED', label, flush=True)
        else:
            raise AssertionError(('accepted control',name,label))
