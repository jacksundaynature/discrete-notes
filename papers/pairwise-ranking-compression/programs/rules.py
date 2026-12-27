"""Test all Boolean rules on comparisons between grid points without ties."""
from itertools import permutations, product


def horizontal_mask(bit, size):
    # Bit j is the value of truth table j on argument 'bit'.
    run = 1 << bit
    return ((1 << size) - 1) // ((1 << run) + 1) << run


def check(n):
    directions = 2 ** n
    size = 2 ** directions
    mask = [horizontal_mask(i, size) for i in range(directions)]
    full = directions - 1
    valid = (1 << size) - 1
    for i in range(directions):
        valid &= mask[i] ^ mask[full - i]
    reversible = valid

    # A column lists the levels assigned to x, y and z in one dimension.
    for columns in product(permutations(range(3)), repeat=n):
        x, y, z = zip(*columns)
        cycle = valid
        for u, v in ((x, y), (y, z), (z, x)):
            index = sum(1 << i for i in range(n) if u[i] < v[i])
            cycle &= mask[index]
        valid &= ~cycle

    projections = set()
    for i in range(n):
        table = sum(1 << s for s in range(directions) if s & (1 << i))
        projections.update((table, table ^ (size - 1)))
    assert len(projections) == 2 * n
    assert valid == sum(1 << f for f in projections)
    print(f"n={n} tables={size} triples={6**n} survivors={len(projections)}")
    if n == 3:
        majority = sum(1 << s for s in range(8) if bin(s).count("1") >= 2)
        assert reversible & (1 << majority)
        assert not valid & (1 << majority)
        print("control: majority passes reversal and fails transitivity")


if __name__ == "__main__":
    for dimension in range(1, 5):
        check(dimension)
