"""Lemma 4: each move makes the word, read from the end, lexicographically larger."""
import itertools

def moves(S, weak=False):
    for i in range(1, len(S) + 1):
        p = S[i-1]
        for q in V:
            if p < q or (weak and p == q): yield S[:i] + (q,) + S[i:]
        if i < len(S) and (p > S[i] or (weak and p == S[i])): yield S[:i] + S[i+1:]

V = (1, 2, 3, 4)
words = [w for k in range(1, 8) for w in itertools.product(V, repeat=k)]; n = 0
for S in words:
    for T in moves(S): assert S[::-1] < T[::-1], (S, T); n += 1
print(len(words), "words,", n, "moves: all go up")
back = sum(S in moves(T, True) for S in words if len(S) < 5 for T in moves(S, True))
print("control, moves next to an equal number allowed:", back, "moves that can be undone"); assert back
