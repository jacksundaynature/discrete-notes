"""Enclose the pgf and derivatives directly from the offspring probabilities."""
from fractions import Fraction as Q
from math import factorial

SCALE = 10**36
N = 380


def ceildiv(a, b):
    return -(-a // b)


def scaled(x):
    y = SCALE*x
    return y.numerator // y.denominator, ceildiv(y.numerator, y.denominator)


def exp_negative(x):
    if not 0 <= x <= 2:
        raise ValueError("exponent outside domain")
    terms = [(-x)**j / factorial(j) for j in range(45)]
    return scaled(sum(terms[:-1]))[0], scaled(sum(terms))[1]


def weights(s, lam):
    mu = (1+s)*(1-lam)
    lo, hi = exp_negative(mu)
    a, b = exp_negative(lam)
    result = [(lo, hi)]
    # Successively enclose exp(-mu-k*lam), then multiply by the exact prefactor.
    for k in range(1, N):
        lo, hi = lo*a//SCALE, ceildiv(hi*b, SCALE)
        c = mu*(mu+k*lam)**(k-1)/factorial(k)
        result.append((lo*c.numerator//c.denominator, ceildiv(hi*c.numerator, c.denominator)))
    return result


def evaluate(p, x, j=0):
    low, high = x
    if not 0 <= low <= high <= 4*SCALE//5 or j not in (0, 1, 2):
        raise ValueError("tail estimate unavailable")
    # The omitted terms are bounded by the largest weight k_(j) x^(k-j)
    # times the total probability. The weights decrease for k >= N.
    a = 0
    b = 0
    for k in range(N-1, j-1, -1):
        factor = (1, k, k*(k-1))[j]
        a = a*low//SCALE + factor*p[k][0]
        b = ceildiv(b*high, SCALE) + factor*p[k][1]
    # Add the uniform bound for the omitted terms after Horner evaluation.
    return a, b + ceildiv(SCALE * N**j * 4**(N-j), 5**(N-j))


def fixed_point(p):
    left, right = 0, 4*SCALE//5
    if evaluate(p, (right, right))[1] >= right:
        raise ArithmeticError("missing upper bracket")
    while right-left > 10**10:
        x = (left+right)//2
        a, b = evaluate(p, (x, x))
        if a > x:
            left = x
        elif b < x:
            right = x
        else:
            raise ArithmeticError("unresolved midpoint")
    return left, right


def sign(a, b):
    if a > 0:
        return "+"
    if b < 0:
        return "-"
    raise ArithmeticError("uncertain sign")


def show(n, places=12, upper=False):
    unit = SCALE//10**places
    k = ceildiv(n, unit) if upper else n//unit
    return f"{k//10**places}.{k%10**places:0{places}d}"


def check(lam, steps=0):
    p = weights(Q(3, 10), lam)
    q = fixed_point(p)
    g = evaluate(p, q, 1)
    d = evaluate(p, q, 2)
    if not 0 < g[0] <= g[1] < SCALE:
        raise ArithmeticError("multiplier")
    # Cross multiply f''(q) and f(0) by their positive denominators.
    curvature = sign(d[0]*(SCALE-q[1])-2*g[1]*(SCALE-g[0]),
                     d[1]*(SCALE-q[0])-2*g[0]*(SCALE-g[1]))
    origin = sign(p[0][0]*(SCALE**2-q[1]*g[1])-SCALE*q[1]*(SCALE-g[0]),
                  p[0][1]*(SCALE**2-q[0]*g[0])-SCALE*q[0]*(SCALE-g[1]))
    print("lambda", lam, "curvature", curvature, "origin", origin)
    if not steps:
        return curvature, origin
    x = (0, 0)
    signs = ""
    for n in range(1, steps+1):
        x = evaluate(p, x)
        # Compare x_n against q(1-g^n)/(1-q*g^n), increasing in q,
        # decreasing in g. Here g is the multiplier.
        def gap(y, z, v):
            return (y-z)*SCALE**(n+1) + z*(SCALE-y)*v**n
        signs += sign(gap(x[0], q[1], g[0]), gap(x[1], q[0], g[1]))
    print("generations 1 through", steps, signs)
    if lam == Q(308, 1000):
        a = ceildiv((q[1]-x[0])*SCALE**steps, g[0]**steps)
        b = q[0]*(SCALE-q[1])//SCALE
        print("q in", show(q[0]), show(q[1], upper=True))
        print("gamma in", show(g[0]), show(g[1], upper=True))
        print("normalized gap upper", show(a, 10, True), "limit lower", show(b, 10))
        if a >= b or signs != "+"*steps:
            raise ArithmeticError("uniform comparison failed")
    return signs


for low, high, index in [(3059587, 3059589, 0), (3143253, 3143255, 1)]:
    if check(Q(low, 10**7))[index] != "+" or check(Q(high, 10**7))[index] != "-":
        raise ArithmeticError("threshold bracket")
check(Q(308, 1000), 26)
switch = check(Q(312, 1000), 7)
if switch != "+++----":
    raise ArithmeticError("unexpected switch")
if check(Q(305, 1000), 40) != "+"*40 or check(Q(315, 1000), 40) != "-"*40:
    raise ArithmeticError("outer comparison")


def expect(actual, predicted):
    if actual != predicted:
        raise ValueError("sign pattern contradicted")


for predicted in ("+++++++", "++-----"):
    try:
        expect(switch, predicted)
    except ValueError:
        print("Rejected sign pattern at 0.312", predicted)
    else:
        raise ArithmeticError("false comparison accepted")
