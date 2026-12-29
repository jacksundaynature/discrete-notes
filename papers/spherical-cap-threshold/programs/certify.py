"""Fixed-point enclosures for the tilted cap test. Python 3.9+, no packages."""
from math import isqrt, cos, sin, sqrt, ceil, acos

S = 10**65


def check(ok, msg):
    if not ok:
        raise ValueError(msg)


class B:
    """Closed interval with integer endpoints in units of 1/S."""
    def __init__(self, a, b=None):
        self.a = a
        self.b = a if b is None else b
        check(self.a <= self.b, "empty interval")

    def __neg__(self):
        return B(-self.b, -self.a)

    def __add__(self, other):
        t = box(other)
        return B(self.a + t.a, self.b + t.b)

    __radd__ = __add__

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return other + (-self)

    def __mul__(self, other):
        if isinstance(other, int):
            return B(self.a*other, self.b*other) if other >= 0 else -self*(-other)
        v = (self.a*other.a, self.b*other.a, self.a*other.b, self.b*other.b)
        return B(min(v)//S, -(-max(v)//S))

    __rmul__ = __mul__

    def __truediv__(self, other):
        if isinstance(other, int):
            check(other > 0, "divisor")
            return B(self.a//other, -(-self.b//other))
        check(other.a > 0, "interval divisor")
        return self * B(S*S//other.b, -(-S*S//other.a))

    def __rtruediv__(self, other):
        return box(other)/self

    def root(self):
        return B(isqrt(self.a*S), isqrt(self.b*S)+1)

    def mid(self):
        return (self.a+self.b)/(2*S)


def box(x):
    return x if isinstance(x, B) else B(x*S)


def rat(a, b):
    return box(a)/b


def point(x):
    return rat(round(x*10**10), 10**10)


def arctan_inv(m):
    v = box(0)
    for j in range(55):
        v += rat((-1)**j, (2*j+1)*m**(2*j+1))
    return v+B(-1, 1)


PI = 16*arctan_inv(5)-4*arctan_inv(239)


def series(x, kind):
    # Through degree 42 or 43. The omitted alternating term is below 10^-41.
    check(0 <= x.a and x.b <= 2*S, "angle")
    u = -x*x
    t = x if kind == 'sin' else box(1)
    val = t
    for j in range(2, 43, 2):
        t = t*u/(j*(j+1) if kind == 'sin' else j*(j-1))
        val += t
    return val+B(-10**24, 10**24)


def exp(x):
    check(-1024*S <= x.a <= x.b <= 1024*S, "exp range")
    z = x/1024
    val = box(1)
    for j in range(48, 0, -1):
        val = 1+val*z/j
    val += B(-500, 500)  # e/49! < 5e-63
    for _ in range(10):
        val *= val
    return val


def wallis(N):
    if N.a>1000*S:
        # Average sqrt(1-sin^2 u) under the normalized cap density.
        mean = box(1)
        moment = box(1)
        coeff = box(1)
        for j in range(1, 9):
            moment *= (2*j-1)/(N+2*j)
            coeff = coeff*(2*j-3 if j>1 else 1)/(2*j)
            mean -= coeff*moment
        mean -= B(0,(moment*17/(N+18)).b)
        return (PI/((2*N+2)*mean)).root()
    if N.a == N.b and N.a % S == 0:
        p = N.a//S
        val = PI/2 if p % 2 == 0 else box(1)
        for j in range(2+p%2, p+1, 2):
            val = val*(j-1)/j
        return val
    M = N+20000
    low = (PI/(2*M+2)).root()
    high = (PI/(2*M+1)).root()
    a, b = low.a, high.b
    for _ in range(10000):
        a = a*M.b//(M.b-S)
        b = -(-b*M.a//(M.a-S))
        M -= 2
    return B(a, b)


def scaled_tail(N, c, s):
    # R_p = T_p / cos^p(x). Start with zero and the interval length as bounds.
    check(c.a > 0 and s.a > 0, "interior angle")
    if N.a>1000*S:
        # Repeated integration by parts with signed remainder.
        cot = c/s
        term = cot/(N+1)
        val = term
        for j in range(1, 17):
            term = -term*(2*j-1)*cot*cot/(N+2*j+1)
            val += term
        return val+B((-term*33*cot*cot/(N+35)).a,0)
    steps = ceil(36/s.mid()**2)
    lo, hi = 0, 2*S
    cc = c*c
    p = N+2*steps
    for _ in range(steps):
        p -= 2
        # R_p = c^2 R_(p+2) + (c^2 R_(p+2) + cs)/(p+1).
        u = cc.a*lo//S
        v = -(-cc.b*hi//S)
        lo = u+(u*S+c.a*s.a)//(p.b+S)
        hi = v-(-(v*S+c.b*s.b)//(p.a+S))
    return B(lo, hi)


def params(mode, j, n):
    N = n-2 if mode == 'single' else (n-1)*j-1
    rate = n+j if mode == 'single' else N*n/(n-2)
    return N, rate


def guess(mode, j, n):
    # Floating point selects a witness only. Search from the right.
    N, rate = params(mode, j, n)
    def slope(x):
        c, s = cos(x), sin(x)
        r = 0.
        for i in range(ceil(18/s**2), 0, -1):
            p = N+2*i
            r = (p*c*c*r+c*s)/(p-1)
        return rate*(s if mode == 'chord' else x)*r-1
    hi = min(1.56, sqrt(3*(rate/N-1)))
    if mode == 'chord':
        hi = acos(N/rate)
    lo = hi
    for i in range(1, 81):
        lo = hi*(1-i/100)
        if slope(lo)>0:
            break
    else:
        return None
    for _ in range(34):
        mid = (hi+lo)/2
        if slope(mid)>0:
            lo = mid
        else:
            hi = mid
    return point((lo+hi)/2)


def evaluate(N, rate, I, x, chord):
    check(0 < x.a <= x.b < PI.a//2, "angle outside domain")
    c, s = series(x, 'cos'), series(x, 'sin')
    R = scaled_tail(N, c, s)
    d = rate*(s if chord else x)
    v = rate*(1-c if chord else x*x/2)
    # Enclose cos(x)^N via -log cos(x) = 2 atanh((1-c)/(1+c)).
    z = (1-c)/(1+c)
    check(0 <= z.a and z.b < S, "log range")
    t = z*z
    term = z
    a = term
    for i in range(1, 300):
        term *= t
        a += term/(2*i+1)
        if term.b < 1000:
            break
    a += B(0, (term/(1-t)).b)
    power = exp(v-2*N*a)
    return R*power/I, d*R-1


def certify(mode, j, n, good):
    N, rate = params(mode, j, n)
    I = wallis(N)
    chord = mode == 'chord'
    x = guess(mode, j, n.mid())
    if x is None:
        # The tangent to the concave F' can certify a globally negative slope.
        check(good, "missing positive witness")
        for i in range(1, 150):
            z = rat(i, 100)
            c, s = series(z, 'cos'), series(z, 'sin')
            h = box(1)/scaled_tail(N, c, s)
            d = rate*(s if chord else z)-h
            dd = rate*(c if chord else 1)-h*(h-N*s/c)
            if (d-dd*z).b < 0 and (d+dd*(PI/2-z)).b < 0:
                return
        raise ValueError("no tangent")
    if good:
        step = rat(1, 10**7)
        a, b = x-step, x+step
        v, left = evaluate(N, rate, I, a, chord)
        _, right = evaluate(N, rate, I, b, chord)
        check(left.a>0 and right.b<0, "stationary bracket")
        check((v*exp(rate*b*(b-a))).b < S, "upper test")
    else:
        v, _ = evaluate(N, rate, I, x, chord)
        check(v.a>S, "lower test")


def base(k):
    # Bound 4k/Lambda by testing the implicit equation at rational endpoints.
    def y(lam):
        return (1+(1-4/(3*lam)).root())*3/2
    def sign(lam):
        v = y(lam)
        return exp(2*lam*(v/2-v*v/12))-PI*k*v
    a, b = box(2)*3/4, box(20)
    check(sign(a).b<0 and sign(b).a>0, "initial bracket")
    for _ in range(110):
        mid = B((a.a+b.a)//2)
        if sign(mid).b<0:
            a = mid
        else:
            check(sign(mid).a>0, "unresolved sign")
            b = mid
    return box(4*k)/B(a.a, b.b)


def large(k):
    # Test the difference from the two-term formula, in units of 10^-8.
    b = base(k)
    lam = 4*k/b
    y = (1+(1-4/(3*lam)).root())*3/2
    approx = b+(-8*y*y/15+7*y-12)/(6-y)
    def sign(q):
        n = approx+rat(q,10**8)
        N, rate = params('geo',k,n)
        I = wallis(N)
        x = (2*y/(n-2)).root()
        a, r = B(x.a*4//5), B(x.b*21//20)
        def slope(t):
            return rate*t*scaled_tail(N,series(t,'cos'),series(t,'sin'))-1
        check(slope(a).a>0 and slope(r).b<0, "large bracket")
        for _ in range(66):
            m = B((a.a+r.a)//2)
            d = slope(m)
            if d.b<0:
                r = m
            elif d.a>0:
                a = m
            else:
                break
        v = evaluate(N,rate,I,a,False)[0]
        if v.a>S:
            return 1
        if (v*exp(rate*r*(r-a))).b<S:
            return -1
        return 0
    lo, hi = 0, 200000
    check(sign(lo)>0 and sign(hi)<0, "large initial signs")
    while hi-lo>1:
        m = (lo+hi)//2
        t = sign(m)
        check(t!=0, "large undecided")
        if t>0:
            lo = m
        else:
            hi = m
    print("correction error times 10^8 between",lo,hi,"for k =",k)


def table(mode, start, end):
    n = 3
    out = []
    for j in range(start, end+1):
        while True:
            try:
                certify(mode, j, box(n), True)
                break
            except ValueError as exc:
                if str(exc) not in ('upper test','no tangent'):
                    raise
                n += 1
                check(n<300, "search")
        certify(mode, j, box(n-1), False)
        out.append(n)
    print(mode, start, end, 'first passing dimensions')
    for i in range(0, len(out), 10):
        print(start+i, *out[i:i+10])


def reject(args, reason):
    try:
        certify(*args)
    except ValueError as exc:
        check(str(exc)==reason, "unexpected reason: "+str(exc))
        print("rejected", args[0], args[1], args[2].mid(), args[3], reason)
        return
    raise ValueError("false control accepted")


if __name__ == '__main__':
    for k in range(2, 60):
        b = base(k)
        if k == 4:
            check(rat(6768, 1000).b < b.a and b.b < rat(6769, 1000).a,
                  "three candidate ceilings")
        certify('geo', k, b, False)
        certify('geo', k, b+rat(7, 5), True)
    print('strict window verified for k = 2,...,59')
    table('geo', 2, 100)
    table('single', 1, 20)
    table('chord', 2, 25)
    for n, ends in [(3, [47595,145104]), (4, [71556,119952])]:
        N, rate = params('geo', 2, box(n))
        I = wallis(N)
        for j, e in enumerate(ends):
            a, b = rat(10*e-5,10**6), rat(10*e+5,10**6)
            v = evaluate(N,rate,I,a,False)[0]-1
            w = evaluate(N,rate,I,b,False)[0]-1
            check((v.b<0<w.a) if j==0 else (v.a>0>w.b), "root test")
        print('two roots to nearest 0.00001:', n, *[v/100000 for v in ends])
        t = rat(82437 if n==3 else 11314, 100000 if n==3 else 10000)
        val = evaluate(N,rate,I,t*((n-2)/N).root(),False)[0]-1
        check(val.b<0, "time test")
        print('sign at printed t:', t.mid(), '+' if val.a>0 else '-')
    reject(('geo', 3, box(6), True), "upper test")
    reject(('geo', 2, box(5), False), "lower test")
    reject(('chord', 4, box(5), True), "upper test")
    reject(('single', 2, box(5), True), "upper test")
    for i in range(2,7):
        large(10**i)
