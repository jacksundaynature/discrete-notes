"""Check schemes from difference sets, without spectra or character sums."""
from itertools import product


def field(p):
    # Try X^4 = c0 + c1 X + c2 X^2 + c3 X^3. A full orbit proves
    # every nonzero residue is a unit, hence the quotient is a field.
    for c in product(range(p), repeat=4):
        x = (1, 0, 0, 0)
        powers = {}
        while x not in powers:
            powers[x] = len(powers)
            x = tuple((a + b*x[3]) % p for a, b in zip((0,) + x[:3], c))
        if len(powers) == p**4 - 1 and x == (1, 0, 0, 0):
            return c, powers
    raise ValueError("No generator found")


def products(blocks, p):
    # For the ordered pair (0,z), record every possible middle vertex x.
    color = {z: i for i, block in enumerate(blocks) for z in block}
    assert len(color) == sum(map(len, blocks)) == p**4
    assert all(color[tuple(-t % p for t in z)] == i for z, i in color.items())
    size = len(blocks)
    tables = [set() for _ in blocks]
    for z, h in color.items():
        counts = [0] * (size * size)
        for (a, b, c, d), i in color.items():
            diff = ((z[0]-a) % p, (z[1]-b) % p, (z[2]-c) % p, (z[3]-d) % p)
            counts[i * size + color[diff]] += 1
        tables[h].add(tuple(counts))
    return tables


for p in (3, 5):
    q = p*p
    coeff, log = field(p)
    zero = (0, 0, 0, 0)
    # Use the subfield tests for x and its norm, directly by powers.
    lines = {}
    B = set()
    for x, e in log.items():
        lines.setdefault(e % (q+1), set()).add(x)
        if (e * (q+1) * (p-1)) % (q*q-1) == 0:
            B.add(x)
    assert len(lines) == q+1 and all(len(line) == q-1 for line in lines.values())
    A = {x for x, e in log.items() if e % 2}
    C = set(log) - A - B
    blocks = [{zero}, A, B, C]
    tables = products(blocks, p)
    assert all(len(s) == 1 for s in tables)
    assert len(A) == (q*q-1)//2 and len(B) == (p-1)*(q+1)
    assert len(B) % (q-1) != 0
    print(f"p={p}, X^4 coefficients low to high {coeff}, sizes {list(map(len, blocks))}")
    for i, name in enumerate("IABC"):
        row = [next(iter(s))[5*i] for s in tables]
        print(f"{name}^2: {row}")
        if name == "B":
            assert row == [len(B), p*(p-1), p-2, p*(p-1)]
    if p == 3:
        # Keep only three odd directions as the proposed Latin square graph.
        small = lines[1] | lines[3] | lines[5]
        broken = products([{zero}, small, A - small, B, C], p)
        values = sorted({table[1*5+3] for table in broken[1]})
        assert len(values) > 1
        print(f"Control: three directions times B on those directions: {values}, closure fails")
