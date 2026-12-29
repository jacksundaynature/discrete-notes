"""Positive recursion for the lens. Fraction inputs keep all operations exact."""
from fractions import Fraction as Q


def coefficients(p, n, drop=False):
    # Divide the even binomial series by the odd one with its u removed.
    choose = [p/p]
    for k in range(1, 4*n+2):
        choose.append(choose[-1]*(p-k+1)/k)
    series = []
    for k in range(2*n+1):
        v = choose[2*k] - sum(choose[2*h+1]*series[k-h] for h in range(1, k+1))
        series.append(v/p)

    # Laurent coefficients of F^(2i). Indices are half the exponents.
    power = [p/p] + [0]*(2*n)
    rows = {}
    for degree in range(1, 2*n+1):
        power = [sum(power[k-h]*series[h] for h in range(k+1))
                 for k in range(2*n+1)]
        if degree % 2 == 0:
            i = degree//2
            rows[i] = {i-h: v for h, v in enumerate(power)}
    mass = {i: row[0] for i, row in rows.items()}
    transition = {}
    for i, row in rows.items():
        for j in rows:
            end = min(i, j) if drop else j
            transition[i, j] = sum(
                k*rows[j][k]*(row.get(k, 0)+row[-k])/j
                for k in range(1, end+1))
        assert all(transition[i,j] >= 0 for j in rows)
        if isinstance(p, Q):
            assert sum(transition[i,j] for j in rows) <= 1-mass[i]
    if not drop and isinstance(p, Q):
        for i, j in transition:
            assert j*transition[i,j] == i*transition[j,i]

    u = {(i, 0): mass[i] for i in rows}
    c = [p-p]
    for r in range(1, n+1):
        c.append(sum(mass[i]*u[i, r-i]/(2*i) for i in range(1, r+1)))
        for i in range(1, n-r+1):
            u[i, r] = sum(transition[i,j]*u[j,r-j] for j in range(1, r+1))
    return c


def log_interval(q):
    t = (q-1)/(q+1)
    lo = 2*sum(t**k/k for k in range(1, 121, 2))
    return lo, lo + 2*t**121/(121*(1-t*t))


def enclosure(c):
    assert all(isinstance(v, Q) for v in c)
    # Six times arcsin(1/2). Successive term ratios are below 1/4.
    term = Q(3)
    pi_low = Q(0)
    for k in range(60):
        pi_low += term
        term *= Q((2*k+1)**2, 8*(k+1)*(2*k+3))
    pi_high = pi_low + 4*term/3
    lo, hi = log_interval(Q(3))
    total = log_interval(Q(3, 2))[1]
    partial = sum(v/16**i for i, v in enumerate(c))
    tail = (total-sum(c))/16**len(c)
    assert lo > partial+tail and tail >= 0
    return 2*pi_low/(hi-partial), 2*pi_high/(lo-partial-tail)
