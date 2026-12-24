"""Rational interval referee checker, using normalized linear systems for PF rays.

No code is imported from either supplied verifier. All decisions are exact.
The grid is decimal, with outward rounding after each interval operation.
"""
import copy
import json
from fractions import Fraction as F
from pathlib import Path

SOURCE = Path(__file__).resolve().parent / 'cert55.json'
GRID = 10**100

class Interval:
    __slots__ = ('lo', 'hi')
    def __init__(self, lo=0, hi=None):
        lo = F(lo); hi = lo if hi is None else F(hi)
        assert lo <= hi
        self.lo = F((lo*GRID).__floor__(), GRID)
        self.hi = F((hi*GRID).__ceil__(), GRID)
    @staticmethod
    def lift(x):
        return x if isinstance(x, Interval) else Interval(x)
    def __add__(self, other):
        other = self.lift(other)
        return Interval(self.lo + other.lo, self.hi + other.hi)
    __radd__ = __add__
    def __neg__(self):
        return Interval(-self.hi, -self.lo)
    def __sub__(self, other):
        return self + -self.lift(other)
    def __rsub__(self, other):
        return self.lift(other) + -self
    def __mul__(self, other):
        other = self.lift(other)
        v = [a*b for a in (self.lo, self.hi) for b in (other.lo, other.hi)]
        return Interval(min(v), max(v))
    __rmul__ = __mul__
    def __truediv__(self, other):
        other = self.lift(other)
        assert other.lo > 0 or other.hi < 0, 'division by interval containing zero'
        return self * Interval(1/other.hi, 1/other.lo)
    def __rtruediv__(self, other):
        return self.lift(other) / self

def dot(a, b):
    assert len(a) == len(b)
    return sum((x*y for x, y in zip(a, b)), Interval())

def matvec(a, z):
    return [dot(row, z) for row in a]

def transpose(a):
    return list(map(list, zip(*a)))

def product(a, b):
    return [[dot(row, col) for col in transpose(b)] for row in a]

def linear_solve(a, b):
    """Interval forward elimination and back substitution; b is one column."""
    n = len(a)
    a = [list(row) for row in a]; b = list(b)
    for j in range(n):
        choices = [i for i in range(j, n) if a[i][j].lo*a[i][j].hi > 0]
        assert choices, ('no nonzero pivot', j)
        i = max(choices, key=lambda i: min(abs(a[i][j].lo), abs(a[i][j].hi)))
        a[j], a[i] = a[i], a[j]; b[j], b[i] = b[i], b[j]
        for i in range(j+1, n):
            ratio = a[i][j] / a[j][j]
            for k in range(j+1, n):
                a[i][k] = a[i][k] - ratio*a[j][k]
            b[i] = b[i] - ratio*b[j]
            a[i][j] = Interval()
    x = [Interval() for _ in range(n)]
    for j in reversed(range(n)):
        x[j] = (b[j] - dot(a[j][j+1:], x[j+1:])) / a[j][j]
    return x

def eigenray(a, anchor):
    """At the already proved PF root, replace one dependent row by y[0]=anchor."""
    n = len(a)
    b = [[a[i][j] - int(i == j) for j in range(n)] for i in range(n)]
    b[0] = [Interval(int(j == 0)) for j in range(n)]
    y = linear_solve(b, [Interval(anchor)] + [Interval() for _ in range(n-1)])
    assert all(z.lo > 0 for z in y), 'PF ray not positive'
    return y

def check(c, verbose=True, forced_x=None):
    emit = print if verbose else lambda *args: None
    w, v0, v1 = '0010110110110100', '1011000', '1101000'
    support = [i for i, letter in enumerate(w) if letter == '0']
    p = len(w); n = len(support)
    assert n == 8 and w == w[::-1] and v0[::-1] in v1+v1
    s = c['S']; assert type(s) is int and s > 0
    assert len(c['extra']) == 17 and all(len(row) == p for row in c['extra'])
    assert all(len(c[key]) == p for key in ('y0', 'l0', 'l1'))
    assert len(c['U']) == n and all(len(row) == n for row in c['U'])
    center = F(c['xnum'], s)
    bracket = (center-F(1,10**55), center+F(1,10**55)) if forced_x is None else forced_x
    x = Interval(*bracket)
    assert 0 < x.lo < x.hi < 1
    def matrices(xx):
        powers = [Interval(1)]
        for _ in range(p):
            powers.append(powers[-1]*xx)
        weights = [z/(1-powers[-1]) for z in powers]
        return [[[(weights[1+(i-j-1)%p] if w[i] == letter else Interval())
                  for j in range(p)] for i in range(p)] for letter in '01']
    def apply(aa, text, z):
        for letter in text:
            z = matvec(aa[int(letter)], z)
        return z
    trial = [Interval(F(z, s)) for z in c['y0']]
    assert all(trial[i].lo > 0 for i in support)
    assert all(trial[i].lo == trial[i].hi == 0 for i in range(p) if i not in support)
    left = apply(matrices(Interval(x.lo)), v0, trial)
    right = apply(matrices(Interval(x.hi)), v0, trial)
    assert all(left[i].hi < trial[i].lo and trial[i].hi < right[i].lo for i in support), 'root bracket'
    emit('ROOT BRACKET PASS; reciprocal approximately', float(1/x.lo))
    aa = matrices(x)
    def restricted(text):
        columns = []
        for j in support:
            col = apply(aa, text, [Interval(int(i == j)) for i in range(p)])
            columns.append([col[i] for i in support])
        result = transpose(columns)
        assert all(z.lo > 0 for row in result for z in row)
        return result
    m0, m1 = restricted(v0), restricted(v1)
    y0 = eigenray(m0, F(c['y0'][support[0]], s))
    l0 = eigenray(transpose(m0), F(c['l0'][support[0]], s))
    l1 = eigenray(transpose(m1), F(c['l1'][support[0]], s))
    y1 = eigenray(m1, 1)
    normalization = dot(l0, y0)
    l0 = [z/normalization for z in l0]
    emit('PF ENCLOSURES PASS via four normalized interval linear systems')
    def embed(z):
        zz = [Interval() for _ in range(p)]
        for i, value in zip(support, z):
            zz[i] = value
        return zz
    def phase_rows(text, base):
        # l_phase = l_base A_suffix, with the full row extended using l=l A_text.
        row = embed(base)
        for letter in reversed(text):
            row = matvec(transpose(aa[int(letter)]), row)
        rows = [None] * len(text); rows[0] = row
        for j in reversed(range(1, len(text))):
            row = matvec(transpose(aa[int(text[j])]), row)
            rows[j] = row
        return rows
    phases0, phases1 = phase_rows(v0, l0), phase_rows(v1, l1)
    gain = F(*c['G']); assert gain > 0
    dual = phases1 + [[gain*z for z in row] for row in phases0]
    dual += [[Interval(F(z, 2**40)) for z in row] for row in c['extra']]
    assert all(z.lo >= 0 for row in dual for z in row)
    assert all(z.lo > 0 for z in dual[0])
    free = {}
    for offset, text in ((0, v1), (7, v0)):
        for j, letter in enumerate(text):
            free[offset+(j+1)%7, int(letter)] = offset+j
    needed = {(i, a) for i in range(len(dual)) for a in (0, 1)} - set(free)
    seen = set(); theta = F(0)
    for i, a, weights in c['comb']:
        assert (i, a) in needed and (i, a) not in seen, 'duplicate/unexpected edge'
        seen.add((i,a))
        assert all(type(z) is int and z >= 0 and 0 <= j < len(dual) for j,z in weights)
        total = sum(z for j, z in weights)
        assert total < 2**40, 'noncontracting edge'
        theta = max(theta, F(total, 2**40))
        lhs = matvec(transpose(aa[a]), dual[i])
        rhs = [sum((F(z,2**40)*dual[j][k] for j,z in weights), Interval()) for k in range(p)]
        assert all(a.hi <= b.lo for a,b in zip(lhs, rhs)), ('dual inequality', i, a)
    assert seen == needed, 'missing dual edge'
    assert theta < F(99981, 100000)
    emit('F1 PASS:', len(dual), 'functionals;', len(free), 'exact phase edges;',len(seen),'contracting edges; theta <', float(theta))
    initial = [Interval(int(i == p-1)) for i in range(p)]
    z0 = matvec(aa[0], initial)
    s0 = dot(phases0[0], z0)
    target = dot(phases1[0], embed(y0))*s0
    assert target.lo > 0
    def h_upper(z):
        return max(dot(row,z).hi for row in dual)
    exits = []
    def check_exit(z, name):
        bound = h_upper(z)
        assert bound < target.lo, ('first-exit gap', name, float(bound/target.lo))
        exits.append((1-bound/target.lo, name))
    def dominate(z, ray):
        assert all(ray[i].lo > 0 for i in support)
        multiplier = max(z[i].hi/ray[i].lo for i in support)
        assert all(z[i].hi == 0 for i in range(p) if i not in support)
        return [multiplier*v for v in ray]
    check_exit(matvec(aa[1],initial), 'initial 1')
    boundaries = []
    z = z0
    for r in range(4):
        boundaries.append((z, 'r='+str(r)))
        z = apply(aa, v0, z)
    boundaries.append((dominate(z, embed(y0)), 'r>=4'))
    # Enumerate the two-branch prefix trie. The first letters agree, the second differ.
    assert v0[0] == v1[0] and v0[1] != v1[1]
    for z, label in boundaries:
        a_path = z
        for i, letter in enumerate(v0):
            if i != 1:
                check_exit(matvec(aa[1-int(letter)],a_path), (label,'v0',i))
            a_path = matvec(aa[int(letter)],a_path)
        b_path = z
        for j in range(5):
            if j == 4:
                b_path = dominate(b_path, embed(y1))
            next_boundary = apply(aa,v1,b_path)
            phase = b_path
            for i, letter in enumerate(v1):
                if j > 0 or i >= 2:
                    check_exit(matvec(aa[1-int(letter)],phase), (label,'v1',j,i))
                phase = matvec(aa[int(letter)],phase)
            b_path = next_boundary
    gap, location = min(exits, key=lambda z:z[0])
    assert gap > F(2065,1000000)
    emit('F2 PASS:',len(exits),'exit inequalities; uniform relative gap >',float(gap),'at',location)
    # Deflate the PF eigenvalue and prove strict positivity in a coordinate cone.
    residual = [[m0[i][j]-y0[i]*l0[j] for j in range(n)] for i in range(n)]
    basis = [[Interval(F(z,s)) for z in row] for row in c['U']]
    row = [dot([phases1[0][i] for i in support], col) for col in transpose(basis)]
    assert row[0].lo*row[0].hi > 0, 'undetermined cone orientation'
    if row[0].hi < 0:
        for i in range(n):
            basis[i][0] = -basis[i][0]
        row[0] = -row[0]
    rb = product(residual, basis)
    conjugate = transpose([linear_solve(basis, col) for col in transpose(rb)])
    delta = [s0*y0[j]-z0[i] for j,i in enumerate(support)]
    coord = linear_solve(basis, delta)
    absmax = lambda z: max(abs(z.lo),abs(z.hi))
    losses = []
    for r in range(40):
        loss = dot(row,coord)
        assert loss.lo > 0, ('F3 finite positivity',r)
        losses.append((float(loss.lo/target.hi),float(loss.hi/target.lo)))
        if coord[0].lo > 0:
            gamma = [absmax(z)/coord[0].lo+F(1,10**30) for z in coord[1:]]
            lower = conjugate[0][0].lo - sum(absmax(z)*g for z,g in zip(conjugate[0][1:],gamma))
            invariant = lower > 0 and all(
                absmax(conjugate[i][0])+sum(absmax(z)*g for z,g in zip(conjugate[i][1:],gamma)) <= gamma[i-1]*lower
                for i in range(1,n))
            positive = row[0].lo > sum(absmax(z)*g for z,g in zip(row[1:],gamma))
            if invariant and positive:
                emit('F3 PASS: direct r=0..%d; invariant positive cone from r=%d'%(r,r))
                emit('Relative losses:', losses)
                return {'theta':theta, 'gap':gap, 'exits':len(exits), 'cone_start':r}
        coord = matvec(conjugate, coord)
    raise AssertionError('No invariant cone by r=39')

if __name__ == '__main__':
    c = json.loads(SOURCE.read_text())
    result = check(c)
    print('ORIGINAL PASS')
    controls = []
    z=copy.deepcopy(c); z['xnum'] += z['S']//10**6; controls.append(('shifted_root',z))
    z=copy.deepcopy(c); z['comb'].pop(); controls.append(('missing_edge',z))
    z=copy.deepcopy(c); z['comb'][0][2]=[]; controls.append(('zero_rhs',z))
    z=copy.deepcopy(c); z['comb'][0][2][0][1]=-1; controls.append(('negative_weight',z))
    z=copy.deepcopy(c); z['extra'][0][0]*=2; controls.append(('changed_functional',z))
    z=copy.deepcopy(c); z['G']=[1,10**10]; controls.append(('changed_cycle_scale',z))
    z=copy.deepcopy(c); z['U']=[[0]*8 for _ in range(8)]; controls.append(('singular_cone_basis',z))
    for label, broken in controls:
        try:
            check(broken,verbose=False)
        except (AssertionError,IndexError,KeyError,ZeroDivisionError) as e:
            print('CONTROL REJECTED',label,str(e)[:160])
        else:
            raise RuntimeError('Accepted broken control: '+label)
