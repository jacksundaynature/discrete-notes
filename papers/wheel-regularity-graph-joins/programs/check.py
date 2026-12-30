"""Direct matching generators and multigraded Koszul differentials."""
from functools import lru_cache
from itertools import combinations, product
from math import comb


def bits(mask):
    while mask:
        bit = mask & -mask
        yield bit
        mask -= bit


def graphs(n):
    edges = [2**i + 2**j for i, j in combinations(range(n), 2)]
    for choice in range(1 << len(edges)):
        yield tuple(edges[i] for i in range(len(edges)) if choice >> i & 1)


def join(a, left, b, right):
    cross = tuple((1 << i) + (1 << j) for i in range(a) for j in range(a, a+b))
    return left + tuple(e << a for e in right) + cross


def powers(n, edges):
    # Enumerate all matching supports by extending with disjoint edges.
    generators = {0}
    while generators:
        generators = {s | e for s in generators for e in edges if not s & e}
        if generators:
            ideal = bytearray(1 << n)
            for s in generators:
                ideal[s] = 1
            for i in range(n):
                v = 1 << i
                for s in range(1 << n):
                    if ideal[s]:
                        ideal[s | v] = 1
            yield ideal


def rank(columns, p):
    pivots = {}
    if p == 2:
        for face in columns:
            x = sum(1 << (face ^ v) for v in bits(face))
            while x:
                lead = x.bit_length() - 1
                if lead not in pivots:
                    pivots[lead] = x
                    break
                x ^= pivots[lead]
    else:
        for face in columns:
            col = {face ^ v: (-1)**i % p for i, v in enumerate(bits(face))}
            while col:
                lead = max(col)
                if lead not in pivots:
                    inv = pow(col[lead], -1, p)
                    pivots[lead] = {k: c * inv % p for k, c in col.items()}
                    break
                factor = col[lead]
                for k, c in pivots[lead].items():
                    value = (col.get(k, 0) - factor * c) % p
                    if value:
                        col[k] = value
                    else:
                        col.pop(k, None)
    return len(pivots)


def koszul(ideal, w, p):
    # In the ideal, a wedge T is present exactly when x_(W minus T) belongs.
    # Return the Betti numbers indexed by quotient shift |W|-i-1.
    size = bin(w).count("1")
    groups = [[] for _ in range(size + 2)]
    t = w
    while True:
        if ideal[w ^ t]:
            groups[bin(t).count("1")].append(t)
        if not t:
            break
        t = (t - 1) & w
    ranks = [rank(group, p) for group in groups]
    result = {}
    for i in range(size + 1):
        value = len(groups[i]) - ranks[i] - ranks[i+1]
        if value:
            result[size-i-1] = value
    return result


@lru_cache(maxsize=128)
def factor(n, edges, p):
    tables = {}
    for q, ideal in enumerate(powers(n, edges), 1):
        tables[q] = koszul(ideal, (1 << n)-1, p)
    return tables


def transfer(a, left, b, right, q, p):
    # High degrees only. Infer the linear row separately by Euler sums.
    rows = {}
    for inside, edges, outside in [(a, left, b), (b, right, a)]:
        data = factor(inside, edges, p)
        for t in range(min(q-1, outside)+1):
            for r, h in data.get(q-t, {}).items():
                if r+t >= 2*q:
                    rows[r+t] = rows.get(r+t, 0) + comb(outside, t)*h
    return rows


def verify_join(a, left, b, right, p, stats):
    n = a+b
    for q, ideal in enumerate(powers(n, join(a, left, b, right)), 1):
        w = (1 << n)-1
        actual = koszul(ideal, w, p)
        predicted = transfer(a, left, b, right, q, p)
        balance = sum((-1)**bin(s).count("1") for s in range(w+1) if not ideal[s])
        linear = sum((-1)**r*h for r, h in predicted.items()) - balance
        if linear:
            predicted[2*q-1] = linear
        if predicted != actual:
            raise ValueError((a, left, b, right, p, q, predicted, actual))
        stats[0] += 1
        stats[1] += int(any(r >= 2*q for r in actual))


def wheel(n, m, clique):
    rim = tuple((1 << i) + (1 << ((i+1) % n)) for i in range(n))
    hubs = tuple(2**i + 2**j for i, j in combinations(range(m), 2)) if clique else ()
    return join(n, rim, m, hubs)


def verify_wheels(p, limit, hubs):
    count = 0
    for n in range(3, limit+1):
        for m in range(1, hubs+1):
            for clique in ([True] if m == 1 else [True, False]):
                ideals = list(powers(n+m, wheel(n, m, clique)))
                expected = (n+m)//2 if clique else min(n, (n+m)//2)
                if len(ideals) != expected:
                    raise ValueError("matching range")
                for q, ideal in enumerate(ideals, 1):
                    reg = 0
                    for w in range(1, 1 << (n+m)):
                        if ideal[w]:
                            reg = max(reg, max(koszul(ideal, w, p), default=0))
                    target = 2*q-1 + max(0, (n-2*q)//3)
                    if reg != target:
                        raise ValueError((n, m, clique, q, p, reg, target))
                    count += 1
    print(f"F_{p} wheel quotients: 3 <= n <= {limit}, 1 <= m <= {hubs}, all powers: {count}")


def signed_faces(mask):
    for i, bit in enumerate(bits(mask)):
        yield mask ^ bit, (-1)**i


def strips(j):
    # Expand the two expressions as words of unit and double tiles.
    even, odd = {}, {}
    for args in product(["12", "21"], repeat=j-1):
        even["1" + "".join(args)] = 1
        for word in ("2" + "".join(args), "".join(args) + "2"):
            odd[word] = odd.get(word, 0) + 1
    for cut in range(j-1):
        for args in product(["12", "21"], repeat=j-2):
            word = "".join(args[:cut]) + "22" + "".join(args[cut:]) + "1"
            odd[word] = odd.get(word, 0) + 1
    return {"1": odd, "2": even}


def integral_functional(n, j):
    lookup = strips(j)

    @lru_cache(maxsize=None)
    def evaluate(t):
        vertices = [v for v in range(n) if t >> v & 1]
        distances = [(b-a) % n for a, b in zip(vertices, vertices[1:]+vertices[:1])]
        word = "".join("1" if x % 2 else "2" for x in distances)
        if word.count("2") != j:
            return 0
        value = 0
        for i, distance in enumerate(distances):
            surplus = (distance - 1)//2
            strip = word[i+1:] + word[:i]
            value += (-1)**(i+1) * surplus * lookup[word[i]].get(strip, 0)
        return value

    return evaluate


def cycle_pairings():
    cases = 0
    for q, j in product(range(1, 5), range(1, 4)):
        n = 2*q + 3*j
        full = (1 << n) - 1
        ideal = list(powers(n, wheel(n, 0, False)))[q-1]
        a = [1 << (2*q-1 + 3*i) for i in range(j)]
        x = sum(a) * 3 + (1 << (n-1))
        # Remove a_1 from X, then independently replace each even-indexed
        # vertex of X (b_i) by its successor c_i, as in the row operation.
        selected = {x - a[0] - 2*sum(a) + sum(choice)
                    for choice in product(*[(v*2, v*4) for v in a])}
        phi = integral_functional(n, j)
        second_boundary = {}
        pairing = 0
        for facet, sign in signed_faces(x):
            if not ideal[full ^ facet]:
                raise ValueError("absent cycle term")
            pairing += sign * phi(facet)
            for row, value in signed_faces(facet):
                second_boundary[row] = second_boundary.get(row, 0) + sign*value
        if any(second_boundary.values()) or pairing <= 0:
            raise ValueError("cycle or pairing")
        rejected = False
        for indices in combinations(range(n), 2*j+1):
            t = sum(1 << vertex for vertex in indices)
            if ideal[full ^ t]:
                if sum(s * phi(f) for f, s in signed_faces(t)):
                    raise ValueError("functional on boundary")
                if sum(s for f, s in signed_faces(t) if f in selected):
                    rejected = True
        if not rejected:
            raise ValueError("incomplete row control")
        if (n, q) == (7, 2):
            column = (1 << 0) | (1 << 5) | (1 << 6)
            residual = sum(sign for f, sign in signed_faces(column) if f in selected)
            if not ideal[full ^ column] or residual != 1:
                raise ValueError("seven-cycle column")
            print("Reject the two-row cancellation on {1,6,7}: 0 vs", residual)
        cases += 1
        print(f"Cycle n={n}, q={q}, j={j}, integral pairing={pairing}")
    print("Integral cycle pairings and rejected incomplete functionals:", cases)


def controls():
    # Each deliberately wrong prediction must disagree with direct computation.
    cycle = tuple((1 << i) + (1 << ((i+1) % 5)) for i in range(5))
    cone = join(5, cycle, 1, ())
    ideals = list(powers(6, cone))
    # Compare full-support quotient Betti numbers in row r=2.
    for graph, n, ideal in [("C5", 5, next(powers(5, cycle))), ("C5 * K1", 6, ideals[0])]:
        rows = koszul(ideal, (1 << n) - 1, 3)
        if rows.get(2, 0) != 1:
            raise ValueError("pentagon homological degree")
        print(f"{graph}, q=1, r=2: quotient beta_{n-2} on full support = 1")
    observed = koszul(ideals[1], 63, 3).get(3, 0)
    same = factor(5, cycle, 3)[2].get(3, 0)
    if observed != 10 or same != 4:
        raise ValueError("lower-power control")
    wrong = same + factor(5, cycle, 3)[1].get(2, 0)
    if wrong == observed:
        raise ValueError("linear wheel control")
    print("Reject extending the split to the linear row of the five-rim wheel at q=2:", wrong, "vs", observed)
    large = wheel(8, 0, False)
    data = factor(8, large, 3)
    observed = koszul(list(powers(9, wheel(8, 1, True)))[1], 511, 3).get(4, 0)
    if observed != data[2].get(4, 0) + data[1].get(3, 0) or not data[1].get(3, 0):
        raise ValueError("lower-power control")
    print("Reject same-power-only transfer on the eight-rim wheel at q=2:", data[2].get(4, 0), "vs", observed)
    observed = koszul(bytearray([0, 0, 0, 1]), 3, 2).get(1, 0)
    if observed != 1 or transfer(1, (), 1, (), 1, 2):
        raise ValueError("linear control")
    print("Reject extending the split to the linear row of K2 at q=1: 0 vs", observed)
    for n, q, wrong in [(7, 2, 2*2-1), (5, 3, 2*3-1+(5-2*3)//3)]:
        ideal = list(powers(n+1, wheel(n, 1, True)))[q-1]
        value = max(max(koszul(ideal, w, 2), default=0) for w in range(1, 1 << (n+1)))
        if value == wrong:
            raise ValueError("wheel control")
        print(f"Reject altered wheel formula n={n}, q={q}: {wrong} vs {value}")


if __name__ == "__main__":
    controls()
    cycle_pairings()
    for p, sizes in [(2, [(4, 3), (5, 2)]), (3, [(4, 3)])]:
        for a, b in sizes:
            stats = [0, 0]
            for left in graphs(a):
                for right in graphs(b):
                    verify_join(a, left, b, right, p, stats)
            print(f"F_{p} all labeled {a}+{b} joins: {stats[0]} powers, {stats[1]} with nonlinear full support")
    verify_wheels(2, 8, 3)
    verify_wheels(3, 7, 2)
    verify_wheels(2, 10, 1)
    print("All comparisons passed.")
