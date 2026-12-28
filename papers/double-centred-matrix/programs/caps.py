"""Compare sharp cap tests with every interlacing integer spectrum."""
from itertools import combinations_with_replacement, product


def gauge(values, k, p, q):
    return max(q*sum(sorted(values, reverse=True)[:k]), p*sum(values))


cases = strict = exact = 0
families = missing = 0
for size in range(1, 6):
    for core in combinations_with_replacement(range(-3, 4), size):
        x = sorted(map(abs, core), reverse=True) + [0]
        for k in range(1, size+2):
            for p, q in [(0, 1), (1, 2), (2, 5), (2, 3), (1, 1)]:
                c = gauge(x, k, p, q)
                m = 0
                for i in range(len(x)):
                    test = [20*z for z in x]
                    test[i] += 1
                    if gauge(test, k, p, q) > 20*c:
                        m += 1
                if m == len(x):
                    continue
                tail = [z for z in core if abs(z) < x[m-1]]
                families += 1
                all_so_far = True
                for r in range(x[m], x[m-1]+1):
                    best = x[:m] + [r] + x[m+1:]
                    nodes = [-r] + tail + [r]
                    intervals = [range(a, b+1) for a, b in zip(nodes, nodes[1:])]
                    worst = x[:m] + [max(abs(i.start), abs(i.stop-1)) for i in intervals]
                    costs = [gauge(x[:m] + list(map(abs, lam)), k, p, q)
                             for lam in product(*intervals) if max(map(abs, lam)) == r]
                    low, high = min(costs), max(costs)
                    if (low, high) != (gauge(best, k, p, q), gauge(worst, k, p, q)):
                        raise ArithmeticError((core, k, p, q, r))
                    all_so_far = all_so_far and high == c
                    if all_so_far != (high == c) or low < c:
                        raise ArithmeticError("inconsistent cap", core, k, p, q, r)
                    if r == x[m]:
                        if low != c:
                            raise ArithmeticError("unattained minimum")
                        missing += high > c
                    strict += low == c < high
                    exact += high == c
                    cases += 1
print("integer caps", cases, "all accepted", exact, "some but not all", strict)
print("nonunique cases", families, "without a nonempty sufficient cap", missing)
if missing == 0 or missing == families:
    raise ArithmeticError("missing endpoint coverage")

# Diagonal borders at the minimum radius, with integer-scaled norms.
for a, p, q, expected in [(4, 3, 5, (20, 24)), (3, 1, 2, (6, 7))]:
    costs = tuple(gauge([a, 2, t], 1, p, q) for t in (0, 2))
    if costs != expected:
        raise ArithmeticError((a, costs))
    print("core", (a, 2), "radius 2, scaled costs", *costs)
