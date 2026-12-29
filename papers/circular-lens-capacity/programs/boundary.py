"""Direct harmonic collocation in the exterior coordinate, without series data."""
from mpmath import mp


def solve(a, s, n):
    p = 2 - 4*mp.atan(s/a)/mp.pi

    def row(angle):
        z = mp.expj(angle)
        v = ((z+a)/(z-a))**(1/p)
        w = (v+1)/(v-1)
        positive = (a*w/p)**2
        negative = (a/(p*w))**2
        terms = [mp.mpf(-1)]
        forward = backward = 1
        for j in range(n):
            forward *= positive
            backward *= negative
            terms.append((forward-backward).real)
        return terms, -mp.log(abs(w))

    nodes = [row(mp.pi*(2*k+1)/(4*n+4)) for k in range(n+1)]
    matrix, rhs = zip(*nodes)
    fit = mp.lu_solve(mp.matrix(matrix), mp.matrix(rhs))
    error = 0
    for k in range(2*n+2):
        values, target = row(mp.pi*k/(4*n+2))
        error = max(error, abs(mp.fdot(values, fit)-target))
    return 2*mp.pi/fit[0], error
