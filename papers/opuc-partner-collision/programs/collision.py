"""Hermite interpolation at four nodes, with a separate moment check."""
import mpmath as mp

mp.mp.dps = 85
r = mp.mpf('0.5')
target = -4 * r / (1-r*r)**3
phases = [mp.pi/4, 3*mp.pi/4]
angles = [mp.arg((1+r*mp.expj(p))/(mp.expj(p)+r)) for p in phases]


def val(p, z, order=0):
    """Ascending powers."""
    for _ in range(order):
        p = [k*p[k] for k in range(1, len(p))]
    return mp.polyval(p[::-1], z)


def product(p, q):
    out = [mp.mpf(0)] * (len(p)+len(q)-1)
    for j, x in enumerate(p):
        for k, y in enumerate(q):
            out[j+k] += x*y
    return out


def blocks(N, x, y):
    # Solve for f^2 Phi = z^N U - V/N from double vanishing alone.
    nodes = [mp.expj(t) for t in (x, -x, y, -y)]
    rows, rhs = [], []
    for a in nodes:
        rows.append([N*a**(N+k) for k in range(4)] + [-a**k for k in range(4)])
        rows.append([N*(N+k)*a**(N+k) for k in range(4)] + [-k*a**k for k in range(4)])
        rhs.extend([-N*a**(N+4), -N*(N+4)*a**(N+4)])
    sol = mp.lu_solve(mp.matrix(rows), mp.matrix(rhs))
    assert max(abs(v.imag) for v in sol) < mp.mpf('1e-70')
    return [v.real for v in sol[:4]]+[mp.mpf(1)], [v.real for v in sol[4:]]


def direct(n, x, y):
    # Build the monic polynomial by the Szego recursion with the
    # reflection coefficient chosen by orthogonality against 1.
    f = product([1, -2*mp.cos(x), 1], [1, -2*mp.cos(y), 1])
    square = product(f, f)
    def moment(p, k):
        return sum(p[j]*square[4+k-j] for j in range(max(0,k-4), min(len(p),k+5)))

    p = [mp.mpf(1)]
    for _ in range(n):
        shift, rev = [0]+p, p[::-1]
        coeff = -moment(shift, 0)/moment(rev, 0)
        p = [s+coeff*t for s,t in zip(shift, rev+[0])]
    assert max(abs(moment(p,k)) for k in range(n)) < mp.mpf('1e-65')
    N = n+4
    # At exterior points expand 1/(t-z). The moments integrate
    # Phi(t) t^(k+1-n) w(t) against normalized arc length.
    # The coefficient of t^(n+3-k) in Phi f^2 gives that moment.
    moments = [sum(p[j]*square[n+3-k-j] for j in range(n+1)
                   if 0 <= n+3-k-j <= 8) for k in range(N)]
    assert max(map(abs,moments[:n])) < mp.mpf('1e-65')
    def determinant(z):
        q = sum(moments[k]*z**(-k-1) for k in range(n,N))
        dq = -sum((k+1)*moments[k]*z**(-k-2) for k in range(n,N))
        A = z*val(f,z)
        B = 2*z*val(f,z,1)-N*val(f,z)
        return A*(val(p,z)*dq-val(p,z,1)*q)-B*val(p,z)*q

    pts = [mp.mpf(k) for k in (2,3,4,5)]
    s = mp.lu_solve([[z**j for j in range(4)] for z in pts],
                    [determinant(z) for z in pts])
    assert abs(val(list(s),-2)-determinant(mp.mpf(-2))) < mp.mpf('1e-65')
    return p, list(s)


def test(n):
    N = n+4
    def constraints(x,y):
        u,v = blocks(N,x,y)
        f = product([1, -2*mp.cos(x), 1], [1, -2*mp.cos(y), 1])
        h = val(v,r)/val(f,r)
        dh = val(v,r,1)/val(f,r) - h*val(f,r,1)/val(f,r)
        return N**2*h+target, N*dh

    start = [(p+2*mp.pi*mp.nint((N*t-p)/(2*mp.pi)))/N for p,t in zip(phases,angles)]
    x,y = mp.findroot(constraints, tuple(start), tol=mp.mpf('1e-65'))
    assert max(map(abs,constraints(x,y))) < mp.mpf('1e-55')
    u,v = blocks(N,x,y)
    def phi(z):
        return z**N*val(u,z)-val(v,z)/N

    def partner(z, sign=1, omit=False):
        h = val(u,z)
        dh = val(u,z,1)
        if omit:
            h = (1-2*mp.cos(x)*z+z*z)*(1-2*mp.cos(y)*z+z*z)
            dh = mp.diff(lambda t: (1-2*mp.cos(x)*t+t*t)*(1-2*mp.cos(y)*t+t*t),z)
        return N*h*val(v,z)-sign*z*(h*val(v,z,1)-dh*val(v,z))

    def roots(fun, guesses):
        result = [mp.findroot(lambda t: fun(r+t/N), g) for g in guesses]
        assert all(abs(t-g)<mp.mpf('.06') for t,g in zip(result,guesses))
        return result

    X = roots(phi, [-1,1])
    Y = roots(partner, [r-mp.sqrt(5)/2,r+mp.sqrt(5)/2])
    error = min(abs(n*(a-b)/N+r+b/N) for a in X for b in Y)
    print(n, *(mp.nstr(t, 11) for t in X+Y+[error]))
    if n == 200:
        print('angles',mp.nstr(x,25),mp.nstr(y,25))
        p,s = direct(n,x,y)
        f = product([1, -2*mp.cos(x), 1], [1, -2*mp.cos(y), 1])
        assert abs(phi(r)/val(p,r)-val(f,r)**2) < mp.mpf('1e-55')
        assert abs(phi(r)/val(p,r)-val(f,r)) > mp.mpf('0.01')
        print('rejected single factor f in place of f squared')
        def ratio(z):
            return partner(z)/val(s,z)
        scale = ratio(mp.mpf(2))/val(f,2)
        assert abs(ratio(mp.mpf(3))/val(f,3)-scale) < mp.mpf('1e-60')
        assert abs(ratio(mp.mpf(3))-ratio(mp.mpf(2))) > 1
        print('rejected undivided partner numerator at exterior points 2 and 3')
        for poly,ref in [(p,X), (s,Y)]:
            other = roots(lambda z: val(poly,z),ref)
            assert max(abs(a-b) for a,b in zip(other,ref)) < mp.mpf('1e-50')
        print('moment recurrence and exterior determinant agree within 1e-50 in scaled coordinates')
        for label,wrong in [('reverse derivative',lambda z: partner(z,-1)),
                            ('replace U by f',lambda z: partner(z,omit=True))]:
            z0 = r+Y[0]/N
            shifted = N*(mp.findroot(wrong,z0)-r)
            assert abs(shifted-Y[0]) > mp.mpf('1e-9')
            print('rejected',label,'first scaled root',mp.nstr(shifted,14),'correct',mp.nstr(Y[0],14))


print('n X- X+ Y- Y+ min_error')
for degree in [200,400,800,1600]:
    test(degree)
