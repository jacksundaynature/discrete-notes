"""Exact search on Pascal entries and a separate sweep over carry intervals."""
from itertools import combinations
from math import comb, isqrt, lcm, prod


def primes(limit):
    return [i for i in range(2, limit + 1)
            if all(i % d for d in range(2, isqrt(i) + 1))]


def valuation(x, p):
    e = 0
    while x % p == 0:
        e += 1
        x //= p
    return e


def geometry():
    pairs = 0
    overcounts = checks = 0
    for X in range(2, 401):
        row = [comb(X - 1, k) for k in range(X)]
        assert lcm(*row) * X == lcm(*range(1, X + 1))
        bands = {}
        for p in primes(X):
            pairs += 1
            vals = [valuation(c, p) for c in row]
            if X <= 100:
                half = vals[:(X+1)//2]
                expected = None
                if max(half):
                    expected = (p, max(half), [k for k, v in enumerate(half) if v == max(half)])
                assert sweep(X, p, len(half)) == expected
            b, multiplicity, power, digits = X, 1, 1, []
            while b >= p:
                b, digit = divmod(b, p)
                digits.append(digit)
                multiplicity *= p - digit
                power *= p
            assert max(vals) == len(digits) - valuation(X, p)
            if not max(vals):
                continue
            hits = {k + 1 for k, value in enumerate(vals) if value == max(vals)}
            assert len(hits) == b * multiplicity
            if power == p:
                j = X // p + 1
                t = j * p - X
                blocks = {u*p - s for u in range(1, j) for s in range(t)}
                assert hits == blocks
                bands.setdefault(j, []).append((p, t, hits))
            else:
                w = p - digits[-1]
                assert sum(i % p == 0 for i in hits) >= b * w
                assert 0 < (b + 1)*power - X <= w*(power // p)
                if max(vals) >= 2:
                    assert all(vals[k-1] >= max(vals)-1
                               for k in range(power//p, X+1, power//p))
        for n in range(2, (X+1)//2 + 1):
            D = 2*((X+1)//2 - n)
            h = X - (2*n - 1)
            assert D == h - h % 2
            first = set()
            endpoints = set()
            for j, items in sorted(bands.items()):
                choices = [(p, t, hits) for p, t, hits in items if len(hits) <= D]
                for p, t, hits in choices:
                    ends = set(range(p, X+1, p))
                    assert ends <= hits and not endpoints.intersection(ends)
                    endpoints.update(ends)
                if choices and (j+1)*(D+1) < X and 3*h <= X:
                    checks += 1
                    p, t, hits = max(choices)
                    block = set(range(p-t+1, p+1))
                    assert all(smaller <= hits for _, _, smaller in choices)
                    assert not first.intersection(block)
                    first.update(block)
                    if sum(s for _, s, _ in choices) > t:
                        overcounts += 1
            for p, t, hits in bands.get(2, []):
                assert (min(hits) > n) == (p <= X-n)
    assert (checks, overcounts) == (24861, 13529)
    assert [k for k in range(5) if comb(4,k) % 3 == 0] == [2]
    assert [k for k in range(9) if k % 2 and valuation(comb(8,k),2) == 3] == [1,3,5,7]
    print("X=2..400, prime pairs", pairs, "blocks", checks, "nested overcounts", overcounts)
    print("Half-row sweep checked against binomials for X=2..100")
    print("Control rejected: equality in the digit lower bound at X=9, p=2")
    print("Control rejected: ignoring the central position at X=5, p=3")


def search(n, r, bound):
    # Extend only when the LCM is still competitive.
    entries = [comb(r, k) for k in range(r//2+1)]
    best = bound + 1

    def visit(start, need, value):
        nonlocal best
        if not need:
            best = value
            return
        for k in range(start, len(entries)-need+1):
            if entries[k] >= best:
                break
            candidate = lcm(value, entries[k])
            if candidate < best:
                visit(k+1, need-1, candidate)
    visit(0, n, 1)
    return best


def optima():
    for n in range(2, 21):
        r = 2*n-2
        best = lcm(*[comb(r, k) for k in range(n)])
        winners = []
        while comb(r, n-1) <= best:
            cost = search(n, r, best)
            if cost < best:
                best, winners = cost, []
            if cost == best:
                winners.append(r)
            r += 1
        print("n", n, "minimum", best, "winning rows", *winners)
        if n == 3:
            assert 4 not in winners
        if n == 15:
            assert winners == [34] and best == 72382733280
            assert lcm(*(comb(34, k) for k in range(16) if k != 8)) == best
    print("Control rejected: first feasible row always wins")
    for r in range(28, 43):
        minimum = search(15, r, lcm(*range(1, r+2)))
        if r == 40:
            entries = [comb(40, k) for k in range(21)]
            exhaustive = min(lcm(*subset) for subset in combinations(entries, 15))
            assert minimum == exhaustive == 15486757846560
        print("fixed", r, minimum)
    assert comb(43, 14) == 78378960360


def sweep(X, p, holes):
    # Each factorial floor difference adds a periodic interval of ones.
    events = {}
    stop = (X+1)//2
    power = p
    while power <= X:
        residue = X % power
        if residue:
            for left in range(residue, stop, power):
                right = min(stop, left + power - residue)
                events[left] = events.get(left, 0) + 1
                events[right] = events.get(right, 0) - 1
        power *= p
    level = peak = last = count = 0
    indices = []
    for end in sorted(events):
        if level > peak:
            peak, count, indices = level, 0, []
        if level == peak and peak:
            count += end-last
            if count <= holes:
                indices.extend(range(last, end))
        level += events[end]
        last = end
    assert peak == valuation(power//p, p) - valuation(X, p)
    if peak and count <= holes:
        return p, peak, indices


def interval():
    m = 43728
    divisors = [7,5,43,13,101,37,5,7,61,19,191,5,17]
    ps = primes(43742)
    for i, d in enumerate(divisors, 1):
        assert d in ps and (m+i) % d == 0
        assert any((m+i) % q == 0 and q != d for q in ps)
    assert m+14 == 2*21871 and 21871 in ps
    print("quotients", *[(m+i)//d for i,d in enumerate(divisors,1)])
    denom = []
    for h in [0,1,2,3,4,5,6,12]:
        X = m+1+h
        holes = (X+1)//2 - 21865
        drops = [loss for p in ps if p <= X
                 if (loss := sweep(X, p, holes))]
        expected = {5: [(8747, 1, [8746,17493])], 12: [(21871, 1, [21870])]}
        assert drops == expected.get(h, [])
        denom.append(X*prod(p for p, _, _ in drops))
        print("h", h, "removable", drops, "denominator", denom[-1])
    assert denom[-1] > max(denom[:-1])
    assert denom[5] != m+6
    print("Control rejected: no saving at h=5")


if __name__ == "__main__":
    geometry()
    optima()
    interval()
