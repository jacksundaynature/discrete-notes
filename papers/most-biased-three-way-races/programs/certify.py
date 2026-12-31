"""Integer enclosures for prime-power sums and lower bounds on lost mass."""
from math import gcd, isqrt

S = 10**12
N = 65536


def up(x, y):
    return (x + y - 1) // y


def log_floor(n):
    k = n.bit_length() - 1
    a = n - 2**k
    b = n + 2**k
    return sum(2*S*a**j // (j*b**j) for j in range(1, 32, 2)) + k*log_two


log_two = sum(2*S // (j*3**j) for j in range(1, 32, 2))
logarithm = [0] + [log_floor(n) for n in range(1, N+1)]
slack = 400


def powers():
    sieve = bytearray(N+1)
    for p in range(2, N+1):
        if sieve[p]:
            continue
        for i in range(p, N+1, p):
            sieve[i] = 1
        x = p
        while x <= N:
            yield p, x
            x *= p


terms = list(powers())


def bounds(q, targets=None):
    lower = logarithm[q] - 241510*S//100000
    upper = logarithm[q] + slack - 241509*S//100000 + 4*S//10000
    phi, roots = q, 1
    local = {}
    conductor = {}
    n = q
    while n > 1:
        p = next(j for j in range(2, n+1) if n % j == 0)
        lower -= up(logarithm[p]+slack, p-1)
        upper -= logarithm[p]//(p-1)
        phi = phi//p*(p-1)
        power = 1
        while n % p == 0:
            n //= p
            power *= p
            conductor[power] = up(logarithm[p]+slack, power-power//p)
        local[p] = power
        roots *= gcd(2, p-1) * (1 if p != 2 else min(4, power//2))

    sums = [0]*q
    diag = 0
    for p, x in terms:
        P = local.get(p, 1)
        m = q//P
        den = x*(N-1)*(P-P//p)
        coeff = up((logarithm[p]+slack)*(N-x), den)
        for i in range(x % m, q, m):
            sums[i] += coeff
        if x % m == 1 % m:
            diag += logarithm[p]*(N-x)//den
    # Each off-diagonal lower contribution can be discarded.
    low = 2*phi*(lower-2*sums[1])*255//257
    peak = 0
    for u in targets or range(2, q):
        if gcd(u, q) != 1:
            continue
        term = sums[u] + sums[pow(u, -1, q)]
        term += conductor.get(q//gcd(q, u-1), 0)
        if u == q-1:
            term += log_two+slack
        peak = max(peak, term)
    high = up(2*phi*(upper-2*diag+peak)*257, 255)
    return low, high, roots


def exp_minus(x):
    # Reciprocal of a lower Taylor sum for exp(x/S).
    term = total = S
    for j in range(1, 65):
        term = term*x//(j*S)
        total += term
    return up(S*S, total)


def loss(low, high, roots):
    if low <= 0 or high >= 2*low:
        return 0
    m = up(256*S*S, 4*low-high)
    if 2*m >= S:
        return 0
    c = S-up(high*S, 2*low)
    d = isqrt(roots**2*S**3//low)+1
    error = up(m, 4)+up(55*m*m, 100*S)+exp_minus(8*S*S//(3*m))
    error += up(10*S*exp_minus(5*(S-2*m)*S//(4*m)), 21*(S-2*m))
    if error >= S:
        return 0
    area = 0
    for i in range(1, 301):
        if i*S < 100*d:
            continue
        alpha = isqrt(2*S*(i*S-100*d)//i)
        angle = alpha + min(alpha, c)
        mass = exp_minus(i*i*S//20000) - exp_minus((i+1)**2*S//20000)
        # Allow 1e-8 for the inner exponential.
        mass -= 10000
        mass -= up(error*(2*i+1), 20000)
        area += angle*max(0, mass)
    return area*7//(44*S)


def check():
    assert sorted({x*x % 120 for x in range(120) if gcd(x, 120)==1}) == [1, 49]
    for b in (59, 71):
        assert b*b % 120 == 1
        v = bounds(120, [b])[1]
        print("Witness ratio", b, "upper variance in millionths", up(v, 10**6))
        assert v < 51*S
    remaining = []
    for q in range(120, 1000):
        if q % 4 == 2:
            continue
        low, high, roots = bounds(q)
        if q == 120:
            assert roots == 16
            continue
        if loss(low, high, roots) <= S//20:
            remaining.append(q)
    print("Remaining above 120", remaining)
    assert len(remaining) == 41 and max(remaining) == 420
    assert loss(*bounds(420)) <= S//20 and loss(*bounds(421)) > S//20
    assert bounds(120, [11])[1] >= 51*S
    print("Stronger elimination and adverse variance controls rejected")


if __name__ == "__main__":
    check()
