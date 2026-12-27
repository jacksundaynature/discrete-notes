"""Work in the quadratic extension, with subfield scalars and a norm-one group."""
from itertools import combinations


def test(q, modulus):
    # Generate powers of T. Covering all nonzero residues certifies a field.
    order = q*q - 1
    exp = [1]
    for _ in range(order):
        x = exp[-1] << 1
        exp.append(x ^ modulus if x >= q*q else x)
    assert exp.pop() == 1 and set(exp) == set(range(1, q*q))
    log = {v: i for i, v in enumerate(exp)}

    def times(u, v):
        if not u or not v:
            return 0
        return exp[(log[u] + log[v]) % order]

    scalars = exp[::q+1]
    circle = exp[::q-1]
    assert len(scalars) == q-1 and len(circle) == q+1
    # The extension is a plane over the fixed field of the q-th power map.
    coords = {a ^ times(2, b): (a, b) for a in [0]+scalars for b in [0]+scalars}
    assert len(coords) == q*q

    def arc(points):
        for x, y, z in combinations(points, 3):
            # A ratio of two differences lies in the subfield iff the
            # difference of the logarithms is divisible by q+1.
            if (log[y ^ x] - log[z ^ x]) % (q+1) == 0:
                return False
        return True

    def quadratic_rank(points):
        # Span the six evaluation columns over the subfield. Encode field
        # entries as binary blocks, then take the binary dimension.
        width = order.bit_length()
        rows = []
        for z in sorted(points):
            x, y = coords[z]
            rows.append((1, x, y, times(x, x), times(x, y), times(y, y)))
        basis = {}
        for column in zip(*rows):
            for b in scalars:
                word = 0
                for entry in column:
                    word = (word << width) ^ times(b, entry)
                while word:
                    pivot = word.bit_length()
                    if pivot not in basis:
                        basis[pivot] = word
                        break
                    word ^= basis[pivot]
        r = q.bit_length() - 1
        assert len(basis) % r == 0
        return len(basis) // r

    h = {0, *circle}
    assert arc(h)
    counts = {}
    for p in sorted(h):
        used = h.copy()
        for b in scalars[1:]:
            small = {p ^ times(b, z ^ p) for z in h if z != p}
            assert len(small) == q+1 and used.isdisjoint(small)
            used.update(small)
            assert arc(small)
            rank = quadratic_rank(small)
            assert rank == (5 if p == 0 or q == 4 else 6)
            counts[rank] = counts.get(rank, 0) + 1
        assert used == set(coords)

    # Deliberately make a collinear triple. Also test that replacing one
    # point on the circle by the nucleus breaks the conic test only for q >= 8.
    assert not arc({0, 1, scalars[1]})
    punctured = h - {1}
    assert quadratic_rank(h) == 6
    assert quadratic_rank(punctured) == min(q+1, 6)
    print(f"q={q} modulus={modulus:#x} rank5={counts[5]} rank6={counts.get(6, 0)} "
          f"collinear triple rejected, punctured rank={quadratic_rank(punctured)}")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    for case in [(4, 0x13), (8, 0x43), (16, 0x11d), (32, 0x409)]:
        test(*case)
