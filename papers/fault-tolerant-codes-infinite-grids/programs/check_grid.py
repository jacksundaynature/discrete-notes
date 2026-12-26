# Independent check of the certificates in ../certs (lower bounds) and of periodic codes (upper bounds).
# Uses the definitions by detector reports, not the characterizations used by the search programs.
import json, sys, pathlib
import numpy as np
from fractions import Fraction

def nb(g, v):
    x, y = v
    if g == 'HEX':
        return [(x-1, y), (x+1, y), (x, y+1) if (x+y) % 2 == 0 else (x, y-1)]
    off = {'SQ': [(1,0),(-1,0),(0,1),(0,-1)],
           'TRI': [(1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,-1)],
           'K': [(a,b) for a in (-1,0,1) for b in (-1,0,1) if a or b]}[g]
    return [(x+a, y+b) for a, b in off]

def report(g, p, u, w):
    """value of the detector at w when the intruder is at u (None: no intruder)"""
    if u is None: return 0
    if p == 'IC': return 1 if w == u or w in nb(g, u) else 0
    if p == 'OLD': return 1 if w in nb(g, u) else 0
    return 2 if w == u else (1 if w in nb(g, u) else 0)          # LD

def classes(g, p, u, v):
    """cells where the reports differ: A (v reports 0), B (u reports 0), C (both nonzero)"""
    cells = set()
    for z in (u, v):
        if z is not None: cells |= set(nb(g, z)) | {z}
    A, B, C = [], [], []
    for w in sorted(cells):
        a, b = report(g, p, u, w), report(g, p, v, w)
        if a != b: (C if a and b else A if a else B).append(w)
    return A, B, C

def confusable(f, a, b, c):
    """a, b, c: numbers of detectors in the three classes (arrays)"""
    if f == 'R': return a + b + c <= 1                              # one detector removed
    if f == 'E': return a + b + c <= 2                              # one wrong report
    assert f == 'D'                                                 # one false negative
    return ((c == 0) & (a <= 1) & (b <= 1)) | ((c == 1) & (a == 0) & (b == 0))

# ---- lower bounds ----
def check_cert(path):
    d = json.load(open(path))
    g, p, f = d['grid'], d['code'], d['fault']
    W = [tuple(w) for w in d['window']]; idx = {w: i for i, w in enumerate(W)}; Ws = set(W)
    X = np.arange(1 << len(W), dtype=np.uint32)
    ball = lambda z: set(nb(g, z)) | {z}
    around = set(W)
    for w in W: around |= set(nb(g, w))
    inside = sorted(z for z in around if ball(z) <= Ws)
    near = lambda u, v: any(ball(u) & ball(w) for w in ball(v)) 
    for i, u in enumerate([None] + inside):
        for v in inside[i:]:
            if u is not None and not near(u, v): continue
            counts = []
            for cells in classes(g, p, u, v):
                s = np.zeros(len(X), np.int8)
                for w in cells: s += ((X >> np.uint32(idx[w])) & 1).astype(np.int8)
                counts.append(s)
            X = X[~confusable(f, *counts)]
    # automorphisms of the grid that map W to itself
    syms = []
    mats = [(a,0,0,e) for a in (1,-1) for e in (1,-1)] + [(0,b,c,0) for b in (1,-1) for c in (1,-1)]
    if g == 'TRI':
        mats += [(1,-1,1,0),(0,1,-1,1),(-1,1,-1,0),(0,-1,1,-1),(1,-1,0,-1),(-1,0,-1,1),(1,0,1,-1),(-1,1,0,1)]
    for a, b, c, e in mats:
        img = [(a*x + b*y, c*x + e*y) for x, y in W]
        dx = min(x for x, _ in W) - min(x for x, _ in img); dy = min(y for _, y in W) - min(y for _, y in img)
        h = {w: (i[0] + dx, i[1] + dy) for w, i in zip(W, img)}
        full = lambda w: (a*w[0] + b*w[1] + dx, c*w[0] + e*w[1] + dy)
        if set(h.values()) == Ws and all({full(z) for z in nb(g, w)} == set(nb(g, full(w))) for w in W):
            syms.append(h)
    D = d['denominator']; target = Fraction(d['target'])
    shifts = [(2,0),(1,1)] if g == 'HEX' else [(1,0),(0,1)]
    assert [tuple(q['shift']) for q in d['potentials']] == shifts
    # density = average over the classes of vertices (two for HEX) of the share of detectors
    parity = (lambda w: (w[0]+w[1]) % 2) if g == 'HEX' else (lambda w: 0)
    groups = [[w for w in W if parity(w) == k] for k in ((0,1) if g == 'HEX' else (0,))]
    M = int(np.lcm.reduce([len(c) for c in groups]))
    den = M * len(groups)
    total = np.zeros(len(X), np.int64)
    for h in syms:
        Y = np.zeros(len(X), np.uint32)
        for w, i in idx.items(): Y |= ((X >> np.uint32(i)) & 1) << np.uint32(idx[h[w]])
        for cells in groups:
            for w in cells: total += D * (M // len(cells)) * ((Y >> np.uint32(idx[w])) & 1).astype(np.int64)
        for q in d['potentials']:
            t = tuple(q['shift']); L = [tuple(w) for w in q['cells']]
            assert all(w in Ws and (w[0]+t[0], w[1]+t[1]) in Ws for w in L)
            codes = np.array([c for c, _ in q['values']], np.int64)
            vals = np.array([v for _, v in q['values']], np.int64)
            order = np.argsort(codes); codes, vals = codes[order], vals[order]
            if not len(codes): continue
            def value(shifted):
                r = np.zeros(len(X), np.int64)
                for j, w in enumerate(L):
                    z = (w[0]+t[0], w[1]+t[1]) if shifted else w
                    r |= ((Y >> np.uint32(idx[z])) & 1).astype(np.int64) << j
                k = np.minimum(np.searchsorted(codes, r), len(codes) - 1)
                return np.where(codes[k] == r, vals[k], 0)
            total -= den * (value(False) - value(True))
    low = Fraction(int(total.min()), D * den * len(syms))
    print(g, p, f, 'window', len(W), 'admissible', len(X), 'symmetries', len(syms), 'bound', low, 'target', target, 'OK' if low >= target else 'FAIL')
    return low >= target

# ---- upper bounds: sets with periods a*t1 and b*t1 + d*t2 ----
PERIODIC = [('SQ','LD','R',(4,4,2,'0100101101000101'),'7/16'), ('TRI','IC','D',(3,5,1,'011010100011011'),'8/15'),
            ('HEX','IC','D',(1,2,0,'1110'),'3/4'), ('HEX','LD','D',(4,2,1,'1101101010110101'),'5/8'),
            ('SQ','OLD','E',(4,2,1,'11111011'),'7/8'), ('K','IC','R',(3,1,1,'100'),'1/3'),
            ('K','LD','D',(4,2,2,'00010110'),'3/8'),
            ('SQ','IC','D',(23,1,7,'10010011111111001001101'),'14/23'),
            ('HEX','IC','R',(9,3,3,'011100111010101110111100101111101001010111100100111101'),'17/27')]

def check_set(g, p, f, code, target):
    a, d, b, bits = code
    reps = [(0,0),(1,0)] if g == 'HEX' else [(0,0)]
    def inS(v):
        for ri, r in enumerate(reps):
            x, y = v[0]-r[0], v[1]-r[1]
            if g == 'HEX':
                if (x - y) % 2: continue
                i, j = (x - y) // 2, y
            else:
                i, j = x, y
            q = j // d; i -= q*b; j -= q*d
            return bits[(j*a + i % a)*len(reps) + ri] == '1'
    assert len(bits) == a*d*len(reps)
    bad = 0
    for y in range(d):
        for x in range(a):
            for r in reps:
                if g == 'HEX': u = (r[0] + 2*x + y, r[1] + y)
                else: u = (x, y)
                others = [None] + [(u[0]+i, u[1]+j) for i in range(-6, 7) for j in range(-6, 7) if i or j]
                for v in others:
                    n = [np.int64(sum(inS(w) for w in cells)) for cells in classes(g, p, u, v)]
                    bad += bool(confusable(f, *n))
    density = Fraction(bits.count('1'), len(bits))
    ok = bad == 0 and density == Fraction(target)
    print(g, p, f, 'periodic set density', density, 'confusable pairs', bad, 'OK' if ok else 'FAIL')
    return ok

if __name__ == '__main__':
    certs = sorted((pathlib.Path(__file__).resolve().parent.parent / 'certs').glob('*.json'))
    ok = [check_cert(c) for c in certs] + [check_set(*s) for s in PERIODIC]
    print('ALL CHECKS PASSED' if len(certs) == 10 and all(ok) else 'FAILED')
