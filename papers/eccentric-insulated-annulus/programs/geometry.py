"""Exact circle maps, weighted Fourier coefficients and reflected powers."""
from fractions import Fraction as Q
from math import comb


def require(condition, description):
    if not condition:
        raise AssertionError(description)


def product(A, B):
    a, b, c, d = A
    x, y, z, w = B
    return a*x+b*z, a*y+b*w, c*x+d*z, c*y+d*w


def series(M, n, size):
    """Divide numerator^n by denominator^n at zero, low degree first."""
    a, b, c, d = M
    u = [comb(n, j)*a**j*b**(n-j) for j in range(n+1)]
    v = [comb(n, j)*c**j*d**(n-j) for j in range(n+1)]
    out = []
    for j in range(size+1):
        rem = u[j] if j <= n else 0
        for i in range(1, min(n, j)+1):
            rem -= v[i]*out[j-i]
        out.append(rem/v[0])
    return out


def entry(m, n, d, r):
    return sum(comb(n, j)*comb(m-1, j-1)*r**(2*j)*d**(m+n-2*j)
               for j in range(1, min(m, n)+1)) / n


def check():
    count = 0
    errors = [0, 0, 0]
    for p in map(Q, ['0', '1/5', '1/2', '4/5']):
        for rho in map(Q, ['1/4', '1/3', '2/3']):
            psi = (Q(1), p, p, Q(1))
            inv = (Q(1), -p, -p, Q(1))
            step = (rho**2, Q(0), Q(0), Q(1))
            d = p*(1-rho**2)/(1-p*p*rho**2)
            r = rho*(1-p*p)/(1-p*p*rho**2)
            require((d+r-p)/(1-p*(d+r)) == rho, 'right endpoint')
            require((d-r-p)/(1-p*(d-r)) == -rho, 'left endpoint')
            M = (Q(1), Q(0), Q(0), Q(1))
            phi = (r*r-d*d, d, -d, Q(1))
            for k in range(1, 7):
                M = product(phi, M)
                conj = product(psi, product((step[0]**k, Q(0), Q(0), Q(1)), inv))
                table = [series(M, n, 8) for n in range(1, 9)]
                for n, row in enumerate(table, 1):
                    require(row == series(conj, n, 8), 'conjugation')
                    for m in range(1, 9):
                        value = row[m]/n
                        require(value == table[m-1][n]/m, 'reciprocity')
                        require(value > 0 if p else value == (rho**(2*k*n) if m == n else 0)/Q(n),
                                'coefficient signs or diagonal')
                        if k == 1:
                            require(value == entry(m, n, d, r), 'binomial formula')
                            errors[0] += value != row[m]/m
                        count += 1
                if k == 2:
                    require(table[0][1] == r**4/(1-d*d)**2, 'second return')
                    errors[1] += table[0][1] != r**4
            for n in range(1, 9):
                x = rho**(2*n)
                slope = n*(1-x)/(1+x)
                require(slope*(1+2*x/(1-x)) == n, 'radial multiplier')
                errors[2] += slope*(1+x/(1-x)) != n
    print('12 geometries, 6 iterates, modes 1..8:', count, 'exact entries passed')
    for name, failures in zip(['divide by output index', 'drop higher intermediate modes',
                               'omit factor two'], errors):
        require(failures > 0, 'undetected error: '+name)
        print('rejected:', name, '-', failures, 'mismatches')


if __name__ == '__main__':
    check()
