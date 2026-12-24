"""Independent exact checker: full 32-dimensional transfer, integer numerators."""
import copy
import json
from pathlib import Path

SOURCE = Path(__file__).resolve().parent / 'p32.json'

def check(c):
    w = c['w']
    assert w == '11000110110001001110010001101110'
    n, d, scale = c['num'], c['den'], c['scale']
    assert all(type(z) is int for z in (n, d, scale)) and n > d > 0 and scale > 0
    p = len(w)
    vertices = {}
    for a in range(2):
        positions = [r for r in range(p) if w[r] == str(a)]
        assert c['V'][a]
        assert any(all(z > 0 for z in v) for v in c['V'][a])
        for j, v in enumerate(c['V'][a]):
            assert len(v) == len(positions) and all(type(z) is int and z >= 0 for z in v)
            full = [0] * p
            for r, z in zip(positions, v):
                full[r] = z
            vertices[a, j] = full
    denominator = n**p - d**p
    transfer = [[d**(1 + (r-s-1) % p) * n**(p-1-(r-s-1) % p)
                 for s in range(p)] for r in range(p)]
    required = {(a, j, b) for a, j in vertices for b in range(2)}
    seen = set()
    coordinate_checks = 0
    for a, j, b, weights in c['comb']:
        key = (a, j, b)
        assert key in required and key not in seen, ('unexpected/duplicate', key)
        seen.add(key)
        assert all(type(q) is int and q >= 0 and (b, k) in vertices for k, q in weights)
        assert sum(q for k, q in weights) <= scale
        rhs = [sum(q * vertices[b, k][r] for k, q in weights) * denominator for r in range(p)]
        source = vertices[a, j]
        for r in range(p):
            lhs = scale * sum(transfer[r][s] * source[s] for s in range(p)) if w[r] == str(b) else 0
            assert lhs <= rhs[r], ('coordinate inequality', key, r)
            coordinate_checks += 1
    assert seen == required, ('missing edges', len(required-seen))
    return len(vertices), len(seen), coordinate_checks

if __name__ == '__main__':
    c = json.loads(SOURCE.read_text())
    print('ORIGINAL PASS', check(c))
    controls = {}
    z = copy.deepcopy(c); z['num'] = 150000; controls['bound=1.5'] = z
    z = copy.deepcopy(c); z['comb'].pop(); controls['missing_edge'] = z
    z = copy.deepcopy(c); z['comb'][0][3] = []; controls['zero_rhs'] = z
    z = copy.deepcopy(c); z['comb'][0][3][0][1] = -1; controls['negative_weight'] = z
    z = copy.deepcopy(c); z['V'][0][0][0] *= 2; controls['changed_vertex'] = z
    z = copy.deepcopy(c); z['w'] = '0' + z['w'][1:]; controls['changed_word'] = z
    for label, broken in controls.items():
        try:
            check(broken)
        except (AssertionError, IndexError, KeyError) as e:
            print('CONTROL REJECTED', label, str(e)[:140])
        else:
            raise RuntimeError('Accepted broken control: ' + label)
