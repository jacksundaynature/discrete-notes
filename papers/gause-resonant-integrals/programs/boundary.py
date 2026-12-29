"""Exact obstructions from a log density for the polynomial field."""
from math import factorial
import sympy as s

m, A, Z = s.symbols("m A Z")
ring = s.QQ.poly_ring(A, m)
D = ring.poly_ring(Z)


def choose(x, n):
    return s.prod(x-j for j in range(n)) / s.Integer(factorial(n))


def tests(kind):
    # P - v B, -v Q, obtained by multiplying the normalized field by B.
    B = [choose(m, i) for i in range(8)]
    Q = [1] + [(1+Z/m)*B[i] for i in range(1, 8)]
    if kind == 2:
        P = [0] + [(1-(1-A)/m)*choose(m+1, i-1)
                   + (1-A)/m*choose(1, i-1) for i in range(1, 8)]
    else:
        diff = [choose(m+1, i)-choose(1, i) for i in range(8)]
        P = [0] + [(diff[i]+(A+(m-1)/2)*diff[i-1])/m for i in range(1, 8)]
    B, P, Q = [[D.from_sympy(s.cancel(x)) for x in row] for row in (B, P, Q)]
    # In each degree form Q - P' + v B' minus the nonlinear field on L.
    L = {}
    obstructions = []
    for n in range(1, 7):
        rhs = [Q[n]-(n+1)*P[n+1], n*B[n]] + [D.zero]*(n-1)
        for (i, j), coef in L.items():
            d = n-i-j
            rhs[j] += (j*Q[d]-i*P[d+1])*coef
            if i:
                rhs[j+1] += i*B[d]*coef
        # Triangular solve for t^i v^j with i+j=n.
        for j in range(n+1):
            i = n-j
            value = rhs[j]+(i+1)*L.get((i+1, j-1), D.zero)
            if obstructions:
                value %= obstructions[0]
            if i == j:
                obstructions.append(value)
            else:
                L[i, j] = value.quo_ground(ring.convert(i-j))
    return [D.to_sympy(x) for x in obstructions]


def certify(kind):
    a, b, c = tests(kind)
    print("branch", kind)
    print("first", s.factor(a))
    assert s.Poly(a, Z).LC() == -1
    _, u, w = s.Poly(-a, Z).all_coeffs()

    def norm(f):
        d = f.coeff(Z)
        e = f.subs(Z, 0)
        return s.Poly(e**2-u*d*e+w*d**2, A, m, domain=s.QQ)

    R, S = norm(b), norm(c)
    if kind == 4:
        factor = s.Poly((2*A+m-1)**2, A, m, domain=s.QQ)
        R, S = R.exquo(factor), S.exquo(factor)
    print("degrees in A", R.degree(), S.degree())
    resultant = s.Poly(R.resultant(S).as_expr(), m, domain=s.QQ)
    assert not resultant.is_zero
    print("resultant degree", resultant.degree())
    for root in (-1, 1, 2, 5):
        factor = s.Poly(m-root, m, domain=s.QQ)
        count = 0
        while resultant.eval(root) == 0:
            resultant = resultant.exquo(factor)
            count += 1
        if count:
            print("root", root, "multiplicity", count)
            if root > 0:
                g = s.gcd(R.eval(m, root), S.eval(m, root)).monic()
                print("gcd", s.factor(g.as_expr()))
    primitive = resultant.clear_denoms(convert=True)[1].primitive()[1]
    for prime in s.primerange(11, 500):
        residues = [int(primitive.eval(i)) % prime for i in range(prime)]
        if 0 not in residues:
            print("remaining degree", primitive.degree(), "prime", prime)
            print("residues", *residues)
            break
    else:
        raise ArithmeticError("no certificate")
    print("m=1 second", s.factor(b.subs(m, 1)))
    if kind == 4:
        special = [f.subs({m: 5, A: -s.S.Half, Z: -5*s.S.Half}) for f in (a,b,c)]
        assert special == [0, 0, -9*s.S.Half]
        print("m=5 third-order control", *special)
    for x, z, expected in [(1, 0, 1), (1, 2, 1), (s.S.Half, s.S.Half, 2),
                           (s.S.Half, -1, 0)]:
        values = [f.subs({m: 1, A: x, Z: z}) for f in (a, b, c)]
        fail = next((j for j, v in enumerate(values, 1) if v), 0)
        assert fail == expected
        print("m=1 A,Z", x, z, "first failure (0 for none)", fail)


for branch in (2, 4):
    certify(branch)
