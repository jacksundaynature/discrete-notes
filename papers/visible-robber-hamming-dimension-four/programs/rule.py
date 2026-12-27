"""Apply the one- or two-step rule, in integer units."""
from itertools import combinations_with_replacement, product


def check(d, k):
    indices = range(d)
    additions = [a for a in product(range(k + 1), repeat=d) if sum(a) <= k]

    def good(x):
        high, second = sorted(x, reverse=True)[:2]
        return high < 2*k and high + second < 3*k and sum(x) < 4*k

    def move(x, p, a):
        return tuple(a[i] if i == p else x[i] + a[i] for i in indices)

    single = triangle = star = 0
    for x in combinations_with_replacement(range(2*k), d):
        if not good(x):
            continue
        for a in additions:
            y = [x[i] + a[i] for i in indices]
            i, j, h = sorted(indices, key=lambda t: -y[t])[:3]
            if y[j] + y[h] >= 3*k:
                is_triangle = True
            elif y[i] + y[h] >= 3*k and x[i] <= sum(x) - 3*k:
                is_triangle = False
            else:
                if y[i] + y[j] < 3*k:
                    p = max(indices, key=x.__getitem__)
                elif y[i] >= 2*k or y[i] + y[h] >= 3*k:
                    p = i
                else:
                    p = max((i, j), key=x.__getitem__)
                if not good(move(x, p, a)):
                    raise ValueError((d, k, x, a, p))
                single += 1
                continue

            for b in additions:
                z = [y[t] + b[t] for t in indices]
                if is_triangle:
                    p, q, _ = sorted((i, j, h), key=lambda t: -z[t])
                    triangle += 1
                else:
                    p, q = i, max((j, h), key=z.__getitem__)
                    star += 1
                if a[p] + b[p] > a[q] + b[q]:
                    p, q = q, p
                mid = move(x, p, a)
                if max(mid) >= 2*k or not good(move(mid, q, b)):
                    raise ValueError((d, k, x, a, b, p, q))
    print(d, k, single, triangle, star, triangle + star)


print("d k single triangle star double")
for budget in range(1, 9):
    check(4, budget)
check(5, 3)
