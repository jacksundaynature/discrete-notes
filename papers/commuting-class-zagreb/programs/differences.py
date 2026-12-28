"""Independent integer grid proof in the binomial polynomial basis."""
from itertools import product
from math import prod


def full(a, h, ratio, v):
    m = a + 1
    z = h + 1
    x = (m+z)*ratio
    n = x + m
    N = n + z
    L = N*N - n*x
    S = N**3 - 2*N*n*x + n*(x*x + v)
    T = n*m*(m+z)**2 + n*(m+2+2*z)*v + z*N*(2*L-z*N)
    return N, z, L, S, T


def value(u, t, a, b, h, k, v, w):
    N, Z, L, S, T = map(prod, zip(full(a,h,u+t,v), full(b,k,t,w)))
    n = N-Z
    # Delete universal rows and columns, then delete the diagonal.
    l = L-Z*N
    s = S-Z*N*N
    r = T-Z*N*(2*L-Z*N)
    closed_sum = l-n*Z
    closed_square = s-2*Z*l+n*Z*Z
    closed_pair = r-2*Z*(s-Z*l)+Z*Z*closed_sum
    return (n*(closed_pair-3*closed_square+3*closed_sum-n)
            - (closed_sum-n)*(closed_square-2*closed_sum+n))


def differences(data, width, step):
    for start in range(0, len(data), width*step):
        for offset in range(start, start+step):
            row = data[offset:offset+width*step:step]
            for pos in range(offset, offset+width*step, step):
                data[pos] = row[0]
                row = [r-l for l, r in zip(row, row[1:])]


widths = (6,11,6,6,6,6,2,2)
grid = [value(*point) for point in product(*map(range, widths))]
step = 1
for width in reversed(widths):
    differences(grid, width, step)
    step *= width
du = grid[prod(widths[1:])]
dt = grid[prod(widths[2:])]
if min(grid) < 0 or (du, dt) != (96,2592):
    raise ArithmeticError("failed difference test")
print("grid, positive differences, sum, first u and t differences")
print(len(grid), sum(c > 0 for c in grid), sum(grid), du, dt)
# A linear change affects just the first difference at the origin.
grid[prod(widths[1:])] -= 97
if min(grid) != -1:
    raise ArithmeticError("control passed")
print("Linear perturbation detected")
grid[prod(widths[1:])] += 97


def convert(data, width, step):
    # Rows are the ordinary coefficients of X(X-1)...(X-j+1).
    basis = [[1]]
    for j in range(1, width):
        prev = basis[-1]
        basis.append([x-(j-1)*y for x,y in zip([0]+prev, prev+[0])])
    for start in range(0, len(data), width*step):
        for offset in range(start, start+step):
            if width == 2:
                continue
            row = data[offset:offset+width*step:step]
            out = [0]*width
            denom = 1
            for j, number in enumerate(row):
                denom *= max(1,j)
                if number % denom:
                    raise ArithmeticError("non-integral coefficient")
                if number:
                    for i,c in enumerate(basis[j]):
                        out[i] += (number//denom)*c
            data[offset:offset+width*step:step] = out


step = 1
for width in reversed(widths):
    convert(grid, width, step)
    step *= width
if min(grid) < 0 or grid[2*prod(widths[1:])] != 32 or grid[2*prod(widths[2:])] != 32:
    raise ArithmeticError("monomial test failed")
print("ordinary terms, sum, quadratic coefficients")
print(sum(c > 0 for c in grid), sum(grid), grid[2*prod(widths[1:])], grid[2*prod(widths[2:])])
