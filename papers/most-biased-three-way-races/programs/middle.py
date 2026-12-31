"""Sparse variance bounds for 1000 through 4999."""
from math import gcd
from certify import logarithm, slack, up, S, terms

# Upper modulus, lower correlation magnitude, upper amplitude square, upper shift.
rows = [(1320, 150, 930, 764), (1680, 210, 550, 676),
        (2040, 242, 380, 579), (2520, 247, 343, 515),
        (3360, 275, 265, 479), (4999, 298, 178, 383)]


def parameters(q, tight=False):
    x = logarithm[q]+slack
    h = x-slack-242*S//100
    n, phi, roots = q, q, 1
    extras = [0]*q
    cond = [0]*q
    while n != 1:
        p = next(i for i in range(2, n+1) if n % i == 0)
        h -= up(logarithm[p]+slack, p-1)
        phi = phi//p*(p-1)
        P = 1
        while n % p == 0:
            P *= p
            n //= p
            cost = up(logarithm[p]+slack, P-P//p)
            for i in range(1, P):
                if i % p:
                    extras[(1+i*(q//P)) % q] += cost
                    cond[(1+i*(q//P)) % q] += cost
        roots *= 2 if p != 2 else min(P//2, 4)
        m = q//P
        power = p
        while power <= q*q:
            amount = up(logarithm[p]+slack, (P-P//p)*power)
            for i in range(power % m, q, m):
                extras[i] += amount
            power *= p

    t = up(3*x*x+2*x*S+2*S*S, q*S)
    l = (h-2*extras[1]-t)*(q-1)//(q+1)
    if tight:
        # Count each conductor weight once and use Lambda(n) at ordinary
        # representatives (zero unless n is a prime power).
        ppow = {x for _, x in terms}
        ordw = [up(logarithm[i]+slack, i) if i in ppow else 0 for i in range(q)]
        peak = max(extras[i]+extras[pow(i, -1, q)]-cond[i]
                   + ordw[i] + ordw[pow(i, -1, q)]
                   + (up(logarithm[2]+slack, 2) if i == q-1 else 0)
                   for i in range(2, q) if gcd(i, q) == 1)
    else:
        for i in range(2, q):
            extras[i] += up(logarithm[i]+slack, i)
        extras[-1] += up(logarithm[2]+slack, 2)
        peak = max(extras[i]+extras[pow(i, -1, q)] for i in range(2, q) if gcd(i, q)==1)
    u = up((h+S//100+peak+t)*(q+1), q-1)
    return 2*phi*l, 2*phi*u, roots


def tests(data, a, m, d):
    l, u, r = data
    return (l > 0 and 1000*u <= 2*(1000-a)*l,
            256*10000*S <= m*(4*l-u), r*r*S*10**6 <= d*d*l)


for top, a, m, d in rows:
    print(top, a, m, d)
for q in range(1000, 5000):
    _, a, m, d = next(row for row in rows if q <= row[0])
    assert all(tests(parameters(q), a, m, d)), q
assert all(tests(parameters(9240, True), 410, 54, 489))
assert not tests(parameters(1320), 200, 930, 764)[0]
assert not tests(parameters(1680), 210, 450, 676)[1]
assert not tests(parameters(3480), 298, 178, 380)[2]
print("4000 moduli and modulus 9240 passed. Three tightened bounds rejected.")
