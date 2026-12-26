# independent check: trees as nested sorted tuples, cards by deleting each leaf
from itertools import combinations_with_replacement as C
from collections import Counter
from functools import lru_cache
L = ()
def node(a, b): return (a, b) if a <= b else (b, a)
def trees(n):
    if n == 1: return {L}
    return {node(a, b) for k in range(1, n // 2 + 1) for a in trees(k) for b in trees(n - k)}
def cards(t):
    a, b = t
    out = [b] if a == L else [node(c, b) for c in cards(a)]
    out += [a] if b == L else [node(a, c) for c in cards(b)]
    return out
for n in range(4, 13):
    T = sorted(trees(n)); D = [Counter(cards(t)) for t in T]
    # a bucket is stored as the bytes of its sorted card numbers (exact; fewer than 256 card shapes for n <= 12)
    num = {t: i for i, t in enumerate(sorted(trees(n - 1)))}
    ids = [bytes(num[c] for c in cards(t)) for t in T]
    first, more = {}, {}
    for tri in C(range(len(T)), 3):
        key = bytes(sorted(ids[tri[0]] + ids[tri[1]] + ids[tri[2]]))
        code = (tri[0] << 40) | (tri[1] << 20) | tri[2]
        old = first.setdefault(key, code)
        if old != code:
            more.setdefault(key, [old]).append(code)
    col = len(more)
    un = lambda c: (c >> 40, (c >> 20) & 0xfffff, c & 0xfffff)
    dis = sum(1 for v in more.values() for i in range(len(v)) for j in range(i) if not set(un(v[i])) & set(un(v[j])))
    common = max(sum((D[i] & D[j]).values()) for i in range(len(T)) for j in range(i)) if len(T) > 1 else None
    print(n, len(T), "classes", col, "disjoint_pairs", dis, "max_common", common, flush=True)
