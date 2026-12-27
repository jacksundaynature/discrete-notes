"""Independent turn-set audit and checks of the late-position inequalities."""


def turns():
    sets = {"C": [1, 41, 42], "A": [2, 33]}
    for i in range(15):
        sets[f"S{i}"] = [3+i, 18+i, 78-i]
    for i in range(7):
        j = (i+3) % 7
        sets[f"T{i}"] = [34+i, 43+i, 50+j, 66-i-j]
    assert sorted(p for row in sets.values() for p in row) == list(range(1, 79))
    return sets


def walk(own, target):
    height = [0]
    for pos in range(1, 79):
        height.append(height[-1] + (pos in target[:-1]) - (pos in own))
    total = 0
    for pos in range(1, 79):
        total += height[pos] if pos in own or pos in target else max(height[pos:])
    return total


def arcs(sets):
    for leaf in sorted(sets.keys() - {"C"}):
        for i, j in (("C", leaf), (leaf, "C")):
            yield i, j, walk(sets[i], sets[j])


def check_word():
    base = turns()
    scores = list(arcs(base))
    assert len(scores) == 46 and max(value for i, j, value in scores) == 0
    for i, j, value in scores:
        print(i, j, value)
    for p, q, bad, margin in [(2, 3, "A", 1), (43, 62, "T0", 18), (64, 78, "S14", 14)]:
        changed = turns()
        left, right = [next(k for k in changed if x in changed[k]) for x in (p, q)]
        changed[left].remove(p)
        changed[right].remove(q)
        changed[left] = sorted(changed[left] + [q])
        changed[right] = sorted(changed[right] + [p])
        errors = [(i, j, v) for i, j, v in arcs(changed) if v > 0]
        assert errors == [(bad, "C", margin)]
        print("Rejected", p, q, errors)


def candidates(n, d):
    m = 3*n+d
    for a in range((n-1-d)//2+1):
        t = a+d
        triples = n-1-a-t
        for v in range(triples+1):
            for w in range(triples-v+1):
                u = triples-v-w
                for z in range(t+v+1):
                    g = 2*n-t-v+w-z
                    if g <= n or g >= m:
                        continue
                    length = m-g-u
                    assert length == 3*t+2*v+z+1
                    low = (g+1+g+length)*length//2
                    high = g+1+t*(2*m+4)+v*(m+5)+z
                    difference = (t*(d-3*a-1)//2 - (n+a-2)*v
                                  - z*(2*g+z+1)//2 - (3*t+2*v)*w)
                    assert t*(d-3*a-1) % 2 == 0 and high-low == difference
                    if low > high + length-1 + min(2*t, 8):
                        continue
                    for first in range(1, g):
                        if a >= 2 and first <= a:
                            continue
                        extra = 2*min(t, first-1) if first <= 5 else 0
                        if a >= 2:
                            extra = min(extra, 2*max(4-a, 0))
                        room = m+4-2*g
                        delay = min(m-g-1, room) if u+w else m-g-1
                        if delay < 0:
                            continue
                        loss = u*max(first-2, 0) if room < 2 else 0
                        if low + loss <= high + delay + extra:
                            yield a, u, v, w, z, first
                            break


def check_counts():
    control = list(candidates(24, 6))
    print("Relaxation at 24,6 (a,u,v,w,z,first admissible centre start):", control)
    assert (1, 15, 0, 0, 0, 1) in control
    cases = 0
    for n in range(25, 55):
        for d in range(n):
            if d and (3*d >= n-4 or (n-2-3*d+1)//2 <= (d-1)//3):
                break
            assert not list(candidates(n, d)), (n, d)
            cases += 1
    print("25 through 54:", cases, "gap lengths including 3n, zero surviving tuples")


if __name__ == "__main__":
    check_word()
    check_counts()
