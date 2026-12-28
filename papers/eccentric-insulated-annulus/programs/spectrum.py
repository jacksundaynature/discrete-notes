"""Compare physical harmonic trial spaces with concentric Fourier recurrences."""
import numpy as np
from scipy.linalg import eigh, eigvalsh_tridiagonal


def physical(d, r, size, sign=1):
    z = np.exp(2j*np.pi*np.arange(512)/512)[:, None]
    n = np.arange(1, size+1)
    image = d + r*r*z/(1-d*z)
    trace = z**n + sign*(image**n-d**n)
    flux = n*(z**n-sign*image**(n-1)*r*r*z/(1-d*z)**2)
    # Columns give real trial functions of the two reflection parities.
    h = np.column_stack((trace.real, trace.imag))
    g = np.column_stack((flux.real, flux.imag))
    h -= h.mean(axis=0)
    energy = np.einsum("ki,kj->ij", h, g)
    if np.max(abs(energy-energy.T)) > 1.e-9:
        raise AssertionError('asymmetric energy')
    return eigh((energy+energy.T)/2, np.einsum("ki,kj->ij", h, h), eigvals_only=True)[:6]


def transformed(d, r, size, inner_sign=1):
    b = 1+d*d-r*r
    p = 2*d/(b+np.sqrt(b*b-4*d*d))
    rho = (d+r-p)/(1-p*(d+r))
    n = np.arange(1, size+1)
    x = inner_sign*rho**(2*n)
    slopes = n*(1-x)/(1+x)
    diagonal = (1+p*p)*slopes/(1-p*p)
    off = p*np.sqrt(slopes[:-1]*slopes[1:])/(1-p*p)
    return eigvalsh_tridiagonal(diagonal, off, select='i', select_range=(0, 2))


def compare(v, w):
    if not np.all(abs(v-np.repeat(w, 2)) <= 2.e-9):
        raise AssertionError('spectra differ')


def main():
    count = 0
    worst = 0.
    for r in (0.2, 0.4, 0.65):
        prev = None
        for frac in (0., 0.2, 0.5, 0.75, 0.9):
            d = frac*(1-r)
            v = physical(d, r, 48)
            w = transformed(d, r, 160)
            compare(v, w)
            worst = max(worst, np.max(abs(v-np.repeat(w, 2))))
            if prev is not None and v[0] >= prev:
                raise AssertionError('first eigenvalue ordering')
            prev = v[0]
            count += 1
            print(f'r={r:.2f} d={d:.3f}  ' + ' '.join(f'{x:.8f}' for x in w))
    print('cases:', count, 'maximum discrepancy below', next(
        tol for tol in (1.e-12, 1.e-11, 1.e-10, 1.e-9, 2.e-9) if worst < tol))
    d = r = 0.25
    for label, v, w in [('negative image', physical(d, r, 48, -1), transformed(d, r, 160)),
                        ('Dirichlet slopes', physical(d, r, 48), transformed(d, r, 160, -1))]:
        try:
            compare(v, w)
        except AssertionError:
            print('rejected:', label)
        else:
            raise AssertionError('missed error: '+label)


if __name__ == '__main__':
    main()
