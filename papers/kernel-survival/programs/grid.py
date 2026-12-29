"""Find a supporting chord by replacing one endpoint at a time."""
from math import expm1, log, ceil

ratio = 1.01
n = ceil(log(10000) / log(ratio))
grid = [ratio**i / 1000 for i in range(n + 1)]
points = [(0., 0., -1, -1)]
for i, t in enumerate(grid):
    p = -expm1(-t)
    for j in range(i, n + 1):
        u = grid[j]
        q = -expm1(-u)
        den = t*p + u*q
        points.append((2*t*u/den, p*q*(t+u)/den, i, j))


def chord(a):
    left, right = points[0], points[-1]
    for step in range(80):
        b, s = left[:2]
        d, w = right[:2]
        assert b < a < d
        slope = (w-s)/(d-b)
        peak = max(points, key=lambda z: z[1] - slope*z[0])
        if peak[1] - s - slope*(peak[0]-b) <= 1e-14:
            assert slope > 0
            return left, right, s+slope*(a-b)
        # The peak with the opposite endpoint raises the chord at a.
        if peak[0] < a:
            left = peak
        else:
            right = peak
    raise ArithmeticError("no supporting chord")


print("last index", n, "points including zero", len(points))
for a in (0.2, 0.5, 1., 2.):
    left, right, value = chord(a)
    print(f"{a:g} {left[2:]} {right[2:]} {value:.10f}")
