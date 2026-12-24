"""Compare the tables written in Bars050T4/Cert34Data.lean with data/certificate_3_4.txt of the paper.

Usage: python3 check_tables34.py [path/to/certificate_3_4.txt] [path/to/Cert34Data.lean]
Standard library only. It reads the search trees F1_34, F2_34, Phi_34, St_34 (with their parts) and G1_34, G2_34 of the Lean file,
decodes the keys, and compares them with the certificate: the tables F1 and F2, the table phi extended by the two
reflections (as in programs/check_pair.py), the table S, and the legal columns of types (column_ok of programs/check_pair.py).
It also compares the constants D, P, Q, h and the bounds used in the Lean file. It prints 'equal' or the differences."""
import ast, itertools, os, re, sys

here = os.path.dirname(os.path.abspath(__file__))
cert = sys.argv[1] if len(sys.argv) > 1 else os.path.join(here, '..', '..', 'data', 'certificate_3_4.txt')
leanf = sys.argv[2] if len(sys.argv) > 2 else os.path.join(here, 'Bars050T4', 'Cert34Data.lean')

TY = '.<=>^|v'
LR = dict(zip(TY, '.>=<^|v')); UD = dict(zip(TY, '.<=>v|^'))
lr = lambda p: ''.join(LR[p[3 * r + 2 - c]] for r in range(3) for c in range(3))
ud = lambda p: ''.join(UD[p[3 * (2 - r) + c]] for r in range(3) for c in range(3))

def column_ok(c, K):  # as in programs/check_pair.py
    n = len(c); i = 0
    while i < n:
        x = c[i]; j = i
        if x == '.':
            while j < n and c[j] == '.': j += 1
            if j - i >= K: return False
        elif x in '<=>': j = i + 1
        else:
            if c[j] == '^': j += 1
            while j < n and c[j] == '|': j += 1
            end = j < n and c[j] == 'v'
            if end: j += 1
            s = c[i:j]; top = s[0] == '^'
            if not top and i > 0: return False
            if not end and j < n: return False
            if top and end:
                if len(s) != K: return False
            elif top or end:
                if len(s) >= K: return False
            elif len(s) > K - 2: return False
        i = j
    return True

# --- the certificate
H = {}; F = ({}, {}); phi = {}; St = {}
for l in open(cert):
    t = l.split()
    if not t: continue
    if t[0] == '#': H = {k: int(v) for k, v in (x.split('=') for x in t[1:])}; continue
    if t[0] == 'P':
        for x in {t[1], lr(t[1]), ud(t[1]), lr(ud(t[1]))}: phi[x] = int(t[2])
        continue
    if t[0] in ('F1', 'F2'): F[int(t[0][1]) - 1][(t[1], t[2])] = int(t[3])
    if t[0] == 'S': St[(t[1], t[2], t[3])] = int(t[4])
a, b, h = H['a'], H['b'], H['h']

def lab(x, L):  # label of check_pair.py -> number used in the Lean file
    if x.isdigit(): return int(x)
    if x in '^|v': return {'^': 20, '|': 21, 'v': 22}[x]
    return 10 + 'abcdefghij'.index(x)

def key(xs, base):
    k = 0
    for x in xs: k = k * base + x
    return k

# --- the Lean file
src = open(leanf).read()
defs = dict(re.findall(r'noncomputable def (\w+) : (?:T|G) := (.*?)\n(?:\n|/--|noncomputable)', src, re.S))

def parse(name):
    toks = re.findall(r'\(|\)|\.node|\.leaf|-?\d+|\w+', defs[name]); pos = [0]
    out = {}
    def rd():
        t = toks[pos[0]]; pos[0] += 1
        if t == '.leaf': return
        if t == '(':
            if toks[pos[0]] == '.node':
                pos[0] += 1; rd(); k = int(toks[pos[0]]); pos[0] += 1
                if toks[pos[0]] == '(' and toks[pos[0] + 1].lstrip('-').isdigit() and toks[pos[0] + 2] == ')':
                    v = int(toks[pos[0] + 1]); pos[0] += 3
                elif toks[pos[0]].lstrip('-').isdigit():
                    v = int(toks[pos[0]]); pos[0] += 1
                else:
                    v = None
                rd(); out[k] = v
                assert toks[pos[0]] == ')'; pos[0] += 1; return
            raise ValueError('unexpected ( in ' + name)
        out.update(parse(t))
    rd()
    return out

bad = []
def cmp(what, x, y):
    if x != y:
        bad.append(what); print('DIFFERENT:', what)

for w, (L, K) in enumerate(((a, b), (b, a))):
    good = {key([TY.index(ch) for ch in c], 7) for c in map(''.join, itertools.product(TY, repeat=h)) if column_ok(c, K)}
    cmp('G%d' % (w + 1), set(parse('G%d_34' % (w + 1))), good)
    want = {key([TY.index(ch) for ch in p], 7) * 23 ** h + key([lab(x, L) for x in c], 23): v for (p, c), v in F[w].items()}
    cmp('F%d' % (w + 1), parse('F%d_34' % (w + 1)), want)
    lo, hi = min(want.values()), max(want.values())
    cmp('bounds of F%d' % (w + 1), re.search(r'theorem F%d_34_bounds : F%d_34.allB \((-?\d+)\) (-?\d+)' % (w + 1, w + 1), src).groups(), (str(lo), str(hi)))
cmp('Phi', parse('Phi_34'), {key([TY.index(ch) for ch in z], 7): v for z, v in phi.items()})
mp = max(abs(v) for v in phi.values())
cmp('bound of Phi', re.search(r'theorem Phi_34_bounds : Phi_34.allB \((-?\d+)\) (-?\d+)', src).groups(), (str(-mp), str(mp)))
cmp('S', parse('St_34'), {(key([TY.index(ch) for ch in p], 7) * 12167 + key([lab(x, a) for x in c], 23)) * 343
    + key([TY.index(ch) for ch in t], 7): v for (p, c, t), v in St.items()})
ms = max(abs(v) for v in St.values())
cmp('bound of S', re.search(r'theorem St_34_bounds : St_34.allB \((-?\d+)\) (-?\d+)', src).groups(), (str(-ms), str(ms)))
cmp('constants of kind 1', re.search(r'chk1S F1_34 Phi_34 St_34 (\d+) (\d+) (\d+) (\d+) (\d+)', src).groups(), tuple(map(str, (a, h, H['D'], H['P'], H['Q']))))
cmp('constants of kind 2', re.search(r'chk2 F2_34 Phi_34 (\d+) (\d+)', src).groups(), (str(b), str(h)))
print('equal' if not bad else 'DIFFERENT: ' + ', '.join(bad))
sys.exit(1 if bad else 0)
