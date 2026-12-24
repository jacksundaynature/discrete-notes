# The numerical conditions in the proof of Theorem 7.1 (graphs with more than 300000 vertices), in interval arithmetic.
# Intervals of 50-digit decimals, rounded outwards; exp, ln and sqrt of the decimal module are correctly rounded,
# so one unit in the last place is added on both sides.  All inputs are exact rational numbers.
# By the monotonicity statements in Section 7 it is enough to check the conditions at N = N0.
# Usage: python3 large_n_conditions.py
from decimal import Decimal as D, Context, ROUND_FLOOR, ROUND_CEILING, ROUND_HALF_EVEN
LO = Context(prec=50, rounding=ROUND_FLOOR); HI = Context(prec=50, rounding=ROUND_CEILING); NR = Context(prec=50, rounding=ROUND_HALF_EVEN)

class I:
    """closed interval [lo, hi]"""
    def __init__(s, lo, hi=None):
        s.lo = D(lo); s.hi = D(lo if hi is None else hi); assert s.lo <= s.hi
    def __add__(s, o): o = iv(o); return I(LO.add(s.lo, o.lo), HI.add(s.hi, o.hi))
    def __sub__(s, o): o = iv(o); return I(LO.subtract(s.lo, o.hi), HI.subtract(s.hi, o.lo))
    def __mul__(s, o):
        o = iv(o); p = [(a, b) for a in (s.lo, s.hi) for b in (o.lo, o.hi)]
        return I(min(LO.multiply(a, b) for a, b in p), max(HI.multiply(a, b) for a, b in p))
    def __truediv__(s, o):
        o = iv(o); assert o.lo > 0 or o.hi < 0; p = [(a, b) for a in (s.lo, s.hi) for b in (o.lo, o.hi)]
        return I(min(LO.divide(a, b) for a, b in p), max(HI.divide(a, b) for a, b in p))
    __radd__ = __add__; __rmul__ = __mul__
    def __rsub__(s, o): return iv(o) - s
    def __rtruediv__(s, o): return iv(o)/s
    def mono(s, f): return I(NR.next_minus(f(s.lo)), NR.next_plus(f(s.hi)))      # for increasing f
    def ln(s): return s.mono(NR.ln)
    def exp(s): return s.mono(NR.exp)
    def sqrt(s): return s.mono(NR.sqrt)
def iv(x): return x if isinstance(x, I) else I(x)
def frac(a, b): return iv(a)/iv(b)

# Lower bound for Euler's constant: H_k - ln k - 1/k = H_{k-1} - ln k increases to it.
_h = iv(0)
for _j in range(1, 10000): _h = _h + frac(1, _j)
GAMMA = D('0.577'); assert (_h - iv(10000).ln()).lo > GAMMA

def conditions(N0, d1=(15, 100), d2=(40, 100), x0=(1247, 100), groups=3, factor=(1, 1)):
    """name -> interval for the margin (lower end positive: the condition is proved); groups, factor: only for the controls"""
    N = iv(N0); L = N.ln(); out = {}; d1 = frac(*d1); d2 = frac(*d2); x0 = frac(*x0); factor = frac(*factor)
    def K(m):                                   # the constant of Lemma 7.5
        d = N - m; k2 = 2*d/(N - 2*m - 1); kappa = (1 + k2)*d/(d - m)
        den = (d - m)/(1 + k2) - 1 - kappa; assert den.lo > 0
        r = 1 - m/d; return factor*d/den/(r*r*r)
    def HD(delta): return ((1 - delta)*N).ln() + GAMMA      # lower bound for H_D, D = (1-delta)N
    # m = 1
    d = N - 1; k2 = factor*2*d/(N - 3); g = d/50
    out['(7.5) m=1, a<D/25'] = (d/(d/25 + 1)).ln() - 1 - k2
    out['(7.6) m=1, a>=D/25'] = g*(1 - frac(183, 100)/d.sqrt()) - 1 - k2*50/49
    # 2 <= m <= d1 N
    k1 = K(d1*N); h = frac(5, 2)
    out['(7.7)'] = HD(d1) - k1 - frac(7, 2)
    out['(7.8) m=2'] = HD(100/N) - 2*(K(iv(2)) + h) - 1
    out['(7.8) 3<=m<=100'] = HD(100/N) - frac(3, 2)*(K(iv(100)) + h) - frac(1, 2)
    out['(7.8) m>100'] = HD(d1) - frac(101, 100)*(k1 + h) - frac(1, 100)
    # d1 <= m/N <= d2, in 2000 intervals [p,q]
    steps = 2000; worst = None
    for i in range(steps):
        p = d1 + (d2 - d1)*i/steps; q = d1 + (d2 - d1)*(i + 1)/steps
        margin = p*L + GAMMA - (4*factor*q + 1/N + (1 - p)*(1 + (1 - q + q*K(q*N)).ln()))
        if worst is None or margin.lo < worst.lo: worst = margin
    out['(7.9)'] = worst
    out['m/2 >= H_N'] = d1*N/2 - L - 1
    # all degrees at most cN, c = 1-d2.  psi = E(S-x0)^+ and P(S>x0) by uniformization with rate 1/(1-c) (Poisson parameter mu);
    # state[j] = probability that j phases are over after i events.  Omitted: at most P(Poisson(mu)>i) <= w*r/(1-r), r = mu/(i+1).
    c = 1 - d2; means = [c]*groups + [1 - c]*groups; mu = x0/(1 - c); move = [(1 - c)/a for a in means]
    state = [iv(1)] + [iv(0)]*(len(means) - 1); w = (0 - mu).exp(); acc = [w*s for s in state]; i = 0
    while i < 2*mu.hi or w.hi > D(10)**-40:
        i += 1
        state = [state[j]*(1 - move[j]) + (state[j-1]*move[j-1] if j else 0) for j in range(len(means))]
        w = w*mu/i; acc = [a + w*s for a, s in zip(acc, state)]
    r = mu/(i + 1); omitted = I(0, (w*r/(1 - r)).hi)
    rest = [sum(means[j:], iv(0)) for j in range(len(means))]
    psi = sum((a*b for a, b in zip(acc, rest)), iv(0)) + omitted*rest[0]; tail = sum(acc, iv(0)) + omitted
    out['(7.10)'] = L + GAMMA - x0 - N*psi
    out['(7.11)'] = 1 - psi/tail
    return out

if __name__ == '__main__':
    print('N0 = 300000: certified lower bounds for the margins')
    for name, m in conditions(300000).items():
        print('  %-20s %s   (width of the interval %.1e)' % (name, m.lo.quantize(D('0.000001'), rounding=ROUND_FLOOR), m.hi - m.lo))
        assert m.lo > 0
    print('all conditions proved')
    print('controls (some conditions must be refuted):')
    for name, r in (('N0 = 250000', conditions(250000, x0=(1235, 100))),
                    ('constants K, K_2 and 4 multiplied by 1.3', conditions(300000, factor=(13, 10))),
                    ('four groups in Lemma 7.6 instead of three', conditions(300000, groups=4))):
        print('  %s: refuted %s' % (name, [k for k, v in r.items() if v.hi < 0]))
