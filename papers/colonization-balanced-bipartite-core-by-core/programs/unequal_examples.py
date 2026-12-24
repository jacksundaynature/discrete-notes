"""Certified check of the examples in Appendix A.3 (unequal sides).

usage: unequal_examples.py            the four examples, the example for P(y_z), and (1.1) for every j where the table says so
       unequal_examples.py control    the same questions for changed data; every claim must turn out false (exit status 1)
       unequal_examples.py selftest   the enclosures against exact fractions, the rates against the definition of A(S)

Method.  A sum of logarithms is the logarithm of a product.  Products of positive rationals are enclosed between two integers
times a power of two (class Pos), rounded outwards after every multiplication.  Logarithms are taken only at the end and are
enclosed between two integer multiples of 2^-128.  Rates are exact rationals.  No decision uses floating point.
"""
import math
import random
import sys
from fractions import Fraction as F

BITS = 160
ONE = 1 << 128


def down(p, q): return p // q
def up(p, q): return -(-p // q)


# ---------- enclosures ----------
class Pos:
    """A positive number between lo*2^e and hi*2^e."""
    def __init__(self): self.lo = self.hi = 1 << BITS; self.e = -BITS

    def mul(self, p, q):
        """Multiply by p/q, p,q positive integers."""
        k = max(0, q.bit_length() - p.bit_length() + 1)                  # keep the precision if p/q is small
        lo, hi = (self.lo * p << k) // q, -(-(self.hi * p << k) // q)
        s = hi.bit_length() - BITS
        if s > 0: lo >>= s; hi = -(-hi >> s)
        elif s < 0: lo <<= -s; hi <<= -s
        self.lo, self.hi, self.e = lo, hi, self.e + s - k
        return self

    def at_least(self, lo2, e2):
        """Is the number certainly >= lo2*2^e2 ?"""
        s = self.e - e2
        return self.lo << s >= lo2 if s >= 0 else self.lo >= lo2 << -s

    def ln(self):
        a, b = ln_int(self.lo), ln_int(self.hi)
        return Ln(a.lo, b.hi) + LN2.times(self.e)


class Ln:
    """A real number between lo/2^128 and hi/2^128."""
    def __init__(self, lo, hi): self.lo, self.hi = lo, hi
    def __add__(self, o): return Ln(self.lo + o.lo, self.hi + o.hi)
    def __sub__(self, o): return Ln(self.lo - o.hi, self.hi - o.lo)

    def times(self, c):
        c = F(c); a, b = (self.lo, self.hi) if c >= 0 else (self.hi, self.lo)
        return Ln(down(a * c.numerator, c.denominator), up(b * c.numerator, c.denominator))

    def plus(self): return Ln(max(0, self.lo), max(0, self.hi))         # max(0, .)
    def negative(self): return self.hi < 0
    def positive(self): return self.lo > 0
    def __str__(self): return '[%s, %s]' % (dec(self.lo, down), dec(self.hi, up))


def dec(v, rnd, k=8):
    t = rnd(v * 10 ** k, ONE); s = '-' if t < 0 else ''; t = abs(t)
    return '%s%d.%0*d' % (s, t // 10 ** k, k, t % 10 ** k)


def series(p, q):
    """ln(p/q) for 1 <= p/q <= 2, by 2*artanh(t), t=(p-q)/(p+q) <= 1/3."""
    n, d = p - q, p + q; tl, th = down(n * ONE, d), up(n * ONE, d); pl, ph, lo, hi, i = tl, th, 0, 0, 1
    while i < 90:
        lo += down(pl, i); hi += up(ph, i); pl = down(pl * tl * tl, ONE * ONE); ph = up(ph * th * th, ONE * ONE); i += 2
    return Ln(2 * lo, 2 * (hi + up(ph * 9, 8 * i)))                      # rest <= t^i/i * 1/(1-1/9)


LN2 = series(2, 1)


def ln_int(m):
    k = m.bit_length() - 1
    return series(m, 1 << k) + LN2.times(k)


ZERO = Ln(0, 0)


# ---------- the functions of the paper ----------
def G(y, i=None):
    """G(y), or G_i(y)."""
    y = F(y); n = math.floor(y) if i is None else min(i, math.floor(y)); p = Pos()
    for r in range(1, n + 1): p.mul(y.numerator, y.denominator * r)
    return p.ln()


def P(y):
    y = F(y); n = math.floor(y); t = y - n
    return G(n) if t == 0 else G(n).times(1 - t) + G(n + 1).times(t)


def cost(rho, d, l, x):
    """Sum of ln+(x/(rho+r/d)), r=0..l."""
    p = Pos(); u, v = rho.numerator, rho.denominator; a, b = x.numerator * v * d, x.denominator
    for r in range(l + 1):
        q = b * (u * d + r * v)
        if q >= a: break
        p.mul(a, q)
    return p.ln()


def lnplus(q): return ZERO if q <= 1 else Pos().mul(q.numerator, q.denominator).ln()


def stars(a, b, order):
    """For every core (side, leaves): c, g, d, rho.  Side 0 is A."""
    n = [0, 0]; s = [F(0), F(0)]; size = (a, b); out = []
    for side, l in order:
        d = size[1 - side] + l; n[side] += 1; s[side] += F(1, d)
        c, g = size[1 - side] - n[1 - side], size[side] - n[side]
        out.append((c, g, d, c * s[side] + g * s[1 - side]))
    assert n == [a, b]
    return out


def evaluate(a, b, order, j, old=False):
    """All quantities of (A.7)-(A.10).  old: the payments of Section 3 with lambda = max(1, xb); otherwise (A.1)."""
    m = len(order); N = a + b - 1 + sum(l for _, l in order); x = F(j, N); st = stars(a, b, order)
    z = max(k for k in range(m) if order[k][0] != order[-1][0]); w = [x * (a if s else b) for s, _ in order]
    y = [x * t[2] for t in st]; costs = [cost(st[k][3], st[k][2], order[k][1], x) for k in range(m - 1)]
    net = list(costs); pays = [False] * m; lam = max(F(1), x * b)
    for k in range(m - 1):
        if k == z or st[k][3] >= x: continue
        for i in range(k):
            if order[i][0] == order[k][0] or (i == z and not old) or (not old and y[i] == w[i]): continue
            g = st[k][1]; t = lnplus(y[i] / (g * lam)) if old else lnplus(y[i] / g) - lnplus(w[i] / g)
            if t.hi > 0: net[k] = net[k] - t; net[i] = net[i] + t; pays[i] = True
    B = before = after = ZERO; memo = {}
    def f(fn, v): return memo.setdefault((fn, v), None) or memo.__setitem__((fn, v), fn(v)) or memo[fn, v]
    for k in range(m - 1):
        if k == z: continue
        bound = ZERO
        if st[k][3] < x or pays[k]: fn = G if st[k][0] else P; bound = f(fn, y[k]) - f(fn, w[k])
        B = B + bound; t = (net[k] - bound).plus()
        if k < z: before = before + t
        else: after = after + t
    C = ZERO
    for t in costs: C = C + t
    Lm = G(y[-1], order[-1][1])
    return dict(N=N, x=x, Gz=G(y[z]), net_z=net[z], cost_z=costs[z], before=before, after=after, B=B, Lm=Lm, C=C + Lm, Pj=P(j))


def all_j(a, b, order, spoil=False):
    """(1.1) for this order and every j: the products of the j smallest numbers N*A/i, i=1..j, are >= 1."""
    st = stars(a, b, order); m = len(order); N = a + b - 1 + sum(l for _, l in order); D = 1
    for t in st: D = math.lcm(D, t[2])
    R = []
    for k in range(m):
        c, g, d, rho = st[k]; u = rho * D; assert u.denominator == 1; u = u.numerator; e = D // d
        R.extend(range(u if k < m - 1 else e, u + order[k][1] * e + 1, e))
    assert len(R) == N
    R.sort()
    if spoil: R = [R[0]] + [1000 * r for r in R[1:]]; D *= 1000            # control: smallest rate divided by 1000
    p = Pos(); ok = True; low = None
    for i, r in enumerate(R, 1):
        p.mul(N * r, D * i)
        if not p.at_least(1, 0): ok = False
        if low is None or not p.at_least(low[1], low[2]): low = (i, p.lo, p.e, p.ln())
    return ok, low[0], low[3], N


# ---------- example 3: z on the smaller side ----------
def example3(a, light, first, last, leafless=False):
    """Order: A(0), B(L), A(0)^(a-2), B(L)^(heavy-1), the light cores of B, z=A(b), m=B(lm);  b=5a^2, L=1000b, j=N/2."""
    b = 5 * a * a; L = 1000 * b; heavy = b - 1 - light; x = F(1, 2)
    ls = [0 if leafless else first - (first - last) * t // (light - 1) for t in range(light)]
    N = a + b - 1 + heavy * L + sum(ls) + b; lm = N % 2; N += lm; j = N // 2; wB = x * a
    # Cores that are neither light nor z nor m have no deficit:
    ok = F(b - 1, b) >= x                                   # first A(0): rate >= c/b; first B(L): rate >= g/b; both with b-1
    ok &= F(2 * (b - 1), b) >= x                            # the other A(0): rate >= c*(2/b).  All these are not active, so nobody
    #                                                         pays before z: the later A cores are not active, and z does not receive
    kappa = F((a + L) * (light + 1) * (a - 1), b)           # the other B(L): kappa >= d*g*(a-1)/b and g >= light+1
    ok &= kappa >= wB + 1                                   # cost <= G(y)-G_K(y) with K=floor(kappa)-1 >= floor(w), and
    #                                                         G_K(y) >= G_K(w) = G(w), so net <= G(y)-G(w)
    # Light cores: c=1; the donors A(0) have y=w and pay 0.
    SA = F(a - 1, b); SB = F(heavy, a + L); D = ZERO; GwB = G(wB)
    for t, l in enumerate(ls):
        SB += F(1, a + l); g = light - t
        D = D + (cost(SB + g * SA, a + l, l, x) - ((G(x * (a + l)) - GwB) if SB + g * SA < x else ZERO)).plus()
    cz = cost(SA + F(1, 2 * b), 2 * b, b, x); Gz = G(x * 2 * b)
    # C < P(j): an active core k<m has kappa >= c >= 1, so cost <= G(y) <= y;  P(j) >= ln 2^(j-1) >= (j-1)/2.
    active = max(0, min(heavy - 1, math.ceil(F(b, 2 * (a - 1))) - 1 - light))    # B(L) with g(a-1)/b < 1/2, g >= light+1
    Cmax = active * x * (a + L) + sum(x * (a + l) for l in ls) + x * 2 * b + x * (a + lm)
    return ok, N, Gz - cz - D, D, cz, Gz, Cmax < F(j - 1, 2)


# ---------- output ----------
def read_order():
    v = list(map(int, open('unequal_order.txt').read().split()))
    return v[0], v[1], list(zip(v[2::2], v[3::2]))


failed = []


def claim(text, ok):
    print('   ', 'TRUE ' if ok else 'FALSE', text, flush=True)
    if not ok: failed.append(text)


def main(control):
    a, b, o = read_order()
    print('1. K_{%d,%d}, %d leaves, order from unequal_order.txt, j=N; begins %s' % (a, b, sum(l for _, l in o), o[:3]))
    e = evaluate(a, b, o, a + b - 1 + sum(l for _, l in o), old=not control)
    M = e['Gz'] - e['net_z'] - e['before'] - e['after']
    print('    N=%d  G(y_z) %s  net_z %s  deficits before z %s, after z %s' % (e['N'], e['Gz'], e['net_z'], e['before'], e['after']))
    print('    payments', '(A.1)' if control else 'of Section 3', ' margin', M); claim('the margin of (A.10) is negative', M.negative())
    if not control: claim('C < P(j) for j=N, difference ' + str(e['Pj'] - e['C']), (e['Pj'] - e['C']).positive())
    ok, i, low, N = all_j(a, b, o, control); claim('(1.1) for this order and every j; smallest value of ln(product) - ln(j!/N^j) %s at j=%d' % (low, i), ok)

    h = 0 if control else 48000; o = [(0, 0)] + [(1, h)] * 46 + [(1, 1), (1, 0), (0, 0)]
    e = evaluate(2, 48, o, 49 + 46 * h + 1); M = e['Gz'] - e['cost_z'] - e['before'] - e['after']
    print('2. K_{2,48}, A(0) B(%d)^46 B(1) z=B(0) A(0), j=N=%d' % (h, e['N']))
    print('    margin', M); claim('the margin of (A.8) is negative', M.negative())
    ok, i, low, N = all_j(2, 48, o, control); claim('(1.1) for this order and every j; smallest value %s at j=%d' % (low, i), ok)

    print('3. K_{a,5a^2}, z on side A, j=N/2')
    for a, light, f, l, neg in ((800, 140, 457, 188, 1), (700, 122, 400, 165, 1), (600, 105, 345, 142, 1), (400, 70, 235, 97, 0)):
        if control and a != 800: continue
        ok, N, M, D, cz, Gz, small = example3(a, light, f, l, control)
        print('    a=%d N=%d  G(y_z) %s  cost_z %s  Delta_- %s' % (a, N, Gz, cz, D)); print('    margin', M)
        if not control: claim('a=%d: the other cores have no deficit' % a, ok)
        claim('a=%d: the margin of (A.8) is %s' % (a, 'negative' if neg else 'positive'), M.negative() if neg else M.positive())
        if not control: claim('a=%d: C < P(j)' % a, small)

    q = 4 if control else 8; o = [(0, 4), (1, 0), (0, q)] + [(1, 0)] * 29
    e = evaluate(2, 30, o, 3); M = e['Pj'] - e['B'] - e['Gz'] - e['Lm']
    print('4. K_{2,30}, A(4) B(0) z=A(%d) B(0)^29, j=3, N=%d' % (q, e['N'])); print('    deficits before z', e['before'], ' margin', M)
    claim('the margins of (A.7) and (A.9) are negative', M.negative())
    ok, i, low, N = all_j(2, 30, o, control); claim('(1.1) for this order and every j; smallest value %s at j=%d' % (low, i), ok)

    q = 9998; o = [(0, q), (1, 0), (1, 0), (0, 3 if control else 2), (1, 0)]; j = (4 + q + o[3][1]) // 2
    e = evaluate(2, 3, o, j); y = e['x'] * (3 + o[3][1]); M = P(y) - e['cost_z'] - e['after']
    print('5. K_{2,3}, A(%d) B(0) B(0) z=A(%d) B(0), j=%d, N=%d, y_z=%s' % (q, o[3][1], j, e['N'], y)); print('    P(y_z) - cost_z - Delta_+', M)
    claim('Proposition A.3 is false with P(y_z) in place of G(y_z)', M.negative())
    print('ALL CLAIMS TRUE' if not failed else '%d CLAIMS FALSE' % len(failed)); sys.exit(1 if failed else 0)


def selftest():
    R = random.Random(1); bad = 0
    for _ in range(3000):                       # enclosures of products and logarithms
        p = Pos(); v = F(1)
        for _ in range(R.randint(1, 60)):
            q = F(R.randint(1, 10 ** R.randint(1, 30)), R.randint(1, 10 ** R.randint(1, 30))); p.mul(q.numerator, q.denominator); v *= q
        bad += not F(p.lo) * F(2) ** p.e <= v <= F(p.hi) * F(2) ** p.e
        l = p.ln(); t = math.log(v.numerator) - math.log(v.denominator); bad += not (l.lo / ONE - 1e-9 <= t <= l.hi / ONE + 1e-9 and l.hi - l.lo < 1 << 40)
    print('enclosures: failures', bad); n = wrong = ctl = 0
    for _ in range(400):                        # rates, costs and the sums in (A.2) on small random orders
        a = R.randint(2, 4); b = R.randint(a, 6); s = [0] * a + [1] * b; R.shuffle(s)
        if R.random() < .5: s = s[::-1]
        o = [(t, R.choice((0, 0, 1, 2, 5))) for t in s]
        for k in range(1, len(o)):              # admissible: the second core is on the other side
            if o[k][0] != o[0][0]: o[1], o[k] = o[k], o[1]; break
        # definition: vertices, edges, degrees; A(S) after every step
        V = []; core = []
        for t, l in o: core.append(len(V)); V.append((t, None)); V += [(None, core[-1])] * l
        adj = [set() for _ in V]
        for u in range(len(V)):
            if V[u][0] is None: adj[u].add(V[u][1]); adj[V[u][1]].add(u)
        for u in core:
            for v in core:
                if V[u][0] != V[v][0]: adj[u].add(v)
        true = [sum(F(sum(v > k for v in adj[u]), len(adj[u])) for u in range(k + 1)) for k in range(len(V) - 1)]
        st = stars(a, b, o); mine = []
        for k, (c, g, d, rho) in enumerate(st): mine += [rho + F(r, d) for r in range(o[k][1], -1 if k < len(o) - 1 else 0, -1)]
        wrong += true != mine; ctl += true != [t + F(1, 10 ** 6) for t in mine]
        N = len(true); j = R.randint(1, N); x = F(j, N); n += 1; e = evaluate(a, b, o, j)
        c = Pos()
        for t in true:
            if t < x: c.mul((x / t).numerator, (x / t).denominator)
        d = c.ln() - e['C']; wrong += not d.lo <= 0 <= d.hi
        for old in (False, True):
            e = evaluate(a, b, o, j, old); d = e['B'] + e['before'] + e['after'] + (e['net_z'] if old else e['cost_z']) + e['Lm'] - e['C']; wrong += d.hi < 0
        srt = sorted(true); p = F(1); ok = True
        for i, t in enumerate(srt, 1): p *= N * t / i; ok &= p >= 1
        wrong += all_j(a, b, o)[0] != ok
        e = evaluate(a, b, o, j); wrong += (e['Gz'] - e['cost_z'] - e['after']).negative()      # Proposition A.3
    print('orders %d: failures %d (control, rates changed by 10^-6: %d)' % (n, wrong, ctl)); sys.exit(1 if bad or wrong else 0)


if __name__ == '__main__':
    mode = sys.argv[1] if len(sys.argv) > 1 else ''
    selftest() if mode == 'selftest' else main(mode == 'control')
