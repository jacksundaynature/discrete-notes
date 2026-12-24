"""The finite conditions in the proof of Theorem 1.4 (Section 5.2), in exact arithmetic (integers and fractions).

usage: min_degree.py [DELTA EPS PHI [SMAX]]     default 45 29/500 6181/10000
DELTA: lower bound for all degrees.  PHI: upper bound for (sqrt(5)-1)/2.  SMAX: stop the check of (5.13) at s = SMAX (for a quick look; no proof)
Exit status 3 if a condition fails.
Costs are integers in units of 1/Q and rounded up; lower bounds for A_k are integers in units of 1/K and rounded down.
"""
import sys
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
    delta, eps, phi = (int(a[0]), F(a[1]), F(a[2])) if a else (45, F(29, 500), F(6181, 10000))
    smax = int(a[3]) if len(a) > 3 else None
    beta = F(4472, 10000)
    assert (2 * phi + 1) ** 2 > 5 and 5 * beta ** 2 < 1        # phi > (sqrt(5)-1)/2 and beta < 1/sqrt(5)
    theta = phi / (1 - eps)
    d = delta + 1
    five_thirds = up(F(5, 3))
    print('delta', delta, ' eps', eps, ' phi replaced by', phi, ' theta', theta)

    # (5.4)
    x = beta * delta - theta * (eps * delta - 1) - 1 / eps
    print('(5.4): difference of the two sides >= %.7f' % x)
    if x < 0 or eps * delta <= 1:
        fail('(5.4)')

    c = [F(m * (d - m), delta) for m in range(1, d)]
    r = [None] + [up(1 / (y - eps)) for y in c]                # costs of the numbers next to an end of an interval
    P = sum(r[1:])

    # G(ln)[k] >= G_ln(k/K) for k0 <= k <= K.  The maximum over mu >= k/K is attained at k/K or at a point c_m/2 >= 1/2.
    k0, half = int(eps * K), K // 2
    assert k0 == eps * K
    mus = [F(k, K) for k in range(k0, half + 1)] + [y / 2 for y in sorted(set(c))]
    table = [[up(1 / mu)] + [up(1 / max(mu, y - mu)) for y in sorted(c)] for mu in mus]
    memo = {}

    def G(ln):
        if ln not in memo:
            v = [sum(t[:ln]) for t in table]
            n = half - k0 + 1
            best = max(v[n - 1:])                              # used for all k >= K/2
            g = [None] * k0 + [0] * n + [best] * (K - half)
            for i in range(n - 1, -1, -1):
                best = max(best, v[i])
                g[k0 + i] = best
            memo[ln] = g
        return memo[ln]

    g = G(d)
    print('P_eps <= %.7f, G(eps) <= %.7f, G(1/2) <= %.7f' % (P / Q, g[k0] / Q, g[half] / Q))

    # (5.11): no small number
    if g[k0] > d * Q or 2 * P + g[k0] + five_thirds > 2 * d * Q:
        fail('(5.11)')

    # (5.12): short intervals
    gamma = floor((1 - theta) * Q)
    slack = []
    for s in range(d, 2 * d):
        R = sum(min(r[i] for i in (m, s - m) if i <= delta) for m in range(1, s))
        slack.append(gamma * s - R - five_thirds)
    print('(5.12): s = %d,...,%d, smallest difference %.7f' % (d, 2 * d - 1, min(slack) / Q))
    if min(slack) < 0:
        fail('(5.12)')

    # (5.14), (5.15): R <= C0 + Cs*s + Ch*h
    C0, Cs, Ch = F(2 * P - g[half]), F(g[half], d), F(0)
    for k in range(k0 + 1, half + 1):
        D = g[k - 1] - g[k]
        u, v = F(k, K) / (1 - eps), (F(k, K) - eps) / (1 - 2 * eps)
        C0 += D * (1 - v / d)
        Cs += D * (u + v) / d
        Ch += D * (2 - u - v) / d
    print('(5.14): C_s = %.10f, 1-theta-C_s = %.10f, C_h = %.7f, theta = %.7f' % (Cs / Q, (gamma - Cs) / Q, Ch / Q, theta))
    if Ch > theta * Q or Cs >= gamma:
        fail('(5.14)')
    s0 = ceil((C0 + five_thirds) / (gamma - Cs))
    print('(5.15) holds for s >= s_0 = %d; difference for s_0: %.10f' % (s0, ((gamma - Cs) * s0 - C0 - five_thirds) / Q))

    # (5.13): long intervals up to s_0.  For h0 <= h < h0+1 the bounds L_1, L_2 are used for h0+1 and the saving theta*h for h0.
    save = floor(theta * Q)
    en, ed = eps.numerator, eps.denominator
    last = min(s0, smax) if smax else s0
    bins = evaluations = 0
    worst = None
    for s in range(2 * d, last + 1):
        W = [(m, min(m + delta, s - 1 - delta)) for m in range(d, s - delta, d)]
        W = [(G(b - a + 1), (ed - en) * (a + 1), (ed - 2 * en) * (s - b)) for a, b in W]
        base = 2 * P + five_thirds - gamma * s
        full = base + sum(w[0][k0] for w in W)
        h0 = 0
        while full > save * h0:
            h = h0 + 1
            if s - 1 - h <= 0:
                fail('(5.13), h too large for s = %d' % s)
            e1, e2, z1, z2, z3 = (ed - en) * h, (ed - 2 * en) * h, ed * (s - h), ed * (s - 1 - h), en * (s - 1 - h)
            t = base
            for cost, y1, y2 in W:
                i = (y1 - e1) * K // z1
                j = (z3 + y2 - e2) * K // z2
                if j < i:
                    i = j
                t += cost[i if i > k0 else k0]
            y = save * h0 - t
            if worst is None or y < worst[0]:
                worst = y, s, h0
            if y < 0:
                fail('(5.13) for s = %d, h0 = %d' % (s, h0))
            bins += 1
            evaluations += len(W)
            h0 += 1
    print('(5.13): s = %d,...,%d, %d intervals for h, %d windows, smallest difference %.7f (s = %d, h0 = %d)' % ((2 * d, last, bins, evaluations, worst[0] / Q) + worst[1:]))
    print('STOPPED at SMAX, no proof' if last < s0 else 'all conditions hold')


if __name__ == '__main__':
    main()
