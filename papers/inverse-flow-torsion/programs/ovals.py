"""Floating-point boundary integral experiment, independent of the proof."""
from math import pi
import numpy as np
from numpy.polynomial.chebyshev import chebval
from scipy.integrate import quad


def sample(a, p, eps, count):
    theta = np.arange(count) * (2*pi/count)
    y = np.sin(theta)
    factor = eps + (1-eps)*sum(y**(2*j) for j in range(p))
    z = a*np.cos(theta)*np.sqrt(factor) + 1j*y
    modes = np.fft.fftfreq(count, 1/count)
    tangent = np.fft.ifft(1j*modes*np.fft.fft(z))
    speed = abs(tangent)
    normal_ds = -1j*tangent
    support_ds = (z.conjugate()*normal_ds).real
    area = pi*support_ds.mean()

    # Product integration for the periodic logarithm. Add the diagonal
    # limit of the smooth remainder log(distance / circle distance).
    diff = z[None,:] - z[:,None]
    circle = np.exp(1j*theta)
    base = abs(circle[:,None] - circle[None,:])
    dist = abs(diff)
    np.fill_diagonal(base, 1)
    np.fill_diagonal(dist, speed)
    coeff = np.zeros(count)
    coeff[1:] = -0.5 / abs(modes[1:])
    offsets = np.subtract.outer(np.arange(count), np.arange(count))
    log_kernel = np.log(dist/base) + np.fft.fft(coeff).real[offsets]

    # Unknowns are flux times speed and one constant. Enforce total flux.
    projection = (diff.conjugate()*normal_ds).real
    matrix = np.zeros((count+1, count+1))
    matrix[:count,:count] = log_kernel
    matrix[count,:count] = 1
    matrix[:count,count] = 1
    rhs = np.r_[((log_kernel-.5)*projection).sum(axis=1)/2, area*count/(2*pi)]
    flux = np.linalg.solve(matrix, rhs)[:-1]/speed
    torsion = pi/2 * np.mean(support_ds*flux**2)

    # Use the even symmetries to interpolate g^2 in cos(2 theta).
    series = np.fft.rfft(flux**2).real[::2]*2/count
    series[[0,-1]] *= .5

    def weight(t):
        s, c = np.sin(t), np.cos(t)
        b = np.sqrt(eps+(1-eps)*sum(s**(2*j) for j in range(p)))
        m = eps + p*(1-eps)*s**(2*p-2)
        ell = eps + p*(2*p-1)*(1-eps)*s**(2*p-2)
        speed_sq = a*a*s*s*m*m/(b*b) + c*c
        return speed_sq**2*b**3/(a*(c*c*b*b*ell+s*s*m*m))

    def integral(f):
        split = eps**(1/(2*p-2))
        value, error = quad(lambda t: weight(t)*f(t), 0, pi/2,
                            epsabs=1e-10, epsrel=2e-12, points=[split])
        assert error < 1e-8*value
        return 4*value

    mass = integral(lambda t: 1)
    weighted = integral(lambda t: chebval(np.cos(2*t), series))
    ratio = area*weighted/(torsion*mass)
    derivative = (ratio-2)*torsion*mass/area**3
    return area, torsion, ratio, derivative


cases = [(1,2,1), (2,2,1), (2,2,1e-5), (2.5,2,1e-6), (2.5,3,1e-4)]
print('a p epsilon N area torsion ratio derivative (rounded, numerical)')
for a,p,eps in cases:
    previous = None
    for count in (128,256,512):
        values = sample(a,p,eps,count)
        area, torsion, ratio, derivative = values
        if eps == 1:
            assert abs(area-pi*a) < 1e-9
            assert abs(torsion-pi*a**3/(4*(a*a+1))) < 1e-9
            assert abs(ratio-2-4*(a*a-1)**2/(3*a**4+2*a*a+3)) < 1e-9
            assert derivative > -1e-9
        else:
            assert ratio < 1.95 and derivative < -0.2
        if previous is not None:
            assert max(abs(x-y) for x,y in zip(values,previous)) < 1e-7
        previous = values
        print(a,p,eps,count,*('%.6f' % (v if abs(v)>1e-8 else 0) for v in values))
