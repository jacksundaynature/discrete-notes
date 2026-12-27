"""Audit both intervals by the exact defect and test the short-word counterexample."""


def threshold(n):
    for d in range(1, n):
        if 3*d >= n-4 or (n-2-3*d+1)//2 <= (d-1)//3:
            return d
    raise AssertionError(n)


def construct(n, m):
    agents = list(range(n))  # 0 is the centre.
    if m <= n:
        return agents[:m]
    if m < 2*n:
        return agents + agents[1:m-n+1][::-1]
    if m < 3*n:
        b = n-1-(m-2*n)
        outer = agents[1:b+1]
        inner = agents[b+1:]
        return outer + [0] + inner + [0] + inner*2 + outer[::-1]

    d = m-3*n
    a = 0 if 3*d >= n-4 else (n-2-3*d+1)//2
    t = a+d
    s = n-1-a-t
    triples = agents[1:s+1]
    doubles = agents[s+1:s+a+1]
    four = agents[s+a+1:]
    assert len(four) == t and t >= 4*a+1
    first = four[::-2]
    second = four[-2::-2]
    prefix = [0] + triples*2
    if a:
        prefix = triples + doubles + [0] + triples + doubles
    return prefix + four + [0, 0] + four + first + second + second + first + triples[::-1]


def defect(own, target, m):
    # Traverse cuts backwards, keeping the best available cut for outside goods.
    height = len(target)-1-len(own)
    best = height
    total = 0
    deleted = target[-1]
    for p in range(m, 0, -1):
        best = max(best, height)
        if p in own:
            total += height
            height += 1
        elif p in target:
            total += height
            if p != deleted:
                height -= 1
        else:
            total += best
    assert height == 0
    return total


def universal(word, n):
    turns = [[] for _ in range(n)]
    for p, owner in enumerate(word, 1):
        turns[owner].append(p)
    for leaf in turns[1:]:
        for own, target in ((turns[0], leaf), (leaf, turns[0])):
            if target and defect(own, target, len(word)) > 0:
                return False
    return True


def main():
    for n in (3, 25):
        agents = list(range(n))
        for j in range(n+1):
            old = agents + agents[:j][::-1]
            assert universal(old, n) == (j in (0, n))
            if 0 < j < n:
                # Common chronological ranking, delete the last centre good.
                scores = [len(old)-p for p in range(len(old))]
                own = sum(score for agent, score in zip(old, scores) if agent == j)
                assert old[-1] == 0 and scores[old.index(0)] - own == j
        print("Centre-first prefix reversal at n =", n, "passes only for j = 0 or n")
    count = 0
    for n in range(3, 56):
        for m in list(range(3*n)) + list(range(3*n+threshold(n), 4*n)):
            word = construct(n, m)
            assert len(word) == m and universal(word, n), (n, m)
            count += 1
    assert count == 5726
    print("Both intervals at orders 3 through 55:", count, "words passed")


if __name__ == "__main__":
    main()
