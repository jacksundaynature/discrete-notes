"""Exact finite tests. Run with Python 3.9 or newer."""
from collections import Counter
from itertools import combinations, permutations
from math import factorial


def require(condition, label):
    if not condition:
        raise ValueError(label)


def reject(label, function, *args):
    try:
        function(*args)
    except ValueError as error:
        if str(error) != label:
            raise
        print("Rejected:", label)
        return
    raise RuntimeError("Control passed: " + label)


def edge(u, v):
    return ''.join(sorted((u, v)))


def cycle(order):
    return {edge(u, v) for u, v in zip(order, order[1:] + order[:1])}


def instance(n):
    middle = 'FIJ'[:n-9]
    order = 'ABDC' + middle + 'cEbaG'
    base = n + 14
    offsets = dict(zip('ABCabcDEG', [2, 2, 1, 5, 5, 4, 0, 3, 0]))
    offsets.update(dict.fromkeys(middle, 0))
    potential = {v: base + 2*p for v, p in offsets.items()}  # doubled
    doubled = dict.fromkeys(cycle('ABC') | cycle('abc'), 1)
    for path in ('AGa', 'BDEb', 'C' + middle + 'c'):
        for u, v in zip(path, path[1:]):
            doubled[edge(u, v)] = 2
    price = {}
    for u, v in combinations(sorted(order), 2):
        e = u + v
        if e in doubled or e in ('CD', 'Ec'):
            price[e] = base + offsets[u] + offsets[v] + int(e not in doubled)
        else:
            price[e] = 2 * base
    family = {'AB', 'C', 'D', 'ab', 'c', 'ABC', 'abc', 'DE', 'G'} | set(middle)
    return price, order, family, doubled, potential


def metric(price, order):
    require(len(set(order)) == len(order), "vertices")
    require(set(price) == {edge(u, v) for u, v in combinations(order, 2)}, "complete")
    for u, v, w in permutations(order, 3):
        require(0 < price[edge(u, v)] <= price[edge(u, w)] + price[edge(w, v)], "metric")


def bounds(price, order, family):
    tour = cycle(order)
    lower = dict.fromkeys(price.keys() - tour, 0)
    margins = {}
    for s in family:
        for t in family:
            require(not (set(s) & set(t) and set(s)-set(t) and set(t)-set(s)), "laminar")
        crossing = {e for e in price if (e[0] in s) != (e[1] in s)}
        high = max(price[e] for e in crossing & tour)
        low = min(price[e] for e in crossing - tour)
        margins[s] = low - high
        require(low > high, "positive margin")
        for e in crossing - tour:
            lower[e] = max(lower[e], low)
    require(min(lower.values()) > 0, "coverage")
    return lower, margins


def cut_histogram(order, doubled):
    # Fix the first vertex outside. Enumerate the rest in Gray order.
    adj = {v: [] for v in order}
    for (u, v), weight in doubled.items():
        adj[u].append((v, weight))
        adj[v].append((u, weight))
    inside = set()
    histogram = Counter()
    total = 0
    for i in range(1, 1 << (len(order)-1)):
        v = order[(i & -i).bit_length()]
        inside.symmetric_difference_update({v})
        for w, weight in adj[v]:
            total += weight if (v in inside) != (w in inside) else -weight
        histogram[total] += 1
    require(min(histogram) >= 4, "LP cut")
    return histogram


def tours(price, order):
    # Count oriented cycles by total cost, fixing the first vertex.
    root = order[0]
    layer = {(frozenset(order[1:]), root): Counter({0: 1})}
    for _ in order[1:]:
        following = {}
        for (remaining, last), counts in layer.items():
            for v in remaining:
                dest = following.setdefault((remaining - {v}, v), Counter())
                step = price[edge(last, v)]
                for cost, count in counts.items():
                    dest[cost + step] += count
        layer = following
    result = Counter()
    for (_, last), counts in layer.items():
        for cost, count in counts.items():
            result[cost + price[edge(root, last)]] += count
    require(sum(result.values()) == factorial(len(order) - 1), "tour count")
    return result


def certify(price, order, family, doubled, potential):
    n = len(order)
    base = n + 14
    metric(price, order)
    lower, margins = bounds(price, order, family)
    require(lower == {e: price[e] for e in lower}, "reconstruction")
    require(min(margins.values()) == 1, "minimum margin")
    cuts = cut_histogram(order, doubled)
    for v in order:
        require(sum(w for e, w in doubled.items() if v in e) == 4, "degree")
    for u, v in price:
        slack = 2*price[u+v] - potential[u] - potential[v]
        require(slack >= 0, "dual inequality")
        require((slack == 0) == (u+v in doubled), "tight support")
    lp = sum(potential.values())
    require(2*lp == sum(price[e]*w for e, w in doubled.items()), "duality")
    require(lp == n*base + 44, "LP value")
    ip = sum(price[e] for e in cycle(order))
    require(ip == lp + 2 and min(potential.values()) > 4, "budget")
    costs = tours(price, order)
    require(min(costs) == ip and costs[ip] == 2, "unique optimum")
    require(sum(count for c, count in costs.items() if c <= ip+n) == 2, "tour separation")
    print(f"n={n} cuts={sum(cuts.values())} min(2x)={min(cuts)} bounds={len(lower)} "
          f"LP={lp} oriented tours={sum(costs.values())} first two levels={sorted(costs.items())[:2]}")


def controls(price, order, family):
    altered = dict(price, AB=32, BF=29)
    metric(altered, order)
    for sets in (family, {'AB', 'C', 'D', 'ab', 'c', 'F', 'G'}):
        bounds(altered, order, sets)
    require(sum(altered[e] for e in cycle(order)) == 290, "modified cost")
    require(sum(altered[e] for e in cycle('ACDBFcEbaG')) == 289, "modified witness")
    require(min(tours(altered, order)) == 287, "modified optimum")
    print("Modified ten vertices: proposed 290, witness 289, minimum 287")
    small = dict(AB=7, BC=4, CD=4, AD=4, AC=5, BD=5)
    metric(small, 'ABCD')
    _, margins = bounds(small, 'ABCD', {'C', 'D'})
    require(margins == {'C': 1, 'D': 1}, "small margins")
    require(sum(small[e] for e in cycle('ABCD')) == 19, "small cost")
    require(min(tours(small, 'ABCD')) == 18, "small optimum")
    print("Four vertices: both margins 1, proposed 19, minimum 18")
    short = {e: c-1 if c < 48 else 46 for e, c in price.items() if 'F' not in e}
    short['Cc'] = 28
    metric(short, order.replace('F', ''))
    require(sum(short[e] for e in cycle('ACBDEbcaG')) == min(tours(short, 'ABDCcEbaG'))
            == 9*23 + 44, "shortened support")
    print("Shortened path: nine-vertex tour reaches LP bound 251")


def main():
    for n in (10, 11, 12):
        price, tour, family, doubled, potential = instance(n)
        certify(price, tour, family, doubled, potential)
    price, tour, family, doubled, potential = instance(10)
    require({e for e, c in price.items() if c < 48} == set(doubled) | {"CD", "Ec"}, "table")
    reject("coverage", certify, price, tour, family - {"D"}, doubled, potential)
    reject("positive margin", certify, dict(price, DE=26), tour, family, doubled, potential)
    reject("LP cut", certify, price, tour, family, dict(doubled, AC=0), potential)
    reject("dual inequality", certify, price, tour, family, doubled, dict(potential, A=29))
    reject("metric", certify, dict(price, AB=60), tour, family, doubled, potential)
    controls(price, tour, family)


if __name__ == "__main__":
    main()
