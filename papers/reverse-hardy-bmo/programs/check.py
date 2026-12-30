"""Finite numerical tests. Only the standard library is needed."""
from decimal import Decimal, localcontext
from itertools import combinations_with_replacement
from math import exp, log, sqrt


def require(value, label):
    if not value:
        raise AssertionError(label)


def reject(value, label):
    require(not value, "missed negative control: " + label)
    print("rejected", label)


# Independent of the variance formula: integrate the centered profile in log x.
def integral(func, left, right, n=256):
    step = (right - left) / n
    total = func(left) + func(right)
    for i in range(1, n):
        total += (4 if i % 2 else 2) * func(left + step * i)
    return total * step / 3


def profile(p, b, n=256):
    if b <= 1:
        return 0.0
    mean = (1 + log(b)) / b
    cross = -log(mean)
    def integrand(u):
        return abs(exp(-u) - mean)**p * exp(u)
    total = (1 - mean)**p + integral(integrand, 0, cross, n)
    total += integral(integrand, cross, log(b), n)
    return (total / b)**(1 / p)


def optimize(p):
    # A finite grid and a local refinement, with no uniqueness assumption.
    grid = [1 + j / 10 for j in range(1, 191)]
    best = max(grid, key=lambda x: profile(p, x))
    lo, hi = best - 0.1, best + 0.1
    for _ in range(48):
        x, y = (2 * lo + hi) / 3, (lo + 2 * hi) / 3
        if profile(p, x, 1024) < profile(p, y, 1024):
            lo = x
        else:
            hi = y
    b = (lo + hi) / 2
    return b, profile(p, b, 2048)


with localcontext() as ctx:
    ctx.prec = 55
    low, high = Decimal(2), Decimal(8)
    for _ in range(160):
        mid = (low + high) / 2
        if mid > 1 + mid.ln() + mid.ln()**2:
            high = mid
        else:
            low = mid
    root = (low + high) / 2
    sharp = 2 * root.ln() / root
    print("b = %.15f, alpha_2 = %.15f" % (float(root), float(sharp)))
b2, alpha = float(root), float(sharp)
c = b2 / 2
profiles = {}
for p in (1, 1.2, 1.5, 1.75, 2, 3, 4):
    b, norm = optimize(p)
    profiles[p] = b, norm
    print("p=%g  b~%.5f  twice output oscillation~%.8f" % (p, b, 2 * norm))
    if p == 2:
        require(abs(b - b2) < 1e-5 and abs(2 * norm - alpha) < 1e-9, "profile")
    if p == 3:
        jump_norm = (0.001 * 0.999**3 + 0.999 * 0.001**3)**(1/3)
        ratio = profile(3, b / 0.002, 4096) / (2 * norm * jump_norm)
        print("p=3 fixed scale single step ratio %.7f" % ratio)
        reject(ratio >= 1, "p=3 fixed scale b/2")


def oscillation(values, p):
    avg = sum(values) / len(values)
    return (sum(abs(y - avg)**p for y in values) / len(values))**(1/p)


def step_mean_square(jumps, end):
    # Integrate Hf = A + B/x on each piece, directly around the global mean.
    cuts = sorted({0, end, *(a for a in jumps if a < end)})
    pieces = []
    area = 0.0
    for left, right in zip(cuts, cuts[1:]):
        A = sum(a >= right for a in jumps)
        B = sum(a for a in jumps if a <= left)
        logpart = log(right / left) if left else 0
        area += A * (right - left) + B * logpart
        pieces.append((left, right, A, B, logpart))
    mean = area / end
    total = 0.0
    for left, right, A, B, logpart in pieces:
        total += (A - mean)**2 * (right - left)
        if left:
            total += 2 * (A - mean) * B * logpart + B**2 * (1 / left - 1 / right)
    return sqrt(total / end)


def dual_value(p, b, jumps, s):
    # Compute the centered pairing directly, without using the kernel formula.
    mean = (1 + log(b)) / b
    edges = sorted({1, 1 / mean, b, *(a / s for a in jumps if 1 < a / s < b)})
    def weight(y):
        v = 1 / y - mean
        return abs(v)**(p-1) * (1 if v >= 0 else -1)
    def average(y):
        return sum(min(1, a / (s * y)) for a in jumps)
    # On (0,1) use the elementary integral of min(1,z/y).
    area = sum(z * (1 - log(z)) if z < 1 else 1 for z in (a/s for a in jumps))
    product = weight(1) * area
    mass = weight(1)
    for l, r in zip(edges, edges[1:]):
        area += integral(average, l, r, 96)
        product += integral(lambda y: weight(y)*average(y), l, r, 96)
        mass += integral(weight, l, r, 96)
    return (product - mass * area / b) / (b * profile(p, b, 1024)**p)


cases = 0
pairs = 0
for k in range(1, 5):
    for jumps in combinations_with_replacement([i/8 for i in range(1, 13)], k):
        values = [sum(a > j/8 for a in jumps) for j in range(8)]
        rhs = oscillation(values, 2)
        require(step_mean_square(jumps, c) + 1e-11 >= alpha * rhs, "fixed interval")
        for i in range(8):
            for j in range(i+1, 9):
                if values[i] == values[j-1]:
                    continue
                # Extend to the right through the zero tail to recover the mean.
                mu = sum(values[i:j]) / (j-i)
                prefix = [sum(a > r/8 for a in jumps) for r in range(12)]
                excess = sum(prefix[:j]) - mu * j
                end = j
                while end < 12 and excess > mu - prefix[end]:
                    excess -= mu - prefix[end]
                    end += 1
                tail = 0
                if excess > 1e-10:
                    value = prefix[end] if end < 12 else 0
                    tail = excess / (mu - value)
                for p in (1, 1.5, 2, 4):
                    moment = sum(abs(v-mu)**p for v in prefix[:end])
                    if tail:
                        moment += tail * abs(value-mu)**p
                    require(moment/(end+tail) + 1e-9 >= oscillation(values[i:j], p)**p, "prefix")
                pairs += 1
        cases += 1
print("fixed interval inputs", cases, "nonconstant subintervals", pairs)

for p in (1.2, 1.5, 2, 3, 4):
    b, norm = profiles[p]
    tests = 0
    for jumps in combinations_with_replacement([1/8, 1/4, 1/2, 3/4, 1, 3/2], 3):
        vals = [sum(a > j/8 for a in jumps) for j in range(8)]
        if not any(a < 1 for a in jumps):
            continue
        lhs = max(dual_value(p, b, jumps, s) for s in set(jumps) if s < 1)
        require(lhs + 2e-6 >= 2*oscillation(vals, 2), "dual")
        tests += 1
    print("p=%g  dual tests %d" % (p, tests))

reject(step_mean_square([0.5], c) >= (alpha + 0.0001) * 0.5, "increased constant")
for delta in (-0.1, 0.1):
    ratio = 2 * step_mean_square([0.5], c + delta) / alpha
    print("scale shift %+.1f ratio %.8f" % (delta, ratio))
    reject(ratio >= 1, "shifted scale %+.1f" % delta)
# The indicator of (10,11) occupies at most 1/11 of any prefix.
local = oscillation([0, 1], 2)
reject(sqrt(10) / 11 >= local, "prefix reduction without monotonicity")
reject(1 / 22 >= alpha * local, "reverse inequality without monotonicity")
print("PASS")
