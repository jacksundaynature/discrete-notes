"""Rigorous integer/Decimal certificate for the 18 exceptional parameter pairs.

All normalized model entries are rounded DOWN to multiples of 10^-12.
Logarithms are enclosed using directed Decimal division, correctly rounded ln,
and one outward ulp. All subsequent margin computations use integer bounds.
The tail proof uses the frozen entries at D for every larger degree.
"""
import json
from decimal import Decimal, localcontext, ROUND_FLOOR, ROUND_CEILING
from fractions import Fraction as F
from functools import lru_cache
from math import isqrt

W = 10**12
Q = 10**18
QW = Q//W
PAIRS = {2: (1, 2), 3: (1, 2, 3), 4: (1, 2, 3, 4),
         5: (3, 4, 5), 6: (5, 6), 7: (6, 7), 8: (8,), 9: (9,)}


@lru_cache(None)
def logs(a, b=1):
    """Return integer lower/upper bounds for Q*ln(a/b), a,b>0."""
    assert a > 0 and b > 0
    if a == b:
        return 0, 0
    with localcontext() as ctx:
        ctx.prec = 70
        ctx.rounding = ROUND_FLOOR
        lo = Decimal(a)/Decimal(b)
        ctx.rounding = ROUND_CEILING
        hi = Decimal(a)/Decimal(b)
        lo = lo.ln().next_minus()
        hi = hi.ln().next_plus()
        ctx.rounding = ROUND_FLOOR
        lower = int((lo*Q).to_integral_value(rounding=ROUND_FLOOR))
        ctx.rounding = ROUND_CEILING
        upper = int((hi*Q).to_integral_value(rounding=ROUND_CEILING))
    assert lower <= upper and upper-lower <= 2
    return lower, upper


def fixed(r):
    return r.numerator*W//r.denominator


@lru_cache(None)
def xlower(M, c, R, D, g):
    d = M+c
    a = F(R, d)-F(R, D)
    b = F((M-R)*R, d)
    ell = F(g, 8)+F(R, D)
    if ell*ell >= a*b:
        value = (ell+a)*(ell+b)/ell
        return fixed(value)
    rad = a*b
    root = isqrt(rad.numerator*W*W//rad.denominator)
    return fixed(a+b)+2*root


@lru_cache(None)
def rational(x, d):
    assert isinstance(x, F)
    return x


def shapes(total, count, cap):
    if not count:
        if not total:
            yield ()
        return
    for c in range(min(total, cap), -1, -1):
        for rest in shapes(total-c, count-1, c):
            yield (c,)+rest


def cases(M, c, C):
    d = M+c
    m = M+1
    for R0 in range(C+1):
        t = min(R0, M-1)
        yield (0, [], [('X', R, F(0)) for R in range(1, t+1)]
               +[F(R, d) for R in range(t+1, R0+1)]
               +[F(M, d)]*(C-R0), None, (1, R0))
    for p0 in range(2, m):
        before = sorted((F(p*(m-p), d), m-p) for p in range(1, p0))
        for g in range(8):
            x0, x1 = F(g, 8), F(g+1, 8)
            for R0 in range(C+1):
                t = min(R0, M)
                k = min(t, p0-1)
                los = [('L', v, min(M, b+t), x1) for v, b in before[k:]]
                ex = ([v for v, _ in before[:k]]
                      +[('X', R, x0) for R in range(1, t-k+1)]
                      +[x0+F(R, d) for R in range(t+1, R0+1)]
                      +[min(F(M+1, d), x0+F(M, d))]*(C-R0))
                yield 0, los, ex, None, (p0, R0, g)
    core = [F(p*(m-p), d) for p in range(1, m)]
    for R0 in range(1, C+1):
        yield (M, [], core+[('Y', R) for R in range(1, R0+1)]
               +[F(M+1, d)]*(C-R0), None, (m, R0))
    for sh in shapes(C-c, M-1, c):
        ex = core+[F(M+r, d) for ci in (c,)+sh for r in range(1, ci+1)]
        yield M, [], ex, sh, (m, 0)


def entries(M, c, descriptors, D):
    out = []
    for x in descriptors:
        if isinstance(x, tuple):
            if x[0] == 'X':
                out.append(xlower(M, c, x[1], D, int(8*x[2])))
            else:
                out.append(fixed(1-F(M, D)+F(x[1], M+c)))
        else:
            out.append(fixed(rational(x, M+c)))
    return sorted(out)


def losses(M, c, descriptors, D):
    factors = []
    thresholds = []
    for _, v, b, x1 in descriptors:
        v = rational(v, M+c)
        cap = min(F(1), F(int(8*x1), 8)+F(b, D))
        if v < cap:
            factors.append(fixed(v/cap))
            thresholds.append(fixed(v))
    return sum(logs(f, W)[0] for f in factors), min(thresholds) if thresholds else None


def direct(C, mis, loss, lo, ys, D):
    N = D+C
    i = e = 0
    s = 0
    ratio = logs(N, D)[0]
    best = None
    for j in range(1, N+1):
        if e < len(ys) and (i == D-mis or ys[e]*D <= (i+1)*W):
            s += logs(ys[e], W)[0]+logs(D)[0]
            e += 1
        else:
            i += 1
            s += logs(i)[0]
        s += ratio-logs(j)[1]
        active = lo is not None and (i+1)*W >= lo*D
        if e or active:
            value = s+(loss if active else 0)
            best = value if best is None else min(best, value)
    assert best is not None
    return best


def upper_H(e, C, eta, u, v):
    # Upper envelope H=e*ln(min(w+eta,1))-C*w, w scaled by W.
    # Above 1-eta this envelope decreases. If u already exceeds that
    # point, the untruncated logarithm at u is still conservative.
    v = max(u, min(v, W-eta))
    if e*W <= C*(u+eta):
        return e*logs(u+eta, W)[1]-C*u*QW
    if e*W >= C*(v+eta):
        return e*logs(v+eta, W)[1]-C*v*QW
    return e*logs(e, C)[1]-e*Q+C*eta*QW


def tail(C, mis, loss, lo, ys, D):
    N = D+C
    s = 0
    best = None
    for e in range(len(ys)+1):
        if e:
            s += logs(ys[e-1], W)[0]
        a = max(0, (min(ys[e-1]*D, W*(D-mis))-W)//N) if e else 0
        b = min(ys[e], W) if e < len(ys) else W
        eta = ((e+1)*W+2*N-1)//(2*N)
        for active in (False, True):
            if active:
                if lo is None:
                    continue
                u = max(a, (lo*D-W)//N)
                v = b
            else:
                if not e:
                    continue
                u = a
                v = min(b, lo) if lo is not None else b
            if u > v:
                continue
            value = s+(loss if active else 0)-upper_H(e, C, eta, u, v)
            best = value if best is None else min(best, value)
    assert best is not None
    return best


def verify(M, c, C, mis, los, ex):
    D = M+c
    bad = []
    best = None
    while True:
        ys = entries(M, c, ex, D)
        loss, lo = losses(M, c, los, D)
        T = tail(C, mis, loss, lo, ys, D)
        if T > 0:
            return min(best, T) if best is not None else T, D, bad
        margin = direct(C, mis, loss, lo, ys, D)
        if margin <= 0:
            bad.append(D)
        else:
            best = min(best, margin) if best is not None else margin
        D += 1
        assert D < 2000


if __name__ == '__main__':
    records = []
    todo_all = set()
    for M, values in PAIRS.items():
        for c in values:
            seen = set()
            todo = set()
            count = 0
            best = None
            maxD = 0
            for C in range(c, M*c+1):
                for mis, los, ex, sh, lab in cases(M, c, C):
                    key = (C, mis, tuple(map(str, los)), tuple(sorted(map(str, ex))))
                    if key in seen and sh is None:
                        continue
                    seen.add(key)
                    value, D, bad = verify(M, c, C, mis, los, ex)
                    count += 1
                    best = value if best is None else min(best, value)
                    maxD = max(maxD, D)
                    for d in bad:
                        todo.update((d-M, c)+t for t in
                                    ([sh] if sh is not None else shapes(C-c, M-1, c)))
            record = dict(M=M, c2=c, cases=count, minimum_integer_margin=best,
                          margin_scale=Q, maxD=maxD, todo=sorted(todo))
            records.append(record)
            todo_all.update(todo)
            print(json.dumps(record), flush=True)
    with open('certified_witnesses.json', 'w') as f:
        json.dump(dict(records=records, todo=sorted(todo_all)), f, indent=2)
    print('CERTIFIED CASES', sum(r['cases'] for r in records),
          'EXACT EXCEPTIONS', len(todo_all), 'LOG BOUNDS', logs.cache_info(), flush=True)
