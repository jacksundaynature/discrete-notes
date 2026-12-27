"""Direct development in Z/v, independent of the shape construction."""
from itertools import combinations
from math import comb


def expand(v, lines, negatives=True):
    p = v//4
    multipliers = {a for a in range(1, v, 4) if pow(a, (p-1)//2, p) == 1}
    if negatives:
        multipliers |= {-a for a in multipliers}
    return {tuple(sorted((a*x+t) % v for x in b))
            for b in lines for a in multipliers for t in range(v)}


def inspect(v, blocks):
    faces = [t for b in blocks for t in combinations(b, 3)]
    assert len(faces) == len(set(faces))
    assert all(tuple(sorted(-x % v for x in b)) in blocks for b in blocks)
    return len(faces)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Enable assertions")
    for v in (44, 76):
        with open(f"programs/seeds{v}.txt") as f:
            seeds = [tuple(map(int, line.split())) for line in f]
        assert all(len(set(b)) == len(b) == 4 and min(b) >= 0 and max(b) < v
                   for b in seeds)
        full = expand(v, seeds)
        assert inspect(v, full) == comb(v, 3)
        exchanged = next(b for b in sorted(full)
                         if all(tuple(sorted((t-x) % v for x in b)) != b for t in b))
        print(v, len(seeds), "seeds", len(full), "blocks", 4*len(full),
              "triples, exchanged orbit represented by", exchanged)
        for label, part in [("delete first", expand(v, seeds[1:])),
                            ("positive branch only", expand(v, seeds, False))]:
            assert part < full
            assert 4*len(part) < comb(v, 3)
            print(v, label, "fails with", 4*len(part), "covered triples")
