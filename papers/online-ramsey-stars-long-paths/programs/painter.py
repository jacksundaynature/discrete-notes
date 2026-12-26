"""Painter strategy of Theorem 1 against Builder; checks invariant (1) for EVERY selection F.
Weights are integers in units of 1/(4(k+1)). Plain Python 3."""
import itertools, random, sys

def tables(D, bonus=0):
    u = 4*(D+2)                      # one unit of weight
    m = D*(D+2)+1                    # (D+eps)/4
    T = 2*m + bonus                  # bonus>0 is the control: a claim that is too strong
    A = [0]+[u*d-4 for d in range(1, D-1)]+[u*(D-1), 4*m]
    C = [4*(D+1)*(d+1) for d in range(D+1)]
    B = [m+max(0, c-2*m) for c in C]
    return u, A, B, C, T

def paint(e, deg, marked, D, t):
    u, A, B, C, T = t
    a, b = e
    if deg[a] >= D or deg[b] >= D: return 'blue'
    inc = lambda v: (C[deg[v]+1]-C[deg[v]]) if v in marked else (A[deg[v]+1]-A[deg[v]])
    return 'red' if inc(a)+inc(b) <= 2*u else 'blue'

def worst(n, deg, marked, blue, t):
    """max over F (blue edges, max degree <= 2) of W(F)+2u|F|"""
    u, A, B, C, T = t
    best = -10**18
    fdeg = [0]*n
    def rec(i, size):
        nonlocal best
        if i == len(blue):
            W = sum((A[deg[v]] if v not in marked else (C[deg[v]], B[deg[v]], T)[fdeg[v]]) for v in range(n))
            best = max(best, W+2*u*size); return
        a, b = blue[i]
        rec(i+1, size)
        if fdeg[a] < 2 and fdeg[b] < 2:
            fdeg[a] += 1; fdeg[b] += 1; rec(i+1, size+1); fdeg[a] -= 1; fdeg[b] -= 1
    rec(0, 0)
    return best

def step(state, e, D, t):
    deg, marked, red, blue = state
    deg = list(deg)
    if paint(e, deg, marked, D, t) == 'red':
        deg[e[0]] += 1; deg[e[1]] += 1
        return (tuple(deg), marked, red | {e}, blue)
    return (tuple(deg), marked | set(e), red, blue | {e})

def exhaustive(n, k, bonus=0):
    D = k-1; t = tables(D, bonus); u = t[0]
    edges = list(itertools.combinations(range(n), 2))
    start = (tuple([0]*n), frozenset(), frozenset(), frozenset())
    seen = {start}; stack = [start]; bad = 0
    while stack:
        s = stack.pop()
        deg, marked, red, blue = s
        if worst(n, deg, marked, sorted(blue), t) > 2*u*(len(red)+len(blue)): bad += 1
        assert max(deg) <= D
        for e in edges:
            if e in red or e in blue: continue
            x = step(s, e, D, t)
            if x not in seen: seen.add(x); stack.append(x)
    return len(seen), bad

def random_games(n, k, games, moves, seed=1):
    D = k-1; t = tables(D); u = t[0]; rng = random.Random(seed); bad = 0; checked = 0
    edges = list(itertools.combinations(range(n), 2))
    for g in range(games):
        s = (tuple([0]*n), frozenset(), frozenset(), frozenset())
        for i in range(moves):
            free = [e for e in edges if e not in s[2] and e not in s[3]]
            if g % 2:   # Builder prefers high red degree
                e = max(free, key=lambda e: (s[0][e[0]]+s[0][e[1]], rng.random()))
            else:
                e = rng.choice(free)
            s = step(s, e, D, t)
            if len(s[3]) > 20: break
            checked += 1
            bad += worst(n, s[0], s[1], sorted(s[3]), t) > 2*u*(len(s[2])+len(s[3]))
    return checked, bad

if __name__ == "__main__":
    for k in range(4, 8):
        for n in range(2, 6):
            print(f"all Builder orders, k={k}, n={n}: boards {exhaustive(n, k)[0]}, violations {exhaustive(n, k)[1]}", flush=True)
    for k in (4, 5, 6):
        c, b = random_games(10, k, 120, 45)
        print(f"random games, k={k}, 10 vertices: positions {c}, violations {b}", flush=True)
    print("control 1 (internal weight raised by 16 units), k=4, n=5: violations", exhaustive(5, 4, 16)[1])
    def loose(e, deg, marked, D, t):      # control 2: Painter too ready to colour red
        u, A, B, C, T = t; a, b = e
        if deg[a] >= D or deg[b] >= D: return 'blue'
        inc = lambda v: (C[deg[v]+1]-C[deg[v]]) if v in marked else (A[deg[v]+1]-A[deg[v]])
        return 'red' if inc(a)+inc(b) <= 2*u+8 else 'blue'
    paint = loose
    print("control 2 (looser colouring rule), k=4, n=5: violations", exhaustive(5, 4)[1])
