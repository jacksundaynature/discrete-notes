"""Checks the certificates of Theorems 1 and 2 (method 1: Python, relations up to the symmetry S_6)."""
import json, os, sys
from relations import *
HERE = os.path.dirname(os.path.abspath(__file__))

def join_contains(A, B, target):
    """is target contained in join(A, B)?  (row by row, stopping as soon as a row is covered)"""
    pairs = [(A[IX[x, A0]], B[IX[y, A0]]) for x in NB for y in NB if x != y]
    for l in range(N):
        need = target[l]
        for a, b in pairs:
            if not need:
                break
            for i in bits(a[l]):
                need &= ~b[REV[i]]
        if need:
            return False
    return True

def check(name, one_leaf, with_u):
    c = json.load(open(os.path.join(HERE, name + '.json')))
    assert c['one_leaf'] == one_leaf
    F = c['family']
    assert all(n.count('.') >= 2 for n in F)
    rel = {n: relation(parse(n)) for n in one_leaf + F}
    ex = {n: expand(m) for n, m in rel.items()}
    for n, s in zip(F, c['sizes']):
        assert size(rel[n]) == s > 0
    names = one_leaf + F
    for i, a in enumerate(names):
        for j, b in enumerate(names):
            assert join_contains(ex[a], ex[b], rel[F[c['join'][i][j]]])
    if with_u:
        for i, a in enumerate(F):
            assert contains(sub_root(ex[a]), rel[F[c['sub_root'][i]]])
    for a in F:
        for b in F:
            assert compatible(rel[a], ex[b])
    for a in F:
        for b in F:
            assert a == b or not contains(rel[a], rel[b])
    print(f"{name}: {len(one_leaf)} one-leaf relations, family of {len(F)}; {len(names)**2} joins"
          + (f", {len(F)} subdivisions" if with_u else "") + f" and {len(F)**2} closing pairs hold; no relation of the family contains another")
    if not with_u:
        for i, (n, s) in enumerate(zip(F, c['sizes'])):
            print(f"  {i+1:2d} {n:18s} size {s}")
        print('  joins that contain the relation of (..):', sum(r.count(0) for r in c['join']))
        print('  join table (row: left piece, column: right piece, 0 = leaf):')
        for i, r in enumerate(c['join']):
            print('  %2d |' % i, ' '.join('%2d' % (x + 1) for x in r))

if sys.argv[1] == '1':
    check('certificate1', ['.'], False)
else:
    check('certificate2', ['u' * r + 'c' * s + '.' for r in range(3) for s in range(3)], True)
