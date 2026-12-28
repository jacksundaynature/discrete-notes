"""Floating-point checks in a cosine basis, independent of coefficient convolution."""
from math import cos, fsum, pi, sin


def check(condition):
    if not condition:
        raise ValueError("numerical tolerance exceeded")


def solve(matrix, rhs):
    # Eliminate the positive definite Newton system.
    n = len(rhs)
    for k in range(n):
        check(matrix[k][k] > 0)
        for i in range(k+1, n):
            ratio = matrix[i][k]/matrix[k][k]
            for j in range(k+1, n):
                matrix[i][j] -= ratio*matrix[k][j]
            rhs[i] -= ratio*rhs[k]
    for i in reversed(range(n)):
        rhs[i] -= fsum(matrix[i][j]*rhs[j] for j in range(i+1, n))
        rhs[i] /= matrix[i][i]
    return rhs


def extremal(n, p):
    # On the circle R(t) = exp(i*n*t/2) times a real cosine sum.
    size = n//2 + 1
    count = p*n + 7
    grid = [2*pi*(j+0.25)/count for j in range(count)]
    basis = [[cos((n/2-k)*t) for t in grid] for k in range(size)]
    directions = [[x-y for x, y in zip(row, basis[-1])] for row in basis[:-1]]
    coeff = [2/(n+1)]*(size-1)
    for _ in range(60):
        values = [base + fsum(x*d for x, d in zip(coeff, column))
                  for base, column in zip(basis[-1], zip(*directions))]
        grad = [fsum(x*v**(p-1) for x, v in zip(row, values)) for row in directions]
        if max(map(abs, grad), default=0) < 1e-12:
            break
        hessian = [[(p-1)*fsum(x*y*v**(p-2) for x, y, v in zip(row, other, values))
                    for other in directions] for row in directions]
        step = solve(hessian, grad)
        coeff = [x-y for x, y in zip(coeff, step)]
    else:
        raise ValueError("Newton iteration failed")
    coeff.append(1-fsum(coeff))
    return [coeff[min(j, n-j)]/(1 if 2*j == n else 2) for j in range(n+1)]


def verify(c, p):
    n = len(c)-1
    # Use a different mesh, complex Horner evaluation, all monomial directions.
    count = 8*p*n + 13
    points = [complex(cos(2*pi*j/count), sin(2*pi*j/count)) for j in range(count)]
    def evaluate(z):
        value = 0
        for x in reversed(c):
            value = value*z+x
        return value
    residual = [evaluate(z) for z in points]
    density = [abs(x)**(p-2)*x.conjugate() for x in residual]
    energy = fsum(abs(x)**p for x in residual)/count
    gap = fsum((1-z.real)*abs(x)**p for x, z in zip(residual, points))/count
    dual = [sum(w*z**j for w, z in zip(density, points))/count for j in range(n+2)]
    check(abs(sum(c)-1) < 1e-12)
    check(max(abs(x/energy-1) for x in dual[:-1]) < 1e-9)
    check(abs(gap*(p*n+2)/(2*energy)-1) < 1e-9)
    check(abs(c[-1]*(energy-dual[-1])/gap-1) < 1e-9)
    check(c[-1]**2 >= energy/(p*n+2)-1e-12)
    # Recover q by polynomial division and check q(1).
    q = []
    partial = 1
    for x in c[:-1]:
        partial -= x
        q.append(partial)
    check(abs(q[-1]-c[-1]) < 1e-11 and abs(sum(q)-n/2) < 1e-10)


for p in (2, 4, 6, 8):
    for n in range(1, 25):
        c = extremal(n, p)
        verify(c, p)
        if p == 4 and n > 1:
            try:
                verify([1/(n+1)]*(n+1), 4)
            except ValueError:
                pass
            else:
                raise ArithmeticError("false optimizer accepted")
    print("Numerical checks passed: p =", p, "N = 1..24")
print("Uniform p=4 trial rejected for N=2..24")
