"""Small floating-point experiment using zeros and Poisson kernels only."""
from math import prod, factorial

degrees = (1, 2, 3, 4)
centres = (-0.6, -0.2, 0.25, 0.7)  # tangent of half the angle
widths = (0.025, 0.018, 0.012, 0.008)


def initial(d):
    # Find the roots by simultaneous polynomial iteration.
    from cmath import exp, pi
    roots = [2*exp(2j*pi*(j+0.3)/d) for j in range(d)]
    for _ in range(60):
        updated = []
        for j, z in enumerate(roots):
            value = 0
            for k in range(d, -1, -1):
                value = value*z + factorial(2*d-k)/(factorial(k)*factorial(d-k)*(2j*d)**(d-k))
            den = prod(z-w for k, w in enumerate(roots) if k != j)
            updated.append(z-value/den)
        roots = updated
    return [coordinate for w in roots for coordinate in (w.real, w.imag)]


def residual(params, include_others=True):
    errors = []
    for j, d in enumerate(degrees):
        # Compute the phase derivative Taylor series in the receiving chart.
        coeff = [0.0]*(2*d)
        start = 0
        for l, degree in enumerate(degrees):
            c = (centres[j]-centres[l])/(1+centres[j]*centres[l])
            if include_others or j == l:
                for m in range(start, start+2*degree, 2):
                    root = widths[l]*complex(params[m], params[m+1])
                    pole = (root-c)/((1+c*root)*widths[j])
                    for k in range(2*d):
                        coeff[k] -= 2*(pole**(-k-1)).imag
            start += 2*degree
        for k in range(0, 2*d, 2):
            coeff[k] -= 2*d*(-widths[j]**2)**(k//2)
        errors.extend(coeff)
    return errors


def correction(x):
    eps = 1.e-6
    rhs = [-v for v in residual(x)]
    columns = []
    for j in range(len(x)):
        y = x.copy()
        y[j] += eps
        plus = residual(y)
        y[j] -= 2*eps
        minus = residual(y)
        columns.append([(p-m)/(2*eps) for p, m in zip(plus, minus)])
    matrix = [list(row)+[b] for row, b in zip(zip(*columns), rhs)]
    for j in range(len(x)):
        pivot = max(range(j, len(x)), key=lambda i: abs(matrix[i][j]))
        matrix[j], matrix[pivot] = matrix[pivot], matrix[j]
        for i in range(j+1, len(x)):
            ratio = matrix[i][j]/matrix[j][j]
            matrix[i] = [a-ratio*b for a, b in zip(matrix[i], matrix[j])]
    step = [0.0]*len(x)
    for j in reversed(range(len(x))):
        row = matrix[j]
        step[j] = (row[-1]-sum(row[k]*step[k] for k in range(j+1, len(x))))/row[j]
    return step


def norm(values):
    return max(map(abs, values))


params = [v for d in degrees for v in initial(d)]
assert norm(residual(params)) > 1.e-4
for _ in range(6):
    params = [v+dv for v, dv in zip(params, correction(params))]
assert min(params[1::2]) > 0.2
assert norm(residual(params)) < 1.e-9
assert norm(residual(params, False)) > 1.e-4
print("Four groups of degrees 1, 2, 3, 4: all 20 residuals below 1e-9 in magnitude")
print("All scaled imaginary parts above 0.2")
print("Initial uncoupled roots and missing exterior terms both rejected at 1e-4")
