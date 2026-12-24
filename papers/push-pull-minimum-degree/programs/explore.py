"""Floating-point search for the constant in Lemma 4.1.  Heuristic; nothing in the paper depends on it.  Needs numpy and scipy.

First part: smallest alpha+beta for which the inequality for one parent, sum 1/r_i <= alpha s+beta sum D, holds in the search (at most 8 children).
Second part: an infinite row of nodes of weight 1, each with the given number of leaves before the next one; largest W/(sum of weights) found.
"""
import numpy as np
from scipy.optimize import minimize, minimize_scalar


def f(D):
    D = np.asarray(D)
    return (1 / ((1 / D)[::-1].cumsum() + np.arange(1, len(D) + 1))).sum()


def alpha(b, c):
    best = -1
    for D0 in ([1.] * c, [.05] * (c - 1) + [1.], list(np.geomspace(.02, 1, c)), [.3] * c):
        R = minimize(lambda z: -(f(np.exp(z)) - b * np.exp(z).sum()), np.log(D0), method='BFGS', options=dict(maxiter=3000))
        best = max(best, -R.fun)
    return best


for c in range(1, 9):
    R = minimize_scalar(lambda b: b + max(alpha(b, k) for k in range(1, c + 1)), bounds=(.05, .95), method='bounded', options=dict(xatol=1e-5))
    print('at most', c, 'children: beta %.4f, alpha+beta %.4f' % (R.x, R.fun), flush=True)
for L in range(1, 7):
    R = minimize(lambda z: -f(list(np.exp(z)) + [1.]) / (1 + np.exp(z).sum()), np.log(np.geomspace(.05, .2, L)), method='Nelder-Mead',
                 options=dict(maxiter=20000, maxfev=20000, xatol=1e-9, fatol=1e-12))
    print('row with', L, 'leaves at every node: W/sum = %.6f, leaf weights' % -R.fun, np.round(np.exp(R.x), 4).tolist(), flush=True)
