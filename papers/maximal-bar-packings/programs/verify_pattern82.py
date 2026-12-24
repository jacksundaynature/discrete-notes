"""Checks the packing of density 24/41 (Section 2). Standard library only.
The cell in row r and column c gets the letter w[(c + 59 r) mod 82]."""
import os
from fractions import Fraction

N, STEP = 82, 59
HERE = os.path.dirname(os.path.abspath(__file__))
WORD = open(os.path.join(HERE, '..', 'data', 'word82.txt')).read().strip()
A = [3, 9, 15, 21, 28, 36, 50, 64, 72, 79]   # first cells of the horizontal bars
B = [8, 25, 41, 58, 70, 78]                  # first (top) cells of the vertical bars


def check(word, step=STEP):
    """True if the word gives a maximal packing by the bars of A and B."""
    owner = {}
    for starts, d, letter in ((A, 1, 'H'), (B, step, 'V')):
        for a in starts:
            for t in range(3):
                n = (a + t * d) % N
                if n in owner or word[n] != letter:
                    return False
                owner[n] = (a, letter)
    if any((word[n] != '.') != (n in owner) for n in range(N)):
        return False
    return all(any(word[(n + d * t) % N] != '.' for t in range(3)) for n in range(N) for d in (1, step))


if __name__ == '__main__':
    assert len(WORD) == N and check(WORD)
    covered = sum(c != '.' for c in WORD)
    print('packing: correct and maximal; bars', len(A) + len(B), 'covered', covered, 'of', N, 'density', Fraction(covered, N))
    bad = [(n, c) for n in range(N) for c in 'HV.' if c != WORD[n] and check(WORD[:n] + c + WORD[n + 1:])]
    print('controls: changes of one letter accepted:', len(bad), 'of', 2 * N, '; step 58 accepted:', check(WORD, 58))
    print('letters down a column:', ''.join(WORD[STEP * j % N] for j in range(N)))
