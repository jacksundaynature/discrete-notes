"""Compare direct norms with predicted solution sets. Run in one thread."""
from itertools import combinations_with_replacement, product
import numpy as np

tol = 1e-9
basis = np.array([[1, 1, -1, -1], [1, -1, 1, -1], [1, -1, -1, 1]]).T / 2
one = np.ones(4)
S = np.array([[0, 3, 3, 8], [3, 0, 8, 3], [3, 8, 0, 3], [8, 3, 3, 0]])
g0 = S.mean(axis=1) - S.mean()/2
J = np.eye(4) - np.ones((4, 4))/4
B = -J @ S @ J / 2
if not np.array_equal(B, (basis * [4, 4, -1]) @ basis.T):
    raise ArithmeticError("centred matrix")


def evaluate(a, d, b, t):
    g = g0 + basis @ [a, d, b] + t*one/4
    A = (g[:, None] + g[None, :] - S)/2
    sums = np.linalg.svd(A, compute_uv=False).cumsum()
    return np.append(sums, max(sums[0], 0.4*sums[-1]))


values = [0, 1, -1, 4, -4, np.sqrt(15), -np.sqrt(15)]
minimum = np.array([4, 8, 9, 9, 4])
counts = np.zeros(5, dtype=int)
cases = 0
for a, d, b, t in product([-1, 0, 1], [-1, 0, 1], values, range(-5, 6)):
    free = a == d == 0
    first = free and b*b <= min(5*(4-t), 3*(4+t)) + tol
    third = free and b == 0 and abs(t) <= 1
    mixed = free and abs(t-1) <= 2 and (t+1)**2 + 4*b*b <= 4 + tol
    predicted = [first, first, third, third and t == 0, mixed]
    observed = abs(evaluate(a, d, b, t) - minimum) <= tol
    if not np.array_equal(observed, predicted):
        raise ArithmeticError((a, d, b, t))
    counts += observed
    cases += 1
print("four-point cases", cases, "counts K1 K2 K3 K4 mixed", *counts)

for point, index in [((1,0,0,0), 1), ((0,0,4,0), 0),
                     ((0,0,1,0), 4), ((0,0,0,1), 3)]:
    if evaluate(*point)[index] <= minimum[index] + tol:
        raise ArithmeticError(point)
    print("rejected", point, ["K1", "K2", "K3", "K4", "mixed"][index])


def fan_test(beta, v, t, tau):
    if tau == 0:
        return t == 0 and not any(v)
    if any(w and abs(b) >= tau for b, w in zip(beta, v)):
        return False
    for sign in (-1, 1):
        cost = sum(w*w/(tau+sign*b) for b, w in zip(beta, v) if w)
        if cost > tau + sign*t + tol:
            return False
    return True


tests = matches = 0
for size in range(5):
    for beta in combinations_with_replacement(range(-2, 3), size):
        x = sorted(map(abs, beta), reverse=True) + [0]
        for row in product((-1, 0, 1), repeat=size+1):
            v, t = row[:-1], row[-1]
            A = np.diag(list(beta) + [t])
            A[-1, :-1] = A[:-1, -1] = v
            sums = np.linalg.svd(A, compute_uv=False).cumsum()
            for k, tau in enumerate(x):
                equal = abs(sums[k] - sum(x[:k+1])) <= tol
                if equal != fan_test(beta, v, t, tau):
                    raise ArithmeticError((beta, row, k))
                tests += 1
                matches += int(equal)
print("Ky Fan tests", tests, "equalities", matches)
