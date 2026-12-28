"""Exact sign tests. Backward radial recurrence and rational intervals."""
from fractions import Fraction as Q
from math import factorial as fac


def bracket(x):
    sine, cosine = [sum((-1)**i*x**(2*i+p)/fac(2*i+p) for i in range(13))
                    for p in (1, 0)]
    mid = (x*x-1)*sine+x*cosine
    err = (x*x-1)*x**27/fac(27)+x**27/fac(26)
    return mid-err, mid+err


a, b = Q(2743707, 10**6), Q(2743708, 10**6)
assert bracket(a)[0] > 0 > bracket(b)[1]
assert not bracket(b)[0] > 0
print("k bracket 2.743707 2.743708, reversed sign rejected")


class I:
    def __init__(self, lo, hi=None):
        self.lo = Q(lo)
        self.hi = self.lo if hi is None else Q(hi)
        assert self.lo <= self.hi

    def __add__(self, v):
        v = interval(v)
        return I(self.lo+v.lo, self.hi+v.hi)

    __radd__ = __add__

    def __neg__(self):
        return I(-self.hi, -self.lo)

    def __sub__(self, v):
        return self + (-v)

    def __rsub__(self, v):
        return -self + v

    def __mul__(self, v):
        v = interval(v)
        ends = [x*y for x in (self.lo, self.hi) for y in (v.lo, v.hi)]
        return I(min(ends), max(ends))

    __rmul__ = __mul__

    def __truediv__(self, v):
        v = interval(v)
        assert v.lo > 0
        return self * I(1/v.hi, 1/v.lo)


def interval(v):
    return v if isinstance(v, I) else I(v)


def check(name, z, lo, hi):
    assert Q(lo) < z.lo <= z.hi < Q(hi), name
    print(name, "in", lo, hi)


c = I(a*a/2, b*b/2)
check("c", c, "3.7639", "3.764")
d = c-1
r = {16: I(16, 17)}
for l in range(15, 0, -1):
    r[l] = l+1-2*c/(l+1+r[l+1])
assert r[1].lo < 0 < r[1].hi
check("r2", r[2], "1.7639", "1.764")
check("r3", r[3], "3.089", "3.091")
check("r4", r[4], "4.27", "4.28")
u = (1+c/2)/d
A = 2*u*u/5
check("A", A, "0.434", "0.436")


def coefficient(n, j, drop_rotation=False, drop_split=False):
    total = 2*c-4
    if not drop_rotation:
        total += c*r[n]
    for l in (n-1, n+1):
        if l == 1:
            continue
        L = l*(l+1)
        h = 1-c*((L+2-n*(n+1))//2)/L
        w = Q(n if l < n else n+1, 2*n+1)
        total -= 2*w*L*h*h/r[l]
    if n == 2:
        total += 2*(d-1)*A-8*u/5
    result = total/d
    if n == 2 and not drop_split:
        result += (2-j)*A
    return result


for j, (lo, hi) in enumerate([("3.954", "3.957"), ("3.519", "3.522"),
                              ("3.084", "3.087")], 1):
    check("C%d,2" % j, coefficient(2, j), lo, hi)
check("Cj,3", coefficient(3, 1), "0.112", "0.120")
assert coefficient(3, 1, drop_rotation=True).hi < 0
assert coefficient(2, 3, drop_split=True).lo > Q("3.087")
assert Q(31,20)-Q(104,80) == Q(1,4)
print("Tail inequality verified at n=4. Rotation and splitting controls rejected.")
