"""Exact independent validation of period 14; no supplied verifier is imported."""
import copy
import itertools
import json
from fractions import Fraction as F
from math import comb
from pathlib import Path

W = '00011001110011'
P = len(W)
CYCLES = ['001011', '001101']
SOURCE = Path(__file__).resolve().parents[1]/'cert14.json'
POLYNOMIAL = [1, -423, 5658, -613322, -99301, -1599, 1]
BITS = 400
UNIT = 1 << BITS

def trim(a):
    while len(a) > 1 and a[-1] == 0:
        a.pop()
    return a

def add(a, b):
    out = [0]*max(len(a), len(b))
    for i, x in enumerate(a): out[i] += x
    for i, x in enumerate(b): out[i] += x
    return trim(out)

def multiply(a, b):
    out = [0]*(len(a)+len(b)-1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): out[i+j] += x*y
    return trim(out)

def remainder(a):
    a = trim(a[:])
    while len(a) >= len(POLYNOMIAL):
        q, shift = a[-1], len(a)-len(POLYNOMIAL)
        for i, x in enumerate(POLYNOMIAL): a[shift+i] -= q*x
        trim(a)
    return a

def evaluate(a, t):
    result = 0
    for x in reversed(a): result = result*t+x
    return result

def numerator_action(w, a, vector, left=False):
    out = [[0] for _ in w]
    for r in range(len(w)):
        if w[r] != a: continue
        for c in range(len(w)):
            i, j = (c, r) if left else (r, c)
            out[i] = add(out[i], [0]*int(r <= c)+vector[j])
    return out

class Interval:
    __slots__ = ('lo', 'hi')
    def __init__(self, lo, hi=None):
        self.lo, self.hi = lo, lo if hi is None else hi
        assert self.lo <= self.hi
    @classmethod
    def rational(cls, n, d=1):
        assert d > 0
        return cls(n*UNIT//d, -((-n*UNIT)//d))
    def __add__(self, other):
        if isinstance(other, int): other = Interval.rational(other)
        return Interval(self.lo+other.lo, self.hi+other.hi)
    __radd__ = __add__
    def __neg__(self): return Interval(-self.hi, -self.lo)
    def __sub__(self, other): return self+-other
    def __mul__(self, other):
        if isinstance(other, int): other = Interval.rational(other)
        values = [a*b for a in (self.lo, self.hi) for b in (other.lo, other.hi)]
        return Interval(min(values)//UNIT, -((-max(values))//UNIT))
    __rmul__ = __mul__
    def __truediv__(self, other):
        if isinstance(other, int): other = Interval.rational(other)
        assert other.lo > 0
        values = [(a, b) for a in (self.lo, self.hi) for b in (other.lo, other.hi)]
        return Interval(min(a*UNIT//b for a, b in values),
                        max(-((-a*UNIT)//b) for a, b in values))

ZERO, ONE = Interval(0), Interval(UNIT)

def dot(a, b): return sum((x*y for x, y in zip(a, b)), ZERO)
def scale(a, vector): return [a*x for x in vector]

def action(t, letter, vector, left=False):
    # Implement the transfer formula without a matrix library.
    factor = ONE/(ONE-t)
    out = [ZERO for _ in W]
    for r in range(P):
        if W[r] != letter: continue
        for c in range(P):
            weight = (t if r <= c else ONE)*factor
            if left: out[c] = out[c]+vector[r]*weight
            else: out[r] = out[r]+vector[c]*weight
    return out

def word(t, u, vector, left=False):
    for a in u[::-1] if left else u:
        vector = action(t, a, vector, left)
    return vector

def spectral_data():
    lo, hi = F(24, 10000), F(25, 10000)
    assert evaluate(POLYNOMIAL, lo) > 0 > evaluate(POLYNOMIAL, hi)
    # F'(t) <= -423 + 11316*t + 6*t^5 < -390 on this interval.
    assert -423+11316*hi+6*hi**5 < -390
    while hi-lo > F(1, 1 << 300):
        mid = (lo+hi)/2
        if evaluate(POLYNOMIAL, mid) > 0: lo = mid
        else: hi = mid
    t = Interval(Interval.rational(lo.numerator, lo.denominator).lo,
                 Interval.rational(hi.numerator, hi.denominator).hi)
    ys, ls = [], []
    data = json.loads((Path(__file__).resolve().parent/'spectral14.json').read_text())
    for j, item in enumerate(data):
        assert item['word'] == CYCLES[j]
        for key, left in [('right', False), ('left', True)]:
            original = item[key]
            z = original
            for a in CYCLES[j][::-1] if left else CYCLES[j]:
                z = numerator_action(W, a, z, left)
            denominator = [(-1)**k*comb(6, k) for k in range(7)]
            assert all(remainder(add(a, [-x for x in multiply(denominator, b)])) == [0]
                       for a, b in zip(z, original)), 'exact eigenvector identity'
        y = [evaluate(a, t) for a in item['right']]
        l = [evaluate(a, t) for a in item['left']]
        assert all(x.lo > 0 if W[r] == '1' else x.lo == x.hi == 0
                   for r, x in enumerate(y))
        assert all(x.lo > 0 for x in l)
        y = scale(ONE/sum(y, ZERO), y)
        l = scale(ONE/dot(l, y), l)
        ys.append(y)
        ls.append(l)
    print('Root bracket width < 2^-300; positive polynomial eigenvectors: PASS', flush=True)
    print('Root display:', float((lo+hi)/2), flush=True)
    return t, ys, ls

class Rejected(Exception): pass

def require(condition, message):
    if not condition: raise Rejected(message)

def upward(q, digits=9):
    denominator = 10**digits
    n = -((-q.numerator*denominator)//q.denominator)
    return f'{n//denominator}.{n%denominator:0{digits}d}'

def check(cert, spectral, verbose=False):
    t, Y, L = spectral
    def end(k): return [ONE if r == (k-1) % P else ZERO for r in range(P)]
    def start(k): return [t if k > 0 and r >= k else ONE for r in range(P)]
    bounds = {}
    def save(key, value): bounds[key] = min(value, bounds.get(key, value))
    edges, theta = 0, 0
    for ci, c in enumerate(cert['certs']):
        left = c['side'] == 'L'
        require(c['side'] in ['L', 'R'], 'certificate side')
        s = Interval.rational(c['scale'], 10**9)
        require(s.lo > 0, 'positive scale')
        states, free = [], set()
        for j, v in enumerate(CYCLES):
            z = (L if left else Y)[j]
            if j: z = scale(s, z)
            for a in v[::-1] if left else v:
                free.add((len(states), int(a)))
                states.append(z)
                z = action(t, a, z, left)
        require(all(len(z) == P for z in c['extra']), 'vector dimensions')
        states.extend([[Interval.rational(x, 1 << 50) for x in z] for z in c['extra']])
        require(all(x.lo >= 0 for z in states for x in z), 'nonnegative states')
        require(all(sum(z[r].lo for z in states) > 0 for r in range(P)), 'positive total')
        require(all(any(a.hi < b.lo or b.hi < a.lo for a, b in zip(states[i], states[j]))
                    for i in range(12) for j in range(i)), 'distinct cycle phases')
        pending = {(i, a) for i in range(len(states)) for a in [0, 1]}-free
        local_theta = 0
        for i, a, terms in c['comb']:
            require((i, a) in pending, 'complete edge coverage')
            pending.remove((i, a))
            require(all(type(n) is int and n >= 0 and type(j) is int and 0 <= j < len(states)
                        for j, n in terms), 'valid coefficients')
            total = sum(n for j, n in terms)
            require(total < 1 << 50, 'strict contraction')
            local_theta = max(local_theta, total)
            lhs = action(t, str(a), states[i], left)
            rhs = [sum((Interval.rational(n, 1 << 50)*states[j][r] for j, n in terms), ZERO)
                   for r in range(P)]
            require(all(x.hi <= y.lo for x, y in zip(lhs, rhs)), 'componentwise domination')
        require(not pending, 'complete edge coverage')
        edges += len(c['comb'])
        theta = max(theta, local_theta)
        maximum = lambda f: max(dot(f, z).hi for z in states)
        for k in range(P):
            value = maximum(end(k) if left else start(k))
            side = 'A' if left else 'B'
            save((side, 0, k), value)
            save((side, 1, k), (Interval(value)/s).hi)
        if left:
            save(('G', 1, 0), maximum(Y[1]))
            save(('G', 0, 1), (Interval(maximum(Y[0]))/s).hi)
        else:
            save(('G', 0, 1), maximum(L[1]))
            save(('G', 1, 0), (Interval(maximum(L[0]))/s).hi)
        if verbose:
            print('Certificate', ci, c['side'], 'vertices', len(states), 'contracting edges',
                  len(c['comb']), 'theta', F(local_theta, 1 << 50), flush=True)
    require(len(cert['words']) == P, 'all rotations')
    rows = []
    for k, words in enumerate(cert['words']):
        lowA = [dot(L[j], word(t, words[j], end(k))) for j in [0, 1]]
        lowB = [dot(start(k), word(t, words[2+j], Y[j])) for j in [0, 1]]
        winners = []
        for j in [0, 1]:
            i = 1-j
            numerators = [Interval(bounds['A', i, k])*Interval(bounds['B', i, k]),
                          Interval(bounds['A', i, k])*Interval(bounds['G', i, j]),
                          Interval(bounds['G', j, i])*Interval(bounds['B', i, k])]
            denominators = [lowA[j]*lowB[j], lowA[j], lowB[j]]
            if not all(x.lo > 0 for x in denominators): continue
            ratios = [F(a.hi, b.lo) for a, b in zip(numerators, denominators)]
            if all(q < 1 for q in ratios): winners.append((j, ratios))
        require(len(winners) == 1, 'unique dominant cycle')
        j, ratios = winners[0]
        rows.append((k, j, ratios))
        if verbose: print('Rotation', k, CYCLES[j], *[upward(q) for q in ratios], flush=True)
    worst = max(q for k, j, ratios in rows for q in ratios)
    if verbose:
        print('All 42 comparison ratios <', upward(worst), flush=True)
        print('Minimum relative margin > 0.00107828:', 1-worst > F(107828, 100000000), flush=True)
        print('Contracting edges', edges, 'maximum theta', F(theta, 1 << 50), flush=True)
    return rows, worst

def transfer_coefficient(w, u, m, cut=0):
    z = [[int(r == (cut-1) % P)] for r in range(P)]
    for a in u: z = numerator_action(w, a, z)
    numerator = [0]
    for r in range(P): numerator = add(numerator, [0]*int(cut > 0 and r >= cut)+z[r])
    return sum(x*comb(m-i+len(u), len(u)) for i, x in enumerate(numerator) if i <= m)

def finite_checks():
    total = 0
    for k in range(P):
        shifted = W[k:]+W[:k]
        for length in range(6):
            for bits in itertools.product('01', repeat=length):
                u = ''.join(bits)
                for m in range(5):
                    dp = [1]+[0]*length
                    for a in shifted*m:
                        for j in range(length-1, -1, -1):
                            if u[j] == a: dp[j+1] += dp[j]
                    assert dp[-1] == transfer_coefficient(shifted, u, m)
                    assert dp[-1] == transfer_coefficient(W, u, m, cut=k)
                    total += 1
    # D P A P^-1 D^-1, with D_r=t^-floor((r+k)/p).
    t = F(1, 7)
    for k in range(P):
        shifted = W[k:]+W[:k]
        for a in '01':
            for r in range(P):
                for c in range(P):
                    oldr, oldc = (r+k) % P, (c+k) % P
                    old = (t**int(oldr <= oldc)/(1-t)) if W[oldr] == a else 0
                    new = (t**int(r <= c)/(1-t)) if shifted[r] == a else 0
                    dr, dc = t**(-((r+k)//P)), t**(-((c+k)//P))
                    assert new == dr*old/dc
    print('Direct DP / direct transfer / shifted endpoints:', total, 'cases PASS', flush=True)
    print('Positive monomial conjugacy at t=1/7: all entries and rotations PASS', flush=True)

def main():
    finite_checks()
    data = spectral_data()
    cert = json.loads(SOURCE.read_text())
    rows, worst = check(cert, data, verbose=True)
    # The supplied 0.00108 is rounded to five decimal places, not a lower bound.
    assert 1-worst > F(107828, 100000000)
    # Independent controls exercise the mathematical acceptance conditions.
    for label, change in [
        ('zero left combination', lambda c: c['certs'][0]['comb'][0].__setitem__(2, [])),
        ('zero right combination', lambda c: c['certs'][2]['comb'][0].__setitem__(2, [])),
        ('deleted edge', lambda c: c['certs'][1]['comb'].pop()),
        ('weak endpoint witnesses', lambda c: c.__setitem__('words', [['0', '0', '1', '1']]*P)),
    ]:
        damaged = copy.deepcopy(cert)
        change(damaged)
        try: check(damaged, data)
        except Rejected as error: print('Control', label, 'REJECTED:', error, flush=True)
        else: raise AssertionError('damaged certificate accepted: '+label)
    Path('independent14_results.json').write_text(json.dumps([
        {'rotation': k, 'dominant_cycle': CYCLES[j], 'ratio_upper_bounds': [str(q) for q in ratios]}
        for k, j, ratios in rows], indent=2))
    print('INDEPENDENT EXACT VERIFICATION: ALL PASS', flush=True)

if __name__ == '__main__': main()
