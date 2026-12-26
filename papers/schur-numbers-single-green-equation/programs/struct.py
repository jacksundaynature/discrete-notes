"""colourings of [N] that, in each residue class mod m, change colour at most c times."""
import sys
from sat import *

def structured(k, N, m, c):
    nv, cl, v = base(k, N)
    cl.pop()                                   # keep R/B symmetry choice free
    for r in range(m):
        row = [n for n in range(1, N + 1) if n % m == r]
        cnt = None                             # cnt[j]: at least j+1 changes so far
        for a, b in zip(row, row[1:]):
            nv += 1; d = nv
            for col in range(3):
                cl.append([d, -v(a, col), v(b, col)])
            new = list(range(nv + 1, nv + 1 + c)); nv += c
            cl.append([-d, new[0]])
            if cnt:
                for j in range(c):
                    cl.append([-cnt[j], new[j]])
                    if j + 1 < c:
                        cl.append([-d, -cnt[j], new[j + 1]])
                cl.append([-d, -cnt[c - 1]])
            cnt = new
    return nv, cl, v

def rows(w, m):
    out = []
    for r in range(1, m + 1):
        row = [(n, w[n - 1]) for n in range(1, len(w) + 1) if (n - r) % m == 0]
        segs = [[row[0][1], row[0][0], row[0][0]]]
        for n, ch in row[1:]:
            if ch == segs[-1][0]:
                segs[-1][2] = n
            else:
                segs.append([ch, n, n])
        out.append("%d: " % (r % m) + " ".join("%s[%d,%d]" % tuple(s) for s in segs))
    return "; ".join(out)

if __name__ == "__main__":
    for k in map(int, sys.argv[3:]):
        N = S(k)
        for m in (5, 4, 6, 3, 7, 11, 10, 9, 8):
            nv, cl, v = structured(k, N, m, int(sys.argv[1]))
            s = solve(nv, cl)
            if s:
                print(k, "m=%d" % m, rows(word(s, N), m), flush=True)
                if sys.argv[2] == "first":
                    break
        else:
            pass
