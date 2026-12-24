"""Theorem 1: the preperiod of {a, ka, c} for even k>=4 and large c, from the recursion (2).

  python3 formula.py k a c      prints the preperiod, the period p0 of the table, E and the survivor
p0 is the least period if a class survives; if none survives (survivor 0), p0=(k+1)a is a multiple of it."""
import sys

def formula(k, a, c, add=0):
    """(preperiod, p0, E, survivor); add is added to every C_w (for controls)"""
    m = k//2; K = k+1; j, s = divmod(c % (K*a), a); word = []
    for w in range(a):
        d = (j + ((w+s) % a < s)) % K
        word.append(('O', d//2) if d % 2 else ('S', m - d//2))
    last = k+1; B = [[0]*a]                        # Theorem 2: nothing changes after turn k-1
    for t in range(last+1):
        B.append([max(0, B[t][(w+s) % a] - l) if X == 'O' else min(t+1, B[t][(w+s) % a] + l + 1) for w, (X, l) in enumerate(word)])
    def loss(t, w):
        X, l = word[w]; b = B[t][(w+s) % a]; return min(l, b if X == 'O' else t-b)
    D = max([t for t in range(1, last+1) if any(loss(t, w) != loss(t-1, w) for w in range(a))], default=0)
    alive = {X for w, (X, l) in enumerate(word) if loss(last, w) < l}
    assert len(alive) <= 1 and D <= k-1
    win = alive.pop() if alive else '0'; p0 = {'S': c+a, 'O': c+k*a, '0': K*a}[win]
    top = max([l for X, l in word if X == 'S'], default=0); E = max(D, top-1) if win == 'S' else D
    if E == 0: return 0, p0, 0, win
    C = []
    for w, (X, l) in enumerate(word):
        f = loss(E-1, w); hit = loss(E, w) > f
        if win == 'S' and X == 'S':
            if E >= top and hit: C.append((w, 2*l-k-2+E+f*(k-1)))
            if E == top-1 and l == top: C.append((w, E*(k+2)-k-1 + (4 if m == 2 else 0)))
        elif win == 'O' and X == 'O' and hit: C.append((w, E*k-2*(l-f)))
        elif win == '0' and hit: C.append((w, E*k-2 if X == 'O' else l*(k+1)+E-2*k-1))
    return E*c + max(w+1+a*(z+add) for w, z in C), p0, E, win

def bound(k, a):
    """the least c with condition (1)"""
    return 2*a*(k*(k+2) + (k//2+8)*(k+1))

if __name__ == '__main__':
    k, a, c = map(int, sys.argv[1:4]); assert k >= 4 and k % 2 == 0 and a >= 1
    print(*formula(k, a, c), '' if c >= bound(k, a) else '(c is below condition (1): not covered by the theorem)')
