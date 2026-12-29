"""Harmonic Ritz in concentric coordinates with sampled boundary lengths."""
import numpy as np
from scipy.linalg import eigvalsh


def ritz(r, e, cutoff, omit_weight=False):
    # f(w)=(w+a)/(1+aw). The two real endpoints map to e-r and e+r.
    p = 1 + e*e - r*r
    a = 2*e / (p + np.sqrt(p*p - 4*e*e))
    s = (e+r-a)/(1-a*(e+r))
    assert abs((a-s)/(1-a*s) - (e-r)) < 1e-12
    theta = 2*np.pi*np.arange(16*cutoff)/(16*cutoff)
    w = np.exp(1j*theta)
    n = np.arange(1, cutoff+1)
    angles = np.outer(theta, n)
    values = []
    for even in (True, False):
        basis = np.sin(angles)
        if even:
            basis = np.column_stack((np.ones(len(w)), np.cos(angles)))
        mass = []
        for radius in (1, s):
            weights = radius*(1-a*a)/abs(1+a*radius*w)**2
            if omit_weight:
                weights = np.full(len(w), radius)
            mass.append(np.einsum("ti,t,tj->ij", basis, weights, basis, optimize=True) / len(w))
        zero = np.zeros_like(mass[0])
        length = -np.log(s)
        diag = n / (2*np.tanh(n*length))
        cross = -n / (2*np.sinh(n*length))
        if even:
            diag = np.r_[1/length, diag]
            cross = np.r_[-1/length, cross]
        d, c = np.diag(diag), np.diag(cross)
        spectrum = eigvalsh(np.block([[d, c], [c, d]]),
                            np.block([[mass[0], zero], [zero, mass[1]]]))
        if even:
            assert abs(spectrum[0]) < 1e-10
            spectrum = spectrum[1:]
        values.append(spectrum[:4])
    return np.array(values)


table = np.array([[.177575, .178242], [.175421, .178052], [.171908, .177698],
                  [.167088, .177101], [.160911, .176084], [.152997, .174166],
                  [.141689, .169468]])
for r in (.2, .5, .75, .9, .96):
    previous = np.full(2, np.inf)
    for k in range(8):
        e = (1-r)*k/8
        roots = ritz(r, e, 128)
        assert np.max(abs(roots - ritz(r, e, 100))) < 2e-9
        first = roots[:, 0]
        assert np.all(first < previous)
        previous = first
        if k == 0:
            assert np.max(abs(first[0]-first[1])) < 1e-10
            lam = first[0]
            assert abs((1-lam)*(1-r*lam) - r*r*(1+lam)*(1+r*lam)) < 1e-10
        else:
            levels = roots.T.ravel()
            assert first[0] < first[1] < roots[0, 1]
            assert np.all(np.diff(levels[levels < 1]) > -1e-10)
        if r == .2 and k:
            print(f't={k/2:.1f}  {first[0]/5:.9f}  {first[1]/5:.9f}')
            assert np.max(abs(first/5 - table[k-1])) < 1e-5
        if r == .96 and k == 6:
            assert roots.max() < 1
            print('r=.96 e=.03 normalized:', ' '.join(f'{x:.11f}' for x in roots.T.ravel()))
print('40 configurations passed at cutoffs 100 and 128')
bad = ritz(.2, .5, 64, omit_weight=True)
assert np.max(abs(bad[:, 0]/5 - table[4])) > .001
print('omitted conformal weight rejected')

# Underresolution control just outside the main grid.
coarse = ritz(.05, .83125, 48)
fine = ritz(.05, .83125, 64)
assert np.max(abs(coarse-fine)) > .05
print('underresolved small-hole comparison rejected')
