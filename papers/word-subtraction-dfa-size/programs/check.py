"""Finite verification by derivatives of move sets and by direct play."""
from itertools import product


def words(q, size):
    return map(''.join, product('0123456789'[:q], repeat=size))


def require(condition):
    if not condition:
        raise AssertionError("check failed")


def reachable(moves, alphabet):
    # Unfinished legal moves starting just after some P prefix.
    initial = frozenset(moves)
    states = [initial]
    ids = {initial: 0}
    edges = []
    for state in states:
        row = []
        for letter in alphabet:
            residual = {s[1:] for s in state if s.startswith(letter)}
            if '' not in residual:
                residual.update(initial)
            target = frozenset(residual)
            if target not in ids:
                ids[target] = len(states)
                states.append(target)
            row.append(ids[target])
        edges.append(row)
    return states, edges


def minimize(states, edges):
    labels = [int('' in state) for state in states]
    count = len(set(labels))
    while True:
        groups = {}
        updated = []
        for old, row in zip(labels, edges):
            key = (old, *(labels[v] for v in row))
            updated.append(groups.setdefault(key, len(groups)))
        if len(groups) == count:
            return count
        labels = updated
        count = len(groups)


def sparse():
    print("n reachable minimal full-dictionary minimal")
    for n in range(2, 11):
        full = set(words(2, n))
        small = {s for s in full if s.count('1') <= 1}
        states, edges = reachable(small, '01')
        size = minimize(states, edges)
        control = minimize(*reachable(full, '01'))
        print(n, len(states), size, control)
        require(len(states) == size == (n + 1) * 2**(n-1))
        require(control == 2*n < size)


def dense_move(s, broken=False):
    if s[-1] == '0':
        invert = s[-2] != '0'
    else:
        run = 1
        while run < len(s)-1 and s[-1-run] == s[-1]:
            run += 1
        invert = not broken and s[run] == s[-1]
    return (s[0] != '0') != invert


def outcome(word, moves, n):
    wins = False
    while len(word) >= n and word[-n:] in moves:
        wins = not wins
        word = word[:-n]
    return int(wins)


def covered(bits):
    n = len(bits) + 1
    return all(0 in bits[t//2 - 1:t-2] for t in range(3, n))


def dense(q, n, broken=False):
    moves = {s for s in words(q, n) if dense_move(s, broken)}
    expected = {(0, 0) + b for b in product((0, 1), repeat=n-3)
                if covered((0, 0) + b)}
    signatures = set()
    total = 0
    for tail in words(q, n-2):
        if tail[0] not in '01':
            continue
        w = '0' + tail
        seen = set()
        for p in words(2, n-1):
            u = p + w
            b = tuple(outcome(u[:i], moves, n) for i in range(n, 2*n-1))
            if b[0:2] != (0, 0) or not covered(b):
                continue
            require(b not in seen)
            seen.add(b)
            total += 1
            probes = ['1' + '0'*(n-1)]
            for j in range(2, n):
                probes.extend(['0'*j, '0'*(j-2)+'10'])
                for r in range(1, min(j-1, n-1-j)+1):
                    probes.extend('0'*(j-r)+str(a)*r for a in range(1, q))
            signatures.add(bytes(outcome(u+z, moves, n) for z in probes))
        require(seen == expected)
    require(total >= q**(n-3)*2**(n-3))
    return len(expected), total, len(signatures)


def check_dense():
    print("q n patterns prefixes signatures broken-signatures")
    for q, limit in [(2, 9), (3, 6), (4, 5)]:
        for n in range(4, limit+1):
            count, total, distinct = dense(q, n)
            bad_count, bad_total, bad = dense(q, n, True)
            print(q, n, count, total, distinct, bad)
            require((count, total) == (bad_count, bad_total))
            require(distinct == total)
            # Only in the smallest binary case do the two zero-ending
            # tests already separate all allowed letters and flags.
            require(bad == total if (q, n) == (2, 4) else bad < total)


if __name__ == '__main__':
    sparse()
    check_dense()
