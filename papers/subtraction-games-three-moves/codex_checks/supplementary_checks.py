"""Small independent controls and finite checks of the odd-ratio formula."""
import json
from pathlib import Path
from independent_check import require, root_length


def values(a, b, c, count):
    g = []
    for n in range(count):
        options = {g[n-d] for d in (a, b, c) if n >= d}
        v = 0
        while v in options:
            v += 1
        g.append(v)
    return g


def exact(a, b, c):
    # First repeated full recurrence state, with no assumed period formula.
    g = values(a, b, c, c)
    states = {bytes(g): 0}
    for n in range(c, 20000):
        options = {g[n-d] for d in (a, b, c)}
        v = 0
        while v in options:
            v += 1
        g.append(v)
        state = bytes(g[-c:])
        start = len(g)-c
        if state in states:
            previous = states[state]
            return previous, start-previous
        states[state] = start
    raise ValueError('state bound exceeded')


checks = {}
for a, b, c in ((2, 5, 21), (2, 5, 28), (1, 3, 5), (4, 12, 18),
                (2, 6, 9), (3, 7, 20), (3, 7, 30)):
    checks[str((a, b, c))] = exact(a, b, c)
games, mex_positions, bases = 0, 0, 0
for a in range(1, 26):
    for b in range(a+1, 53-a):
        if b % a or (b//a) % 2 == 0:
            continue
        bases += 1
        h = a+b
        for c in range(b+1, b+2*h+1):
            proposed = 2*a if c % a == 0 and (c//a) % 2 else c+b
            # Use the possibly nonprimitive period c+b >= c for Lemma 1.
            large_period = c+b
            g = values(a, b, c, 2*large_period)
            require(g[:large_period] == g[large_period:], 'odd-ratio recurrence')
            require(root_length(g[:large_period]) == proposed, 'odd-ratio minimum')
            games += 1
            mex_positions += len(g)
report = {'exact_state_controls': checks, 'odd_ratio_bases': bases,
          'odd_ratio_games': games, 'range': 'b < c <= b + 2(a+b), a+b <= 52',
          'mex_positions': mex_positions, 'pass': True}
Path(__file__).with_name('supplementary_results.json').write_text(
    json.dumps(report, indent=2)+'\n')
print(json.dumps(report, indent=2))
