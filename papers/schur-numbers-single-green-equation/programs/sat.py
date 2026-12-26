"""SAT encoding.  usage as module; solver = any DIMACS solver with exit code 10/20."""
import subprocess, sys, glob, os, tempfile

CADICAL = os.environ.get("CADICAL") or sorted(glob.glob(os.path.expanduser("~/.elan/toolchains/*/bin/cadical")))[-1]
R, B, G = 0, 1, 2

def S(k):
    return 9 * k - (5 if k % 5 == 1 else 4)

def base(k, N):
    """colorings of [N]: R,B sum-free, no x+y+(k-2)z=t in G, colour of 1 is not R."""
    v = lambda n, c: 3 * (n - 1) + c + 1
    cl = []
    for n in range(1, N + 1):
        cl.append([v(n, c) for c in range(3)])
        cl += [[-v(n, a), -v(n, b)] for a, b in ((0, 1), (0, 2), (1, 2))]
    for x in range(1, N + 1):
        for y in range(x, N + 1 - x):
            for c in (R, B):
                cl.append(sorted({-v(x, c), -v(y, c), -v(x + y, c)}))
            z = 1
            while x + y + (k - 2) * z <= N:
                cl.append(sorted({-v(x, G), -v(y, G), -v(z, G), -v(x + y + (k - 2) * z, G)}))
                z += 1
    cl.append([-v(1, R)])
    return 3 * N, cl, v

def green_sum(k, N, nv, cl, v):
    """add: there are k green numbers whose sum is a green number <= N."""
    s = {}
    for j in range(1, k + 1):
        for t in range(j, N + 1):
            if j == 1:
                s[j, t] = v(t, G)
                continue
            nv += 1
            s[j, t] = nv
            opts = []
            for a in range(1, t - j + 2):
                nv += 1
                opts.append(nv)
                cl.append([-nv, v(a, G)])
                cl.append([-nv, s[j - 1, t - a]])
            cl.append([-s[j, t]] + opts)
    wit = []
    for t in range(k, N + 1):
        nv += 1
        wit.append(nv)
        cl.append([-nv, v(t, G)])
        cl.append([-nv, s[k, t]])
    cl.append(wit)
    return nv

def write(path, nv, cl):
    with open(path, "w") as f:
        f.write("p cnf %d %d\n" % (nv, len(cl)))
        f.writelines(" ".join(map(str, c)) + " 0\n" for c in cl)

def solve(nv, cl, proof=None):
    d = tempfile.mkdtemp()
    cnf = os.path.join(d, "f.cnf")
    write(cnf, nv, cl)
    args = [CADICAL, "-q", cnf]
    if proof:
        args = [CADICAL, "-q", "--lrat", "--no-binary", cnf, proof]
    p = subprocess.run(args, capture_output=True, text=True)
    assert p.returncode in (10, 20), p.stdout[-300:]
    if p.returncode == 20:
        return None
    lits = [int(x) for l in p.stdout.splitlines() if l.startswith("v ") for x in l[2:].split()]
    return set(x for x in lits if x > 0)

def word(model, N):
    return "".join("RBG"[next(c for c in range(3) if 3 * (n - 1) + c + 1 in model)] for n in range(1, N + 1))
