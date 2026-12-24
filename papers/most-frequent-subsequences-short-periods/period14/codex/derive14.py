"""Derive spectral polynomial data directly from the displayed transfer matrix."""
import json
from pathlib import Path
import sympy as s

t, z = s.symbols('t z')
w = '00011001110011'
cycles = ['001011', '001101']
p = len(w)
H = {a: s.Matrix([[t**int(r <= c) if w[r] == a else 0
                   for c in range(p)] for r in range(p)]) for a in '01'}
runs = [[3, 4], [7, 8, 9], [12, 13]]
D = s.zeros(p, 3)
for j, run in enumerate(runs):
    for r in run:
        D[r, j] = 1

def product(u):
    P = s.eye(p)
    for a in u:
        P = (H[a] * P).applyfunc(s.expand)
    return P

def coefficients(expr):
    return [int(x) for x in reversed(s.Poly(s.expand(expr), t).all_coeffs())]

records, chars = [], []
for v in cycles:
    trailing = len(v) - len(v.rstrip('1'))
    P = product(v)
    prefix = product(v[:len(v)-trailing+1])
    R = prefix.extract([run[0] for run in runs], range(p))
    B = (H['1']**(trailing-1) * D).applyfunc(s.expand)
    assert P == (B * R).applyfunc(s.expand)
    Q = (R * B).applyfunc(s.expand)
    K = (1-t)**len(v) * s.eye(3) - Q
    determinant = s.factor(K.det())
    char = s.Poly(((1-t)**len(v)*z*s.eye(3)-Q).det().expand(), z)
    chars.append(char)
    print(v, 'determinant:', determinant, flush=True)
    adj = K.adjugate().applyfunc(s.expand)
    right = B * adj[:, 0]
    left = adj[0, :] * R
    records.append({'word': v, 'det': coefficients(determinant),
                    'right': [coefficients(x) for x in right],
                    'left': [coefficients(x) for x in left]})
assert chars[0] == chars[1]
print('Complete reduced characteristic polynomials coincide exactly.', flush=True)
Path('spectral14.json').write_text(json.dumps(records))
