"""Check switch brackets and the translation term with exact arithmetic."""
from fractions import Fraction as F
from math import factorial


def require(statement):
    if not statement:
        raise ArithmeticError("comparison failed")


def angle_sign(k, b, c):
    # Sign of k sin(kc/2) - b cos(kc/2). All calls have 0 < kc/2 < 1.
    x = k*c/2
    require(0 < x < 1)
    sums = []
    for d in (0, 1):
        terms = [(-1)**j * x**(2*j+d) / factorial(2*j+d) for j in range(12)]
        sums.append((sum(terms), sum(terms[:-1])))
    co, si = sums
    return k*si[0]-b*co[1], k*si[1]-b*co[0]


def decay_sign(p, b, h, length):
    # Multiply the right logarithmic slope minus b by a positive factor.
    x = 2*p*length
    require(0 < p < b < h and 0 < x < 30)
    partial = sum(x**j / factorial(j) for j in range(31))
    upper = partial + x**31 / factorial(31) / (1-x/32)
    return tuple((p+b)*(h-p) - (b-p)*(h+p)*e for e in (upper, partial))


def certify(b, h, kap, c, k0, k1, p0, p1, low, high):
    require(angle_sign(k0, b, c)[1] < 0 < angle_sign(k1, b, c)[0])
    require(decay_sign(p0, b, h, 1-c)[1] < 0 < decay_sign(p1, b, h, 1-c)[0])
    require(low <= (kap*p0**2-k1**2)/(kap+1))
    require((kap*p1**2-k0**2)/(kap+1) <= high)
    print(b, h, "sigma in", k0, k1, "p_c in", p0, p1, "q_c in", low, high)


def propagation(b, h, p, k, x, y, z):
    # x,y are exterior exponentials, z is tan(kc/2).
    u, v = F(1), F(b)
    def outside(u, v, t):
        co, sh = (t+1/t)/2, (t-1/t)/2
        return co*u+sh*v/p, p*sh*u+co*v
    u, v = outside(u, v, x)
    co, si = (1-z*z)/(1+z*z), 2*z/(1+z*z)
    u, v = co*u+si*v/k, -k*si*u+co*v
    u, v = outside(u, v, y)
    return v+h*u


def translation(b, h, p, k, x, y, z):
    first = (b+p)*(h-p)*x/y
    second = (b-p)*(h+p)*y/x
    return (p*p+k*k)*2*z*(first+second)/(4*p*p*k*(1+z*z))


def test():
    certify(3, 9, 4, F(1, 2), F(30854, 10000), F(30855, 10000),
            F(28182, 10000), F(28183, 10000), F(4449, 1000), F(4451, 1000))
    certify(6, 12, 2, F(1, 4), F(61708, 10000), F(61709, 10000),
            F(59995, 10000), F(59996, 10000), F(113, 10), F(1131, 100))
    count = 0
    for b, h in [(0, 0), (0, 4), (2, 2), (2, 4), (4, 2)]:
        for p in range(1, 6):
            for k in (1, 3, 5):
                for z in (F(1, 3), F(1), F(2)):
                    for x in (F(1), F(2), F(3), F(4), F(12)):
                        y = 12/x
                        args = (b, h, p, k)
                        delta = propagation(*args, x, y, z) - propagation(*args, F(1), F(12), z)
                        predicted = translation(*args, x, y, z) - translation(*args, F(1), F(12), z)
                        require(delta == predicted)
                        count += 1
    print(count, "exact residual differences agree")
    for label, predicate in [
        ("wrong sign of translation", delta == -predicted),
        ("flat branch lost", propagation(2, 2, 2, 2, F(3), F(4), F(1)) != 0),
        ("wrong ordering at p=2", decay_sign(F(2), 3, 9, F(1, 2))[0] >= 0),
    ]:
        require(not predicate)
        print("rejected:", label)


if __name__ == "__main__":
    test()
