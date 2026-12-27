"""Finite cross-checks. Labels 0 and 1 have literal values, signs encode the two colors."""
from math import comb
from itertools import combinations, permutations, product
from fractions import Fraction as F


def color(x):
    return abs(x) if abs(x) > 1 else 0


def twins(m, block):
    return all(len({m[i][j] for j in block}) == 1 for i in range(4) if i not in block)


def compatible(m):
    for i, j, k in combinations(range(4), 3):
        edges = [m[i][j], m[j][k], m[k][i]]
        colors = list(map(color, edges))
        if 2 in colors and 3 in colors:
            if 0 in colors:
                return False
            majority = 2 if colors.count(2) == 2 else 3
            a, b = [e for e in edges if color(e) == majority]
            if a != -b:
                return False
    return True


def det(m, t):
    return sum((-1)**sum(p[i] > p[j] for i in range(4) for j in range(i+1, 4))
               * prod4([m[i][p[i]] + t for i in range(4)]) for p in permutations(range(4)))


def prod4(x):
    return x[0]*x[1]*x[2]*x[3]


def delta(m, t):
    def val(e):
        return {0:0, 1:1, 2:2, -2:F(2,3), 3:3, -3:F(3,5)}[e]
    return (det([[val(x) for x in row] for row in m], t)
            - det([[val(-x if abs(x)==2 else x) for x in row] for row in m], t))


tally = dict(one=0, twins=0, matching=0, split=0, path=0)
for labels in product([0, 1, 2, -2, 3, -3], repeat=6):
    m = [[1]*4 for _ in range(4)]
    for (i, j), x in zip(combinations(range(4), 2), labels):
        m[i][j], m[j][i] = x, (-x if color(x) else x)
    if not compatible(m):
        continue
    if len({color(x) for x in labels} - {0}) < 2:
        tally['one'] += 1
    elif any(twins(m, s) for k in (2, 3) for s in combinations(range(4), k)):
        tally['twins'] += 1
    elif labels.count(0) + labels.count(1) == 4:
        assert sorted(sum(bool(color(x)) for x in row) for row in m) == [1,1,1,1]
        tally['matching'] += 1
        constant, slope = delta(m, 0), delta(m, 1)-delta(m, 0)
        assert constant == 0 or slope*constant > 0
    elif 0 in labels or 1 in labels:
        assert any(color(m[i][j]) and color(m[i][k]) == color(m[j][k]) != 0
                   and color(m[i][j]) != color(m[i][k]) and {m[i][l],m[j][l]} == {0,1}
                   for i,j,k,l in permutations(range(4)))
        assert delta(m, 0)*(delta(m, 1)-delta(m, 0)) >= 0
        tally['split'] += 1
    else:
        assert sorted(sum(color(x) == 2 for x in row) for row in m) == [1,1,2,2]
        assert all(color(x) for x in labels)
        assert delta(m, 1) == 3*delta(m, 0) and delta(m, 0)
        tally['path'] += 1
print('four-vertex compatible patterns:', tally)
assert all(tally.values())

# Expand the mixed test using D^(-2) = sum (j+1)(x+cxz)^j.


def test_coefficient(m, zeros, total, opposite):
    degree = m - zeros
    if degree < 0:
        return 0
    power = zeros - 1
    return opposite**power * ((degree+1)*comb(degree, power)
                              + (total-1-2*opposite)*degree*comb(max(0, degree-1), power))


for m in range(2, 21):
    for opposite in range(6):
        total = 2*opposite - F(1, m-1)
        assert test_coefficient(m, 1, total, opposite) == 0
        assert test_coefficient(m, 2, total, opposite) == F(opposite*(m-2)*(m+1), m-1)
assert test_coefficient(2, 1, 3, 2) == 0
assert test_coefficient(3, 1, F(1, 2), 0) == 2
print('mixed coefficient tests: m = 2..20, products 0..5')


# Exact determinant differences for a red pair followed by unequal blank
# contacts. The last vertex has a zero diagonal and two blue contact types.
def shifted_minor(matrix, vertices, shift):
    rows = [[value + shift for value in (matrix[i][j] for j in vertices)]
            for i in vertices]
    result = 1
    for k in range(len(rows)):
        pivot = next((i for i in range(k, len(rows)) if rows[i][k]), None)
        if pivot is None:
            return 0
        if pivot != k:
            rows[k], rows[pivot] = rows[pivot], rows[k]
            result *= -1
        result *= rows[k][k]
        for i in range(k+1, len(rows)):
            scale = F(rows[i][k], rows[k][k])
            for j in range(k+1, len(rows)):
                rows[i][j] -= scale*rows[k][j]
    return result


for size in range(4, 9):
    x = size-1
    a = [[int(abs(i-j) <= 1) for j in range(size)] for i in range(size)]
    a[0][1], a[1][0] = 2, F(2, 3)
    a[x][x] = 0
    for i in range(x-1):
        a[x][i], a[i][x] = 1, 2
    a[x][x-1], a[x-1][x] = 3, F(4, 5)
    b = [row[:] for row in a]
    b[0][1], b[1][0] = a[1][0], a[0][1]
    for order in range(1, size+1):
        for vertices in combinations(range(size), order):
            delta0, delta1 = [shifted_minor(a, vertices, t) - shifted_minor(b, vertices, t)
                              for t in (0, 1)]
            if order < size:
                assert delta0 == delta1 == 0
            else:
                assert delta0*(delta1-delta0) > 0
print('mixed determinant splits: all subsets at shifts 0 and 1, sizes 4..8')


# Two distinct mixed pairs agree through r=3 at six visits.
x, y = F(35), F(25)
b, bp = 3*y-x-F(1,3), 3*x-y-F(1,3)
assert b > 0 and bp > 0 and b*b >= 4*x and bp*bp >= 4*y
assert b+4*x == bp+4*y
assert x*(b+x+F(1,3)) == y*(bp+y+F(1,3))
assert x*x*(b+2) == y*y*(bp+2)
assert b+F(1,3) != 2*y-x
print('six-visit mixed pair uniqueness rejected at products', x, y)

cases = 0
for n in range(8, 21):
    u = F(1, n-3)
    v = F(2, n-5)
    w = F(3, n-7)
    for x, y in combinations(range(4, 13), 2):
        b = 2*y + F(n-4, 2)*(y-x) - u
        bp = 2*x + F(n-4, 2)*(x-y) - u
        assert b+(n-2)*x == bp+(n-2)*y
        assert x*(b+F(n-4,2)*x+u) == y*(bp+F(n-4,2)*y+u)
        diff = x*x*(b+F(n-6,3)*x+v)-y*y*(bp+F(n-6,3)*y+v)
        assert diff == -(x-y)*(F(n,6)*(x-y)**2-(v-u)*(x+y))
        last = x**3*(b+F(n-8,4)*x+w)-y**3*(bp+F(n-8,4)*y+w)
        assert last == -(x-y)*(F(n,4)*(x-y)**2*(x+y)-(w-u)*(x*x+x*y+y*y))
        assert diff or last
        cases += 1
print('mixed-pair elimination tests:', cases)
