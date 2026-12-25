"""Input for windows_blocks.cpp: divides the windows of a certificate into blocks (sectors around the centre) and lists all positions that hit a window.
The division influences only the work, not the result.
Usage: windows_blocks.py CERTIFICATE DUAL T BLOCKS MAX_STATES_IN_MILLIONS PROGRAM
Exit status: that of the program (0 proved minimum >= T, 1 a cover of weight < T exists, 2 too many states, 3 invalid input)."""
import subprocess, sys
from math import atan2, pi
from lemma import hits, V
cert, dual, T, B, cap, program = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5]), sys.argv[6]
def rows(name): return [tuple(map(int, l.split())) for l in open(name) if l.strip()]
A, D = rows(cert), rows(dual); m, n, S = A[0]; M = D[0][0]; C = {r[:4]: r[4] for r in A[1:]}; Q = [r[:3] for r in D[1:]]; y = [r[3] for r in D[1:]]
sums = {}
for k, c in C.items(): sums[k[:2]] = sums.get(k[:2], 0)+c
ok = m % 2 == 0 and M > 0 and len(C) == len(A)-1 and min(C.values()) >= 0 and set(sums) == {(d, e) for d in V for e in (0, 1)} and set(sums.values()) == {S}
if not (ok and len(Q) == n == len(set(Q)) and min(y) >= 0 and all(t in V for t, i, j in Q)): print('invalid input'); sys.exit(3)
J = {w: i for i, w in enumerate(Q)}; h = m//2; G = max(max(abs(i), abs(j)) for t, i, j in Q)+1; box = range(-G, G+1)
def angle(w):
    a, b = w[1]+h*V[w[0]][0], w[2]+h*V[w[0]][1]
    return (atan2(b*3**.5/2, a-b/2+1e-9)+.3+.01*w[0]) % (2*pi)
size = [0]*B; place = [None]*n
for r, i in enumerate(sorted(range(n), key=lambda i: angle(Q[i]))): b = r*B//n; place[i] = (b, size[b]); size[b] += 1
P = []; R = 2*G+2*m      # every position that hits a window has |x|, |y| <= 2G+m+1 (Lemma 5)
for d in V:
    for e in (0, 1):
        for x in range(-R, R+1):
            for z in range(-R, R+1):
                p = [J[w] for w in hits(d, x, z, e, m, box) if w in J]
                if p: P.append((C.get((d, e, x, z), 0), p))
s = '%d %d %d %d %d %d\n' % (n, len(P), M, T, cap*10**6, B)+' '.join(map(str, size))+'\n'
s += ''.join('%d %d %d %d\n' % (*place[i], i, y[i]) for i in range(n))+''.join('%d %d %s\n' % (c, len(p), ' '.join(map(str, p))) for c, p in P)
r = subprocess.run([program], input=s, capture_output=True, text=True)
print('blocks: windows %d positions %d;' % (n, len(P)), r.stdout.strip().split('\n')[-1]); sys.exit(r.returncode)
