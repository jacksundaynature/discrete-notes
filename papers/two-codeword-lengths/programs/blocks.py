"""Height four: parse forward from each of the four possible offsets."""
from itertools import product

WORDS = ("aababaababab", "abbbaabbbaab", "abbaaabbaaab", "abaaabaab", "abaabbbbab")


def require(test):
    if not test:
        raise ValueError("boundary check failed")


def meets(word, leaves):
    for start in range(4):
        i = start
        while i < len(word):
            for size in (2, 3, 4):
                part = word[i:i+size]
                if len(part) == size and part in leaves:
                    i += size
                    break
            else:
                return False
    return True


def binary():
    for pairs in ({"ab"}, {"ab", "ba"}):
        possible = [s for s in strings("ab", 3) if s[:2] not in pairs]
        total = 0
        counts = [0] * len(WORDS)
        for bits in product((False, True), repeat=len(possible)):
            triples = {s for s, take in zip(possible, bits) if take}
            if not triples or {"aaa", "bbb"} <= triples:
                continue
            short = pairs | triples
            leaves = short | {s for s in strings("ab", 4) if not s.startswith(tuple(short))}
            successes = [meets(w, leaves) for w in WORDS]
            require(any(successes))
            counts[successes.index(True)] += 1
            require(not meets("a"*17, leaves))
            total += 1
        print(sorted(pairs), total, counts)
        require(total == 3 * 2**(len(possible)-2) - 1)
        even = pairs | {s for s in strings("ab", 4) if s[:2] not in pairs}
        require(not any(meets(w, even) for w in WORDS))


def strings(alphabet, size):
    for letters in product(alphabet, repeat=size):
        yield "".join(letters)


if __name__ == "__main__":
    binary()
    print("Rejected constant inputs and deletion of all triples.")
