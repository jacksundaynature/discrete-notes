"""Independent integer and rational checks. Run without -O."""
from fractions import Fraction as F
from itertools import permutations
from math import factorial

if not __debug__:
    raise RuntimeError("assertions required")


def sigma(k):
    return sum(d for d in range(1, k + 1) if k % d == 0)


sig = [0] + [sigma(k) for k in range(1, 261)]
c = [1]
for j in range(1, 121):
    c.append(sum((-1)**(r+1) * sig[r+1] * c[j-r] for r in range(1, j+1)))
assert min(c) > 0
for k in range(1, 121):
    q = sum((-1)**r * sig[r] * (1 if r == k+1 else 2)
            for r in range(1, k+2))
    assert q >= 0
print("c[0..120] positive, Q[1..120] nonnegative, c[0..5] =", c[:6])


def principal_det(h, z, shift=1):
    m = len(h) - 2
    total = 0
    for perm in permutations(range(m)):
        inversions = sum(perm[j] > perm[k] for k in range(m) for j in range(k))
        term = (-1)**inversions
        for i, j in enumerate(perm):
            r = i-j+shift
            term *= (z if i == j else 0) - (c[r] if r >= 0 else 0)*h[j+1]
        total += term
    return total


def evaluate(h, z):
    p = [F(1)]
    for j in range(1, len(h)):
        p.append(-F(z, h[j])*sum(sig[k]*p[j-k] for k in range(1, j+1)))
    return (-1)**(len(h)-1)*p[-1]*product(h[1:])


def product(values):
    value = 1
    for v in values:
        value *= v
    return value


for n in range(2, 9):
    for h in [[0]+[1]*n, [0]+list(range(1, n+1)), [0, 1, 7, 2, 9, 3, 5, 8, 4][:n+1]]:
        for z in range(1, n+2):
            assert evaluate(h, z) == z*principal_det(h, z)
assert evaluate([0, 1, 2, 3], 7) != 7*principal_det([0, 1, 2, 3], 7, 0)
print("polynomial / determinant: n=2..8, three weights, n+1 points each")
print("rejected control: coefficient index i-j")


# F(t)=t S(t). Enclose derivatives of order d <= 2 on [l,u].
def bound(l, u, d, terms=48):
    assert 0 < l <= u <= F(1, 4) and 0 <= d <= 2
    lo = hi = F(0)
    for k in range(1, terms+1):
        if k < d:
            continue
        a = (-1)**(k-1)*sig[k]*factorial(k)//factorial(k-d)
        x, y = a*l**(k-d), a*u**(k-d)
        lo += min(x, y)
        hi += max(x, y)
    k = terms+1
    tail = 2*k**(2+d)*u**(k-d)
    return lo-tail, hi+tail


l, u = F(21991178553, 10**11), F(21991178554, 10**11)
assert bound(l, l, 1)[0] > 0 > bound(u, u, 1)[1]
assert bound(F(1, 5), F(1, 5), 1)[0] > 0
a, b = bound(l, u, 0)
v, w = bound(l, u, 2)
assert 0 < a < b and v < w < 0
assert F(9722497, 10**6) < 1/b < 1/a < F(9722498, 10**6)
assert F(1000870, 10**6) < -l*l*w/(2*b) < -u*u*v/(2*a) < F(1000871, 10**6)
print("0.21991178553 < tau < 0.21991178554")
print("9.722497 < L < 9.722498, 1.000870 < D < 1.000871")
print("rejected control: F'(1/5) = 0")


def sign_at(n, s, num, den):
    # B_j = (-den)^j (j!)^s P_j(-num/den).
    B = [1]
    for j in range(1, n+1):
        factor = 1
        total = 0
        for k in range(1, j+1):
            total += sig[k]*factor*B[j-k]
            factor *= -den*(j-k if s else 1)
        B.append(num*total)
    return (B[n] > 0) - (B[n] < 0)


for n in (64, 216):
    for s in (0, 1):
        scale = n*n if s == 0 else {64: 16, 216: 36}[n]
        # Probe z = 9.722497 (n-1)^s (1-b/scale).
        def sign(b):
            return sign_at(n, s, 9722497*(n-1)**s*(100*scale-b), 10**8*scale)

        intervals = [(870, 1020), (3600, 4050)] if s == 0 else [(190, 255), (350, 425)]
        for left, right in intervals:
            sl, sr = sign(left), sign(right)
            assert sl*sr == -1, (n, s, left, right, sl, sr)
            while right-left > 1:
                mid = (left+right)//2
                sm = sign(mid)
                assert sm
                if sm == sl:
                    left = mid
                else:
                    right = mid
            print(f"n={n} s={s} 100 times scaled deficit in ({left},{right}), signs {sl},{sr}")
        assert sign(0) == sign(50) != 0
print("rejected control: sign reversal between scaled deficits 0 and 1/2")


# A centered asymmetric law. The omitted continuation of i(n-i) one
# step past a Dirichlet zero has the opposite sign to its interior.
for n in range(4, 65):
    for direction in (1, -1):
        law = [(-direction, 4), (0, 2), (direction, 2), (2*direction, 1)]
        def f(i):
            return i*(n-i) if 0 < i < n else 0

        residual = [9*f(i)-sum(a*f(i+r) for r, a in law)-10 for i in range(1, n)]
        edge = n-2 if direction == 1 else 0
        assert residual[edge] == -(n+1)
        assert sum(v*v for v in residual) == (n+1)**2
        assert any(residual)
print("n=4..64, both directions: rejected zero boundary defect")
