"""Which pairs (n, m) have only admissible words, and the equivalence of condition (1)
with the condition of Ando, Hiai and Okubo after a rotation and an exchange of the letters. Exact arithmetic."""
from fractions import Fraction as F
from common import admissible, block_words, violated_arc, weight_interval

LIMIT = 9
print("Words in block form A^n1 B^m1 ... A^nK B^mK with n letters A and m letters B, 1 <= n <= m <= %d (rotations counted separately)" % LIMIT)
print("n m (n-2)(m-2) words not-admissible")
aho = arcs = 0
for n in range(1, LIMIT + 1):
    for m in range(n, LIMIT + 1):
        total = bad = 0
        for ns, ms in block_words(n, m):
            total += 1
            ok = admissible(ns, ms)
            bad += not ok
            if len(ns) > 1:
                u, w, low, high = weight_interval(ns, ms)
                # some admissible weight vector has a zero entry <=> admissible
                zero = any(low <= s <= high for s in [-x for x in u] + w)
                assert zero == ok
                aho += 1
                assert (violated_arc(ns, ms) is None) == ok   # arc form of the condition
                arcs += 1
            if len(ns) == 2:
                assert ok == (F(min(ns), n) + F(min(ms), m) >= F(1, 2))
        k = (n - 2) * (m - 2)
        assert (bad == 0) == (n == 1 or k <= 4)
        assert (k <= 4 or n == 1) == (F(1, n) + F(1, m) >= F(1, 2))
        print(n, m, k, total, bad)
print("zero-weight form agrees with the condition for", aho, "words with K >= 2")
print("arc form agrees with the condition for", arcs, "words with K >= 2")
