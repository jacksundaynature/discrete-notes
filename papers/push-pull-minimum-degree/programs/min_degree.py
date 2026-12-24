"""The finite conditions of Lemma 5.4, in exact arithmetic (integers and fractions).

usage: min_degree.py order|mean [DELTA EPS [C]]
order: theta = C/(1-EPS), kappa = 5/3, default 40 33/500 6181/10000; C is an upper bound for (sqrt(5)-1)/2; condition (5.4) is checked too
mean:  theta = C/(1-EPS), kappa = theta, default 28 9/100 1/2
DELTA is a lower bound for all degrees.  Exit status 3 if a condition fails.
Costs are integers in units of 1/Q and rounded up; lower bounds for A_k are integers in units of 1/K and rounded down.
"""
import sys
from bisect import bisect_left
from fractions import Fraction as F
from math import ceil, floor

Q, K = 10 ** 12, 1000


def up(x):
    return ceil(x * Q)


def fail(text):
    print('FAILS:', text)
    sys.exit(3)


def main():
    a = sys.argv[1:]
    mode = a[0]
    default = {'order': (40, F(33, 500), F(6181, 10000)), 'mean': (28, F(9, 100), F(1, 2))}[mode]
    delta, eps = (int(a[1]), F(a[2])) if len(a) > 1 else default[:2]
    C = F(a[3]) if len(a) > 3 else default[2]
    theta = C / (1 - eps)
    kappa = F(5, 3) if mode == 'order' else theta
    d = delta + 1
    print('%s: delta %d  eps %s  C %s  theta %s  kappa %s' % (mode, delta, eps, C, theta, kappa))
    if eps * delta <= 1 or eps > F(1, 3):
        fail('eps*delta > 1 and eps <= 1/3 are needed')
    if mode == 'order':
        beta = F(4472, 10000)
        assert (2 * C + 1) ** 2 > 5 and 5 * beta ** 2 < 1      # C > (sqrt(5)-1)/2 and beta < 1/sqrt(5)
        x = beta * delta - theta * (eps * delta - 1) - 1 / eps
        print('(5.4): difference of the two sides >= %.7f' % x)
        if x < 0:
            fail('(5.4)')

    c = [F(m * (d - m), delta) for m in range(1, d)]
    r = [None] + [up(1 / (y - eps)) for y in c]                # costs of the numbers next to an end of an interval
    P = sum(r[1:])
    five_thirds, kap = up(F(5, 3)), up(kappa)

    # G(ln)[k] >= G_ln(k/K) for k0 <= k <= top.  The maximum over mu >= k/K is attained at k/K or at a point c_m/2 >= k/K.
    k0, top = int(eps * K), floor((1 - eps) * K)
    assert k0 == eps * K
    cs, points = sorted(c), sorted({y / 2 for y in c})

    def row(mu):
        return [up(1 / mu)] + [up(1 / max(mu, y - mu)) for y in cs]
    grid, extra, memo = [row(F(k, K)) for k in range(k0, top + 1)], [row(x) for x in points], {}
    first = [bisect_left(points, F(k, K)) for k in range(k0, top + 1)]

    def G(ln):
        if ln not in memo:
            v = [sum(t[:ln]) for t in extra] + [0]
            for i in range(len(v) - 2, -1, -1):
                v[i] = max(v[i], v[i + 1])
            g, best = [None] * k0 + [0] * (top - k0 + 1), 0
            for k in range(top, k0 - 1, -1):
                best = max(best, sum(grid[k - k0][:ln]), v[first[k - k0]])
                g[k] = best
            memo[ln] = g
        return memo[ln]

    g = G(d)
    print('P_eps <= %.7f, G(eps) <= %.7f, G(1-eps) <= %.7f' % (P / Q, g[k0] / Q, g[top] / Q))

    # (5.11): no small number, n >= 2 delta+2
    if g[k0] > d * Q or 2 * P + g[k0] + five_thirds > 2 * d * Q:
        fail('(5.11)')

    # (5.12): short intervals; the case of no small number and n <= 2 delta+1 has 5/3 in place of theta*s+kappa
    gamma = floor((1 - theta) * Q)
    slack, slack0 = [], []
    for s in range(d, 2 * d):
        R = sum(min(r[i] for i in (m, s - m) if i <= delta) for m in range(1, s))
        slack.append(gamma * s - R - kap)
        slack0.append(s * Q - R - five_thirds)
    print('(5.12): s = %d,...,%d, smallest difference %.7f' % (d, 2 * d - 1, min(slack) / Q))
    if min(slack) < 0 or min(slack0) < 0:
        fail('(5.12)')

    # (5.14), (5.15): R <= C0 + Cs*s + Ch*h
    C0, Cs, Ch = F(2 * P - g[top]), F(g[top], d), F(0)
    for k in range(k0 + 1, top + 1):
        D = g[k - 1] - g[k]
        u, v = F(k, K) / (1 - eps) / 2, (F(k, K) - eps) / (1 - 2 * eps) / 2
        C0 += D * (1 - v / d)
        Cs += D * (u + v) / d
        Ch += D * (2 - u - v) / d
    print('(5.14): C_s = %.10f, 1-theta-C_s = %.10f, C_h = %.7f, theta = %.7f' % (Cs / Q, (gamma - Cs) / Q, Ch / Q, theta))
    if Ch > theta * Q or Cs >= gamma:
        fail('(5.14)')
    s0 = ceil((C0 + kap) / (gamma - Cs))
    print('(5.15) holds for s >= s_0 = %d' % s0)

    # (5.13): long intervals up to s_0.  For h0 <= h < h0+1 the bounds L_1, L_2 are used for h0+1 and the saving theta*h for h0.
    save = floor(theta * Q)
    en, ed = eps.numerator, eps.denominator
    bins = evaluations = 0
    worst = None
    for s in range(2 * d, s0 + 1):
        W = []
        for m in range(d, s - delta, d):
            m2 = min(m + delta, s - 1 - delta)
            W.append((G(m2 - m + 1), m, min(m, s - m2)))
        base = 2 * P + kap - gamma * s
        full = base + sum(w[0][k0] for w in W)
        h0 = 0
        while full > save * h0:
            h = h0 + 1
            q = s - 1 - h
            if q <= 0:
                fail('(5.13), h too large for s = %d' % s)
            t = base
            for cost, m1, m in W:
                i = min((ed - en) * (2 * (m1 - h) + 1) * K // (ed * (s - h)), (en * q + 2 * (ed - 2 * en) * (m - h)) * K // (ed * q), top)
                t += cost[i if i > k0 else k0]
            y = save * h0 - t
            if worst is None or y < worst[0]:
                worst = y, s, h0
            if y < 0:
                fail('(5.13) for s = %d, h0 = %d: difference %.7f' % (s, h0, y / Q))
            bins += 1
            evaluations += len(W)
            h0 += 1
    print('(5.13): s = %d,...,%d, %d intervals for h, %d windows, smallest difference %.7f (s = %d, h0 = %d)' % ((2 * d, s0, bins, evaluations, worst[0] / Q) + worst[1:]))
    print('all conditions hold')


if __name__ == '__main__':
    main()
