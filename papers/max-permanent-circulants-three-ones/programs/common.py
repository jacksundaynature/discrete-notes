"""Exact tools for AMR-2026-085. Standard library only; every bound is an integer or a Fraction."""
from fractions import Fraction as F
from math import comb, isqrt
u, v = [3, 1, 1], [3, 0, 2]
for t in range(3, 1200):
    u.append(u[-1] + u[-3]); v.append(v[-2] + v[-3])
p = [2 + x + y for x, y in zip(u, v)]
RHO = F(1465571231876768, 10**15)              # lower bound of the root rho of x^3=x^2+1
assert RHO**3 - RHO**2 - 1 < 0

def norm(x, y): return x*x + x*y + y*y

def lattices(n):
    """all lattices of index n in Z^2, by the basis (a,0),(b,d)"""
    for d in range(1, n + 1):
        if n % d == 0:
            for b in range(n // d): yield n // d, b, d

BALL = sorted((norm(x, y), x, y) for x in range(-6, 7) for y in range(-6, 7) if 0 < norm(x, y) <= 25)
def min_norm(a, b, d):
    """minimum norm if it is at most 25, otherwise 26. N(x,y)>=3x^2/4, so the box [-6,6]^2 is enough."""
    for N, x, y in BALL:
        if y % d == 0 and (x - (y // d) * b) % a == 0: return N
    return 26

def outward(x, up, bits=200):
    k = x.numerator * 2**bits // x.denominator
    return F(k + (1 if up else 0), 2**bits)
def _log_near_1(q):
    """enclosure for 2/3<=q<=4/3: log q = 2(z+z^3/3+...), z=(q-1)/(q+1), with the remainder bound"""
    z = (q - 1) / (q + 1); s = F(0); r = 45; w = z
    for j in range(r):
        s += w / (2*j + 1); w = outward(w * z * z, False, 400)
    e = 2 * abs(z)**(2*r + 1) / ((2*r + 1) * (1 - z*z)) + F(1, 2**380)
    return outward(2*s - e, False), outward(2*s + e, True)
_a, _b = _log_near_1(F(4, 3)), _log_near_1(F(2, 3))
LOG2 = (_a[0] - _b[1], _a[1] - _b[0])         # log 2 = log(4/3)-log(2/3)
def log_bounds(q):
    """rational lower and upper bound of log q for a positive rational q"""
    q = F(q); e = q.numerator.bit_length() - q.denominator.bit_length(); m = q / F(2)**e
    while m > F(4, 3): m /= 2; e += 1
    while m < F(2, 3): m *= 2; e -= 1
    lo, hi = _log_near_1(outward(m, False, 400))[0], _log_near_1(outward(m, True, 400))[1]
    return (lo + e*LOG2[0], hi + e*LOG2[1]) if e >= 0 else (lo + e*LOG2[1], hi + e*LOG2[0])

# --- cosines in fixed point -------------------------------------------------------------------------------------
W = 160                                         # unit 2^-160
def _atan_inv(k):
    s = 0; t = (1 << W) // k; j = 0
    while t: s += (-1)**j * (t // (2*j + 1)); t //= k*k; j += 1
    return s
PI = 16 * _atan_inv(5) - 4 * _atan_inv(239)     # error less than 2^13 units (at most 2 units per term)
PAD = 1 << 32                                   # 2^-128
def cosines(n):
    """integers c[k], k=0..2n-1, with |c[k]*2^-160 - cos(pi k/n)| < 2^-128.
    Error, in units: x has at most 2^13+1, x^2 at most 2^16+1. In the Taylor series a term arises from the one before
    by the factor x^2/((2j+1)(2j+2)); the products of consecutive factors are at most 4.94, and their sums at most 13.
    With terms at most 4.94 and fewer than 60 terms, the total is below 60*13*(5*(2^16+1)+2) < 2^29 units."""
    half = []
    for k in range(n + 1):
        x = PI * k // n; x2 = x*x >> W; t = 1 << W; s = 0; j = 0
        while t:
            s += t if j % 2 == 0 else -t
            t = (t * x2 >> W) // ((2*j + 1) * (2*j + 2)); j += 1
        assert j < 60; half.append(s)
    return half + [half[2*n - k] for k in range(n + 1, 2*n)]

def det_bounds(L, c, lower=False):
    """For the four sign characters eps of L: bounds of D_eps^2 in units 2^-160, always rounded up (or down).
    |1+z+w|^2 = 3+2cos(A)+2cos(B)+2cos(A-B), and A, B are multiples of pi/n."""
    a, b, d = L; n = a*d; out = []; sg = -1 if lower else 1
    for e1 in (0, 1):
        for e2 in (0, 1):
            P = 1 << W
            for i in range(a):
                A = d * (2*i + e1); base = (3 << W) + 2*c[A % (2*n)] + sg * 6 * PAD
                for j in range(d):
                    B = a * (2*j + e2) - b * (2*i + e1)
                    f = base + 2 * (c[B % (2*n)] + c[(A - B) % (2*n)])
                    P = (P * f >> W) + 1 if not lower else (P * f >> W if f > 0 else 0)
            out.append(P)
    return out

def permanent(rows):
    n = len(rows); dp = {0: 1}
    for r in rows:
        nd = {}
        for s, k in dp.items():
            for j in r:
                if not s >> j & 1: nd[s | 1 << j] = nd.get(s | 1 << j, 0) + k
        dp = nd
    return dp.get((1 << n) - 1, 0)
