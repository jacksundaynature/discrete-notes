# the three isomorphic exchanges in the direct proof that no acceptable graph exists for d = 2, n = 7 (table from ANS-957)
rows = [(['01', '021', '03451'], [(4, 6)], '26', '24'),
        (['01', '0231', '0451'], [(1, 2), (5, 6)], '36', '35'),
        (['021', '031', '0451'], [(1, 6)], '46', '14')]
ed = lambda a, b: frozenset((int(a), int(b)))
def test(paths, perm, dele, add):
    G = {ed(a, b) for w in paths for a, b in zip(w, w[1:])} | {ed(6, x) for x in (2, 3, 4, 5)}
    deg = [sum(v in e for e in G) for v in range(7)]
    assert len(G) == 11 and deg == [3] * 6 + [4]
    m = list(range(7))
    for a, b in perm:
        m[a], m[b] = b, a
    H = {frozenset(m[x] for x in e) for e in G}
    return ed(*dele) in G and ed(*add) not in G and H == (G - {ed(*dele)}) | {ed(*add)}
for r in rows:
    assert test(*r)
assert not test(rows[0][0], [(4, 6)], '26', '25')   # control: a wrong exchange
print('path lengths', [sorted(len(w) - 1 for w in r[0]) for r in rows])
# all triples of path lengths with sum 7 and at most one length 1
print('all triples', [(a, b, 7-a-b) for a in range(1, 8) for b in range(a, 8) if 7-a-b >= b and [a, b, 7-a-b].count(1) <= 1])
print('seven: ok')
