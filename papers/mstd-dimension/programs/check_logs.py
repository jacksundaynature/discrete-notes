"""Checks that the saved logs of the searches are complete, and adds up their counts."""
import glob, os, re

D = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "data")


def total(name, files, p, e, parts):
    seen, nodes, leaves = set(), 0, 0
    for f in files:
        text = open(f).read()
        done = re.findall(r"^DONE p=(\d+) a=(\d+) target=3 .*?part=(\d+)/(\d+) .*?nodes=(\d+) .*?leaves=(\d+) found=(\d+)", text, re.M)
        assert len(done) == 1 and "FOUND" not in text, f
        q, a, i, n, v, l, found = map(int, done[0])
        assert (q, a, n, found) == (p, e, parts, 0), f
        seen.add(i)
        nodes, leaves = nodes + v, leaves + l
    assert seen == set(range(parts)) and len(files) == parts, name
    print("%-46s parts %2d  states %10d  tested %10d  found 0" % (name, parts, nodes, leaves))


g = lambda *a: sorted(glob.glob(os.path.join(D, *a)))
for n in range(7, 12):
    for p in range(6, n):
        if (n, p) != (11, 6):
            total("%d points, p=%d" % (n, p), g("search_small", "n%d_p%d.txt" % (n, p)), p, n - p, 1)
total("11 points, p=6", g("search_small", "n11_p6", "*.txt"), 6, 5, 20)
for p in (11, 10, 9, 8, 7):
    total("12 points, p=%d" % p, g("search12", "p%d.txt" % p), p, 12 - p, 1)
total("12 points, p=6", g("search12", "p6", "*.txt"), 6, 6, 40)
total("12 points, p=8, without imposed centres", g("search12", "p8_without_lemma", "*.txt"), 8, 4, 10)
total("12 points, p=6, three imposed centres (flat7)", g("search12", "p6_three_centres.txt"), 6, 6, 1)
