"""Taylor expansion for the symmetric variation of the contact values."""
from decimal import Decimal as R, getcontext
from math import factorial

getcontext().prec = 74
PI = R("3.141592653589793238462643383279502884197169399375105820974944592307816406286")
ORDER = 48
TARGET = 3 - 2*R(2).sqrt()


def sine(x):
    return sum((-1)**j * x**(2*j+1) / factorial(2*j+1) for j in range(38))


def cardinal(nodes, i):
    # Odd polynomial in ascending odd powers, equal to delta_ij at node j.
    a = [1 / nodes[i]]
    for j, x in enumerate(nodes):
        if j != i:
            den = nodes[i]**2 - x**2
            a = [(v - x*x*w) / den for v, w in zip([0]+a, a+[0])]
    return a


def mul(a, b, k):
    return [sum(a[j]*b[i-j] for j in range(i+1)) for i in range(k+1)]


def compose(rows, x, k):
    # Coefficient of order k in F(x) and F'(x) by simultaneous Horner.
    y = mul(x, x, k)
    p = [R(0)] * (k+1)
    dp = p
    for j in reversed(range(len(rows))):
        p = [a+b for a,b in zip(mul(p, y, k), rows[j])]
        dp = [a+(2*j+1)*b for a,b in zip(mul(dp, y, k), rows[j])]
    return mul(p, x, k)[k], dp[k]


def solve(n, corrupt=False):
    degree = 2*n+1
    nodes = [sine(PI*(2*i+1)/(2*degree)) for i in range(n)] + [R(1)]
    basis = [cardinal(nodes, i) for i in range(n+1)]
    a = [[sum((-1)**i * row[j] for i, row in enumerate(basis))]
         for j in range(n+1)]
    b = [[x] for x in nodes]
    curvature = [-degree**2 * (-1)**i / (1-x*x) for i,x in enumerate(nodes[:-1])]
    for k in range(1, ORDER+1):
        for row in a+b:
            row.append(R(0))
        residual = [compose(a, x, k) for x in b]
        heights = []
        for i, (v, _) in enumerate(residual):
            target = {1: 2 if i%2 == 0 else 6, 2: (-1)**i}.get(k, 0)
            if corrupt and i == 0 and k == 1:
                target += 1
            heights.append(target - v)
        for j,row in enumerate(a):
            row[k] = sum(h*r[j] for h,r in zip(heights,basis))
        for i,x in enumerate(nodes[:-1]):
            change = sum((2*j+1)*row[k]*x**(2*j) for j,row in enumerate(a))
            b[i][k] = -(residual[i][1]+change)/curvature[i]

    def evaluate(row):
        value = R(0)
        for c in reversed(row):
            value = c + value*TARGET
        return value

    coeff = [evaluate(row) for row in a]
    contacts = [evaluate(row) for row in b]
    error = max(abs(sum(c*x**(2*j+1) for j,c in enumerate(coeff))
                    - (1+TARGET)**2 * int(i%2 == 0)) for i,x in enumerate(contacts))
    for x in contacts[:-1]:
        error = max(error, abs(sum((2*j+1)*c*x**(2*j) for j,c in enumerate(coeff))))
    return 2*(1+TARGET)**2/coeff[0], contacts, error


if __name__ == '__main__':
    print('degree in parameter', ORDER, 'decimal precision', getcontext().prec)
    print('n   estimated constant    residual    interior nodes scaled by 10^32')
    for n in range(1,7):
        c, nodes, error = solve(n)
        if error >= R('1e-33'):
            raise ValueError((n, error))
        print(n, format(c,'.17f'), format(error,'.2E'),
              *(round(x*10**32) for x in nodes[:-1]))
    if solve(2, True)[2] < R('0.1'):
        raise ValueError('wrong first height accepted')
    print('wrong first height rejected')
