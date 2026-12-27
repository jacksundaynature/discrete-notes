"""Use only rank prefixes and possible subsets of represented winners."""
from itertools import combinations, product
from collections import Counter


def committees(names, k):
    return {frozenset(t) for t in combinations(names, k)}


def valid(votes, w):
    k, n = len(w), len(votes)
    for r in range(1, len(votes[0]) + 1):
        counts = Counter(frozenset(row[:r]) for row in votes)
        for j in range(k):
            for seen in combinations(w, j):
                forbidden = w.difference(seen)
                common = Counter()
                for top, multiplicity in counts.items():
                    if not top & forbidden:
                        for c in top - w:
                            common[c] += multiplicity
                if k * max(common.values(), default=0) >= (j + 1) * n:
                    return False
    return True


def example():
    ballots = []
    for left, right in [('upq', 'vrs'), ('vrs', 'upq')]:
        for x, y in [('abc', 'def'), ('def', 'abc')]:
            ballots += [left + ''.join(i+j for i, j in zip(x, y)) + right] * 15
            for i, j in product(range(3), repeat=2):
                cycle = ''.join(x[(i+t) % 3]+y[(j+t) % 3] for t in range(3))
                ballots.append(cycle[:2]+left[0]+cycle[2:]+right[0]+'pqrs')
    swap = str.maketrans('abcdef', 'defabc')
    assert all(''.join(sorted(v)) == 'abcdefpqrsuv' for v in ballots)
    assert Counter(v.translate(swap) for v in ballots) == Counter(ballots)
    possible = committees('abcdefpqrsuv', 3)
    good = {w for w in possible if valid(ballots, w)}
    expected = {frozenset('abc'), frozenset('def')}
    for w in possible:
        if w & set('abcdef') and w & set('upq') and w & set('vrs'):
            expected.add(w)
        if {'u','v'} <= w or w & set('uv') and w & set('pq') and w & set('rs'):
            expected.add(w)
    assert expected == good
    parts = []
    while good:
        part = {good.pop()}
        while True:
            near = {t for t in good if any(len(t & w) == 2 for w in part)}
            if not near:
                break
            part.update(near)
            good -= near
        parts.append(part)
    def image(part):
        return {frozenset(''.join(w).translate(swap)) for w in part}
    assert sorted((len(part), part == image(part)) for part in parts) == [
        (1, False), (1, False), (66, True)]
    assert not any(image(p) == p for p in parts if len(p) == 1)
    print('96 voters: 220 triples, 68 fair, components 1 <-> 1 and 66 fixed')


def exchange():
    votes = ['01234', '02134', '04132']
    fair = {w for w in committees('01234', 3) if valid(votes, w)}
    assert {''.join(sorted(w)) for w in fair} == {'012', '013', '014', '024'}
    assert all(frozenset(w) not in fair for w in ('023', '034'))
    # Units of 1/3. At each intervening rank check all unpaid candidates.
    funds = [3, 3, 3]
    chosen = set()
    rank = 1
    for c, r, amounts in [('0', 1, [1]*3), ('1', 3, [1]*3), ('3', 4, [1]*3)]:
        for s in range(rank, r):
            for d in set('01234') - chosen:
                assert sum(f for f, v in zip(funds, votes) if d in v[:s]) < 3
        assert sum(amounts) == 3 and c not in chosen
        for i, amount in enumerate(amounts):
            assert c in votes[i][:r] and 0 <= amount <= funds[i]
            funds[i] -= amount
        chosen.add(c)
        rank = r
    assert not any(funds)
    print('Full-quota run 013, fair target 024: both 023 and 034 fail')
    for profile in [['012']*4, ['012', '102']]:
        assert not valid(profile, frozenset('02'))
    print('Unanimous second-rank and exact-quota first-rank controls rejected')


def tight_support():
    # The first two voters pay for a. At rank two the support of c
    # consumes a full unit, including every early supporter of b.
    prefixes = ['afg', 'agf', 'bca', 'cba', 'dfg', 'egd']
    votes = [row + ''.join(x for x in 'abcdefg' if x not in row) for row in prefixes]
    assert not valid(votes, frozenset('abc'))
    assert all(valid(votes, frozenset(w)) for w in ('abd', 'acd'))
    print('Tight support: abc rejected, abd and acd accepted')


if __name__ == '__main__':
    tight_support()
    exchange()
    example()
