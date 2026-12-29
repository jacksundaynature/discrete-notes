"""Numerical cross-check by total-degree monomial interpolation, no kernel solve."""
from decimal import Decimal as D, getcontext

getcontext().prec = 85
pi = D("3.14159265358979323846264338327950288419716939937510582097494459230781640628620899862803")


def cos(x):
    w = D(1)
    for k in range(60, 0, -1):
        w = 1-x*x*w/((2*k)*(2*k-1))
    return w


def solve(matrix, targets):
    rows = [u+v for u, v in zip(matrix, targets)]
    n = len(rows)
    for j in range(n):
        h = max(range(j, n), key=lambda i: abs(rows[i][j]))
        rows[j], rows[h] = rows[h], rows[j]
        pivot = rows[j][j]
        rows[j] = [t/pivot for t in rows[j]]
        for i in range(n):
            if i != j:
                coeff = rows[i][j]
                rows[i] = [x-coeff*y for x, y in zip(rows[i], rows[j])]
    return [row[n:] for row in rows]


def power(x, i):
    return x**i if i else D(1)


for n in range(2, 13, 2):
    a, b = n+2, n+3
    nodes = [(m, cos(pi*m/a), cos(pi*(2*k-1+m%2)/b))
             for m in range(1, n+2) for k in range(1, n//2+2)]
    indices = [(i, j) for i in range(n+1) for j in range(n+1-i)]
    V = [[power(x, i)*power(y, j) for m, x, y in nodes] for i, j in indices]
    w = solve(V, [[D(1), D((-1)**j)] for i, j in indices])
    err = D(0)
    for (m, x, y), (top, bottom) in zip(nodes, w):
        h = D(2)*(1-x*x)*(1-y*y)/(a*b)*(-1)**m
        t = h*(2*a+1-2*(2+x+y)/(x-y))/(x-y)**2
        u = -h/(x+y)**2
        err = max(err, abs(top-t), abs(bottom-u))
        assert abs(top+t) > D('1e-25') and abs(bottom+u) > D('1e-25')
    assert err < D('1e-56')
    assert sum(abs(v[0]) for v in w) > n+1
    assert abs(sum(abs(v[1]) for v in w)-(n+1)) < D('1e-54')
    print(n, len(nodes), "corner vectors passed, sign reversals rejected")
    if n == 2:
        rows = [(0, 0), (D("0.5"), 0), (1, 1)]
        cols = [(-1, 1), (0, -1), (1, 1)]
        d, t = D(5).sqrt(), D(10).sqrt()
        expected = [[1+d, 11*d/5, d], [1+d, 11*d/5, 4*d/5+t/2], [3, 11*d/5, t+6*d/5]]
        for i, (x, xx) in enumerate(rows):
            for j, (y, yy) in enumerate(cols):
                scale = solve(V, [[D(k)] for k in (1, y, yy, x, x*y, xx)])
                value = sum(abs(p[0]) for p in scale)
                assert abs(value-expected[i][j]) < D('1e-70')
        assert abs(sum(abs(p[0]) for p in w)-6) > D('0.1')
        print("nine coefficient norms passed, dimension control rejected")
