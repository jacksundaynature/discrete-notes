"""Compare the integer change of basis with a symbolic Delta recurrence."""
from collections import Counter
from math import comb

D = 18
S = 24


def symbolic_rows(limit):
    # A sorted tuple represents the indices of the factors b_i of a monomial.
    rows = [[Counter({(): 1})]]
    for n in range(limit):
        row = []
        for k in range(n + 2):
            entry = rows[n][k - 1].copy() if k else Counter()
            for i in range((n - k) // 2 + 1):
                for key, count in rows[n - i][k + i].items():
                    entry[tuple(sorted(key + (i,)))] += count
            row.append(entry)
        rows.append(row)
    return rows


def split(values, d):
    # Descending binomial degrees. Use only samples 0 through d.
    residual = values[:d + 1]
    parts = []
    for h in range(d, 0, -1):
        diff = residual[:h + 1]
        while len(diff) > 1:
            diff = [b - a for a, b in zip(diff, diff[1:])]
        r = (d - h) // 2
        shift = d - r - 1
        parts.append((r, h, shift, diff[0]))
        for s in range(d + 1):
            residual[s] -= diff[0] * comb(s + shift, h)
    parts.append(((d - 1) // 2, 0, 0, residual[0]))
    assert all(v == residual[0] for v in residual)
    return parts


def check():
    rows = symbolic_rows(D + S - 1)
    total = 0
    for d in range(1, D + 1):
        diagonal = [Counter()] + [rows[d + s - 1][s - 1] for s in range(1, S + 1)]
        keys = set().union(*diagonal)
        for key in sorted(keys):
            r = sum(key)
            assert 2 * r + len(key) == d
            values = [entry[key] for entry in diagonal]
            parts = split(values, d)
            for s in range(1, S + 1):
                polynomial = [0] * ((d + 1) // 2)
                for weight, h, shift, coefficient in parts:
                    polynomial[weight] += coefficient * comb(s + shift, h)
                target = [0] * len(polynomial)
                target[r] = values[s]
                assert polynomial == target, (d, key, s)
                total += 1
        print(f"d={d:2d} monomials={len(keys)}")
    print(f"matched {total} monomial and column pairs through d={D}, s={S}")

    for a in range(1, 9):
        q = 2**a
        d = q + 1
        constant = [comb(s + q, d) % 2 for s in range(d + 1)]
        sparse = [s % 2 for s in range(d + 1)]
        assert constant[:d] == sparse[:d] and constant[d] != sparse[d]
        assert split(constant, d)[0][-1] % 2 == 1
        assert split(sparse, d)[0][-1] % 2 == 0
    print("prefix collisions and distinct leading coordinates mod 2: d=3,5,9,17,33,65,129,257")


if __name__ == "__main__":
    check()
