from periodic import find
for m in range(10, 31):
    good = [a for a in range(m) if find(m, a)]
    if good:
        print("m=%d k mod m in %s" % (m, sorted((a + 2) % m for a in good)), flush=True)
