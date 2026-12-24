"""Independent standard-library interval verification for REQ-475.

No supplied executable module is imported. All certificate data are untrusted.
The Perron enclosure uses normalized columns, and the deficit cone uses one
or two coordinates and their exact complementary error, not approximate
eigenvalues.
"""
from fractions import Fraction as F
from pathlib import Path
import argparse
import copy
import itertools
import json
import time

BITS = 720
SCALE = 1 << BITS
BASE = Path(__file__).resolve().parents[1]

def ceildiv(a, b):
    return -((-a) // b)

class Ball:
    __slots__ = ('lo', 'hi')
    def __init__(self, lo, hi=None):
        self.lo, self.hi = lo, lo if hi is None else hi
        assert self.lo <= self.hi
    def __add__(self, other):
        return Ball(self.lo + other.lo, self.hi + other.hi)
    def __sub__(self, other):
        return Ball(self.lo - other.hi, self.hi - other.lo)
    def __mul__(self, other):
        values = [self.lo*other.lo, self.lo*other.hi,
                  self.hi*other.lo, self.hi*other.hi]
        return Ball(min(values)//SCALE, ceildiv(max(values), SCALE))
    def reciprocal(self):
        assert self.lo > 0
        return Ball(SCALE*SCALE//self.hi, ceildiv(SCALE*SCALE, self.lo))
    def midpoint(self):
        return Ball((self.lo+self.hi)//2)
    def mag(self):
        return F(max(abs(self.lo), abs(self.hi)), SCALE)
    def away(self):
        return F(min(abs(self.lo), abs(self.hi)), SCALE) if self.lo*self.hi > 0 else F(0)

ZERO, ONE = Ball(0), Ball(SCALE)
def rational(a, b=1):
    return Ball(a*SCALE//b, ceildiv(a*SCALE, b))
def total(v):
    return Ball(sum(x.lo for x in v), sum(x.hi for x in v))
def inner(v, w):
    low = high = 0
    for x, y in zip(v, w):
        prod = (x.lo*y.lo, x.lo*y.hi, x.hi*y.lo, x.hi*y.hi)
        low += min(prod)
        high += max(prod)
    return Ball(low//SCALE, ceildiv(high, SCALE))
def times(c, v):
    return [c*x for x in v]
def normalized(v):
    return times(total(v).reciprocal(), v)
def norminf(v):
    return max(x.mag() for x in v)
def normone(v):
    return sum((x.mag() for x in v), F(0))
def apply_matrix(a, v):
    return [inner(row, v) for row in a]
def transpose(a):
    return list(map(list, zip(*a)))

class Transfer:
    def __init__(self, word, t, transposed=False):
        self.word, self.t, self.transposed = word, t, transposed
        self.den = (ONE-t).reciprocal()
        self.p = len(word)
    def letter(self, bit, v):
        # Prefix and suffix sums derive directly from the transfer definition.
        if self.transposed:
            v = [x if a == bit else ZERO for a, x in zip(self.word, v)]
        prefix, suffix = [ZERO], [ZERO]*(self.p+1)
        for x in v:
            prefix.append(prefix[-1]+x)
        for r in range(self.p-1, -1, -1):
            suffix[r] = suffix[r+1]+v[r]
        if self.transposed:
            return [self.den*(suffix[s+1]+self.t*prefix[s+1]) for s in range(self.p)]
        return [self.den*(prefix[r]+self.t*suffix[r]) if self.word[r] == bit else ZERO
                for r in range(self.p)]
    def word_image(self, text, v):
        for a in text:
            v = self.letter(a, v)
        return v
    def row_image(self, text, row):
        return self.T().word_image(text[::-1], row)
    def T(self):
        return Transfer(self.word, self.t, not self.transposed)
    def unit(self, j):
        return [ONE if r == j else ZERO for r in range(self.p)]

def primitive(v):
    return bool(v) and all(v != v[:d]*(len(v)//d)
                          for d in range(1, len(v)) if len(v)%d == 0)
def rotate_equiv(a, b):
    return len(a) == len(b) and a in b+b
def complement(u):
    return u.translate(str.maketrans('01', '10'))
SYMMETRIES = (complement, lambda u:u[::-1], lambda u:complement(u)[::-1])
def canonical(u):
    return min(v[k:]+v[:k] for v in (u, complement(u), u[::-1], complement(u)[::-1])
               for k in range(len(u)))

def perron(word, cycle, seed, need_left=True, trial_steps=100, column_steps=100, width_digits=90):
    """CW root isolation; normalized columns enclose both Perron rays."""
    center = int(seed) << (BITS-500)
    radius = 1 << (BITS-480)
    support = [r for r, a in enumerate(word) if a == cycle[-1]]
    m0 = Transfer(word, Ball(center))
    trial = [ONE if r in support else ZERO for r in range(len(word))]
    for _ in range(trial_steps):
        trial = [x.midpoint() for x in normalized(m0.word_image(cycle, trial))]
    for t, greater in ((center-radius, False), (center+radius, True)):
        image = Transfer(word, Ball(t)).word_image(cycle, trial)
        assert all(image[r].lo > trial[r].hi if greater else image[r].hi < trial[r].lo
                   for r in support), 'CW root bracket'
    m = Transfer(word, Ball(center-radius, center+radius))
    def column_hull(operator, text):
        columns = []
        for j in support:
            z = m.unit(j)
            for _ in range(column_steps):
                z = operator.word_image(text, z)
            columns.append(normalized(z))
        hull = [Ball(min(z[r].lo for z in columns), max(z[r].hi for z in columns))
                for r in range(m.p)]
        assert max(x.hi-x.lo for x in hull) < SCALE//(10**width_digits), 'PF column enclosure too wide'
        return hull
    y = column_hull(m, cycle)
    if not need_left:
        return m, y, None
    ell = column_hull(m.T(), cycle[::-1])
    ell = times(inner(ell, y).reciprocal(), ell)
    assert all(y[r].lo > 0 for r in support) and all(x.lo > 0 for x in ell)
    return m, y, ell

CACHE = {}
def spectral_data(c):
    w, vs = c['w'], c['vs']
    key = (w, tuple(vs), c['T'])
    if key in CACHE:
        return CACHE[key]
    assert all(primitive(v) for v in vs) and not rotate_equiv(*vs)
    assert any(rotate_equiv(g(w), w) and rotate_equiv(g(vs[0]), vs[1])
               for g in SYMMETRIES), 'missing root-exchange symmetry'
    data = [perron(w, v, c['T']) for v in vs]
    result = data[0][0], [d[1] for d in data], [d[2] for d in data]
    CACHE[key] = result
    return result

def check_polytope(m, phase_specs, extra, combinations, dual):
    act = m.T() if dual else m
    vertices, free = [], set()
    for text, z in phase_specs:
        assert primitive(text)
        start = len(vertices)
        for a in text:
            free.add((len(vertices), a))
            vertices.append(z)
            z = act.letter(a, z)
        # The final free edge is exact by the Perron identity.
        assert len(vertices) > start
    vertices += [[rational(x, 1 << 50) for x in row] for row in extra]
    assert all(len(v) == m.p and all(x.lo >= 0 for x in v) for v in vertices)
    assert all(any(v[r].lo > 0 for v in vertices) for r in range(m.p))
    required = {(i, a) for i in range(len(vertices)) for a in '01'}-free
    theta = 0
    for i, a, combination in combinations:
        edge = (i, str(a))
        assert edge in required, 'duplicate or unexpected edge'
        required.remove(edge)
        assert all(type(j) is int and 0 <= j < len(vertices) and type(x) is int and x >= 0
                   for j, x in combination), 'bad coefficient'
        weight = sum(x for _, x in combination)
        assert weight < 1 << 50, 'noncontracting edge'
        theta = max(theta, weight)
        image = act.letter(str(a), vertices[i])
        for r in range(m.p):
            bound = total([rational(x, 1 << 50)*vertices[j][r] for j, x in combination])
            assert image[r].hi <= bound.lo, ('polytope domination', i, a, r)
    assert not required, 'uncovered edge'
    return vertices, F(theta, 1 << 50)

class PrefixAutomaton:
    """Subset DFA for prefixes of ua vi* c vj^infinity, with exact cycle folding."""
    def __init__(self, ua, vi, bridge, vj):
        self.edges, self.epsilon = {}, {}
        self.next_id = 1
        def fresh():
            q = self.next_id
            self.next_id += 1
            return q
        def path(q, text, target=None):
            for k, a in enumerate(text):
                r = target if target is not None and k == len(text)-1 else fresh()
                self.edges.setdefault((q, a), set()).add(r)
                q = r
            return q
        qi = path(0, ua)
        path(qi, vi, qi)
        qj = fresh()
        if bridge:
            path(qi, bridge, qj)
        else:
            self.epsilon[qi] = {qj}
        path(qj, vj, qj)
        self.initial = self.closure({0})
    def closure(self, states):
        result = set(states)
        todo = list(states)
        while todo:
            for r in self.epsilon.get(todo.pop(), ()):
                if r not in result:
                    result.add(r)
                    todo.append(r)
        return frozenset(result)
    def step(self, states, bit):
        return self.closure(set().union(*(self.edges.get((q, bit), set()) for q in states)))
    def run(self, text, states=None):
        states = self.initial if states is None else states
        for a in text:
            states = self.step(states, a)
        return states

def envelope(z, ray):
    ratios = []
    for a, b in zip(z, ray):
        if a.hi > 0:
            assert b.lo > 0, 'incompatible envelope support'
            ratios.append(F(a.hi, b.lo))
    c = max(ratios, default=F(0))
    return times(rational(ceildiv(c.numerator*SCALE, c.denominator), SCALE), ray)

def check_exits(m, endpoint, ua, vi, bridge, vj, yi, yj, li, lj, vertices, R=5, J=5):
    z = m.word_image(ua, endpoint)
    amp = inner(li, z)
    f = m.row_image(bridge, lj)
    chain = inner(f, yi)*amp
    assert chain.lo > 0
    automaton = PrefixAutomaton(ua, vi, bridge, vj)
    count, margin = 0, F(1)
    def exits(text, v):
        nonlocal count, margin
        state = automaton.run(text)
        assert state, 'representative not a prefix'
        for a in '01':
            if not automaton.step(state, a):
                image = m.letter(a, v)
                value = max(inner(d, image).hi for d in vertices)
                assert value < chain.lo, ('forbidden extension', text+a)
                count += 1
                margin = min(margin, F(chain.lo-value, chain.lo))
    v = endpoint
    for k, a in enumerate(ua):
        exits(ua[:k], v)
        v = m.letter(a, v)
    powers = [z]
    for _ in range(R):
        powers.append(m.word_image(vi, powers[-1]))
    state_R = automaton.run(ua+vi*R)
    assert automaton.run(vi, state_R) == state_R, 'trunk DFA does not fold'
    for r in range(R+1):
        v = powers[r] if r < R else envelope(powers[r], yi)
        initial, text = v, ua+vi*r
        for a in vi:
            exits(text, v)
            v, text = m.letter(a, v), text+a
        v, text = initial, ua+vi*r
        for a in bridge:
            exits(text, v)
            v, text = m.letter(a, v), text+a
        state_J = automaton.run(text+vj*J)
        assert automaton.run(vj, state_J) == state_J, 'terminal DFA does not fold'
        for q in range(J+1):
            if q == J:
                v = envelope(v, yj)
            for a in vj:
                exits(text, v)
                v, text = m.letter(a, v), text+a
    return chain, amp, f, count, margin

def deficit_proof(m, endpoint, ua, vi, yi, li, f, modes, q=9):
    z = m.word_image(ua, endpoint)
    amp = inner(li, z)
    limit = inner(f, yi)*amp
    d = [a-b for a, b in zip(times(amp, yi), z)]
    if modes is None:
        for r in range(40):
            val = inner(f, d)
            if val.hi < 0:
                return {'kind':'above', 'r':r, 'relative_lower':float(F(-val.hi, limit.hi))}
            d = m.word_image(vi, d)
        raise AssertionError('no certified excess')
    # T acts as P^q on the exact invariant hyperplane ell_i d=0.
    columns = [m.word_image(vi*q, m.unit(j)) for j in range(m.p)]
    t = [[columns[j][r]-yi[r]*li[j] for j in range(m.p)] for r in range(m.p)]
    # Direct block coordinates: c=Ld, e=d-Yc. No eigenvalue data are used.
    directions = [[rational(x, 1 << 420) for x in mode[0]] for mode in modes]
    functionals = [[rational(x, 1 << 420) for x in mode[1]] for mode in modes]
    n = len(modes)
    rows = [[inner(a, col) for col in transpose(t)] for a in functionals]
    block = [[inner(row, h) for h in directions] for row in rows]
    remainder_columns = []
    for j, h in enumerate(directions):
        predicted = [total([directions[k][r]*block[k][j] for k in range(n)]) for r in range(m.p)]
        remainder_columns.append([x-y for x,y in zip(apply_matrix(t,h), predicted)])
    residual = [[t[r][j]-total([directions[k][r]*rows[k][j] for k in range(n)])
                 for j in range(m.p)] for r in range(m.p)]
    row_norms = [normone(row) for row in rows]
    column_norms = [norminf(col) for col in remainder_columns]
    residual_norm = max(normone(row) for row in residual)
    fh, nf = [inner(f,h) for h in directions], normone(f)
    run, first = 0, []
    for r in range(70):
        val = inner(f, d)
        if val.hi < 0:
            return {'kind':'above', 'r':r, 'relative_lower':float(F(-val.hi, limit.hi))}
        assert val.lo > 0, ('undecided deficit', r)
        if r < 3:
            first.append(float(F(val.lo, limit.hi)))
        coordinates = [inner(a,d) for a in functionals]
        coordinate = coordinates[0]
        good = False
        if coordinate.away():
            predicted = [total([directions[j][r]*coordinates[j] for j in range(n)]) for r in range(m.p)]
            error = [x-y for x,y in zip(d,predicted)]
            radii = [F(1)]+[2*x.mag()/coordinate.away()+F(1,1<<250) for x in coordinates[1:]]
            radius = 2*norminf(error)/coordinate.away()+F(1, 1 << 250)
            lower = F(block[0][0].lo,SCALE)-sum(block[0][j].mag()*radii[j] for j in range(1,n))-row_norms[0]*radius
            coordinate_ok = all(sum(block[i][j].mag()*radii[j] for j in range(n))+row_norms[i]*radius <= radii[i]*lower
                                for i in range(1,n))
            error_ok = sum(column_norms[j]*radii[j] for j in range(n))+residual_norm*radius <= radius*lower
            signed_fh = F(fh[0].lo,SCALE) if coordinate.lo > 0 else F(-fh[0].hi,SCALE)
            positive = signed_fh > sum(fh[j].mag()*radii[j] for j in range(1,n))+nf*radius
            good = lower > 0 and coordinate_ok and error_ok and positive
        run = run+1 if good else 0
        if run == q:
            return {'kind':'below', 'r':r, 'first_deficits':first, 'cone':'direct-block', 'coordinates':n}
        d = m.word_image(vi, d)
    raise AssertionError('direct-block cone failed')

def chain_side(m, endpoint, ua, vi, bridge, vj, yi, li, yj, lj, cert, g, modes):
    vertices, theta = check_polytope(m,
        [(vj[::-1], lj), (vi[::-1], times(g, li))], cert['extra'], cert['comb'], True)
    chain, amp, f, n, margin = check_exits(m, endpoint, ua, vi, bridge, vj, yi, yj, li, lj, vertices)
    result = deficit_proof(m, endpoint, ua, vi, yi, li, f, modes)
    return {**result, 'theta':float(theta), 'exit_tests':n, 'exit_margin':float(margin)}

def run_chains(only=None):
    data = json.loads((BASE/'twocycle/cert16.json').read_text())
    report = []
    start = time.monotonic()
    for index, c in enumerate(data['classes']):
        if only is not None and index not in only:
            continue
        m, ys, ls = spectral_data(c)
        y, ell = dict(zip(c['vs'], ys)), dict(zip(c['vs'], ls))
        for direction in c['dirs']:
            vi, vj, bridge = direction['i'], direction['j'], direction['c']
            g = rational(direction['g'], 10**12)
            for shift in direction['shifts']:
                k = shift['k']
                e = m.unit((k-1)%m.p)
                terminal = [m.t if k > 0 and r >= k else ONE for r in range(m.p)]
                def modes(v, transposed=False):
                    raw = c['modes'][v]
                    return [(b, a, mu) if transposed else (a, b, mu) for a, b, mu in raw] if raw else None
                left = chain_side(m, e, shift['ua'], vi, bridge, vj, y[vi], ell[vi], y[vj], ell[vj],
                                  direction['start'], g, modes(vi))
                right = chain_side(m.T(), terminal, shift['ub'][::-1], vj[::-1], bridge[::-1], vi[::-1],
                                   ell[vj], y[vj], ell[vi], y[vi], direction['end'], g, modes(vj, True))
                text = c['w'][k:]+c['w'][:k]
                assert left['kind'] == right['kind']
                row = {'w':text, 'class':c['w'], 'shift':k, 'left':left, 'right':right}
                report.append(row)
                print(json.dumps(row), flush=True)
        print('CLASS_DONE', index, 'elapsed', round(time.monotonic()-start, 2), flush=True)
    Path('independent_chains.json').write_text(json.dumps(report, indent=2))
    print('CHAIN_TOTAL', len(report), 'below', sum(r['left']['kind']=='below' for r in report), flush=True)
    return report

def global_bounds(m, ys, ls, c):
    upper = {}
    def put(key, value):
        upper[key] = min(upper.get(key, value), value)
    for cert in c['certs']:
        dual = cert['side'] == 'L'
        g = rational(cert['g'], 10**12)
        base = ls if dual else ys
        phase = [(v[::-1] if dual else v, base[j] if j == 0 else times(g, base[j]))
                 for j, v in enumerate(c['vs'])]
        vertices, theta = check_polytope(m, phase, cert['extra'], cert['comb'], dual)
        def bound(z):
            return Ball(max(inner(z, v).hi for v in vertices))
        for k in range(m.p):
            terminal = [m.t if k > 0 and r >= k else ONE for r in range(m.p)]
            value = bound(m.unit((k-1)%m.p) if dual else terminal)
            put(('A' if dual else 'B', 0, k), value.hi)
            put(('A' if dual else 'B', 1, k), (value*g.reciprocal()).hi)
        if dual:
            put(('G', 1, 0), bound(ys[1]).hi)
            put(('G', 0, 1), (bound(ys[0])*g.reciprocal()).hi)
        else:
            put(('G', 0, 1), bound(ls[1]).hi)
            put(('G', 1, 0), (bound(ls[0])*g.reciprocal()).hi)
    return {key:Ball(value) for key, value in upper.items()}

def excess_bound(m, endpoint, ua, vi, bridge, yi, li, lj):
    z = m.word_image(ua, endpoint)
    amplitude = inner(li, z)
    f = m.row_image(bridge, lj)
    limit = inner(f, yi)*amplitude
    lower, upper, arg = F(0), F(0), None
    for r in range(30):
        value = inner(f, z)-limit
        if value.lo > 0 and F(value.lo, limit.hi) > lower:
            lower, arg = F(value.lo, limit.hi), r
        upper = max(upper, F(value.hi, limit.lo))
        z = m.word_image(vi, z)
    # Componentwise Perron domination bounds every r >= 30, not just a sample.
    ratio = max(F(a.hi, b.lo) for a, b in zip(z, times(amplitude, yi)) if a.hi > 0)
    upper = max(upper, ratio-1)
    assert lower > 0
    return lower, upper, arg

def run_all():
    chain_report = run_chains()
    results = {r['w']: ('fails' if r['left']['kind']=='below' else 'corrected') for r in chain_report}
    exceptional = json.loads((BASE/'twocycle/cert16.json').read_text())
    lookup = {(c['w'], s['k']):(c, d, s) for c in exceptional['classes']
              for d in c['dirs'] for s in d['shifts']}
    records = []
    for c in json.loads((BASE/'twocycle/cert16b.json').read_text()):
        m, ys, ls = spectral_data(c)
        upper = global_bounds(m, ys, ls, c)
        for k in range(m.p):
            w = c['w'][k:]+c['w'][:k]
            fixed_symmetry = any(g(w)==w and rotate_equiv(g(c['vs'][0]), c['vs'][1])
                                 for g in SYMMETRIES)
            terminal = [m.t if k > 0 and r >= k else ONE for r in range(m.p)]
            if w in results:
                if results[w] == 'fails':
                    records.append({'w':w, 'case':'fails'})
                    continue
                cl, direction, shift = lookup[c['w'], k]
                vi, vj, bridge = direction['i'], direction['j'], direction['c']
                i, j = c['vs'].index(vi), c['vs'].index(vj)
                la, ha, ra = excess_bound(m, m.unit((k-1)%m.p), shift['ua'], vi, bridge, ys[i], ls[i], ls[j])
                lb, hb, rb = excess_bound(m.T(), terminal, shift['ub'][::-1], vj[::-1], bridge[::-1], ls[j], ys[j], ys[i])
                product = F((upper['G', 0, 1]*upper['G', 1, 0]).hi, SCALE)
                assert product*(1+ha) < 1 and product*(1+hb) < 1
                dominant = i if lb > ha else j if la > hb else None
                assert dominant is not None or fixed_symmetry, 'uncertified corrected tie'
                row = {'w':w, 'case':'corrected', 'delta_a':[float(la),float(ha)],
                       'delta_b':[float(lb),float(hb)], 'max_at':[ra,rb],
                       'dominant':dominant, 'fixed_symmetry':fixed_symmetry}
            else:
                words = c['words'][k]
                actual_a = [inner(ls[j], m.word_image(words[j], m.unit((k-1)%m.p))) for j in (0,1)]
                actual_b = [inner(terminal, m.word_image(words[j+2], ys[j])) for j in (0,1)]
                candidates = [j for j in (0,1) if (upper['A',1-j,k]*upper['B',1-j,k]).hi
                              < (actual_a[j]*actual_b[j]).lo]
                assert len(candidates) <= 1
                assert candidates or fixed_symmetry, 'uncertified tie'
                ratios = []
                for j in candidates or (0,1):
                    i = 1-j
                    pairs = [(upper['A',i,k]*upper['G',i,j], actual_a[j]),
                             (upper['G',j,i]*upper['B',i,k], actual_b[j])]
                    if candidates:
                        pairs.append((upper['A',i,k]*upper['B',i,k], actual_a[j]*actual_b[j]))
                    assert all(a.hi < b.lo for a,b in pairs), 'strict comparison failed'
                    ratios += [F(a.hi,b.lo) for a,b in pairs]
                row = {'w':w, 'case':'strict' if candidates else 'tie',
                       'dominant':candidates[0] if candidates else None,
                       'largest_ratio':float(max(ratios)), 'fixed_symmetry':fixed_symmetry}
            records.append(row)
            print('SHIFT', json.dumps(row), flush=True)
    from collections import Counter
    counts = dict(Counter(r['case'] for r in records))
    assert len(records)==112 and counts=={'fails':16,'corrected':6,'strict':88,'tie':2}
    Path('independent_all.json').write_text(json.dumps(records, indent=2))
    print('ALL_112', counts, flush=True)

if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('mode', choices=['chains', 'all'])
    parser.add_argument('--only', type=int, nargs='*')
    args = parser.parse_args()
    if args.mode == 'chains':
        run_chains(args.only)
    elif args.mode == 'all':
        run_all()
