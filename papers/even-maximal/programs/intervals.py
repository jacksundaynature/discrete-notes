"""Exhaust all intervals with grid endpoints, using exact cell integrals."""
from fractions import Fraction as Q


def primitive(t):
    """Integral from zero of the even spline, extended by oddness."""
    if t < 0:
        return -primitive(-t)
    # Integrate (1-s)^3 (1+3s+6s^2) in expanded form.
    def ramp(s):
        return s - Q(5, 2)*s**4 + 3*s**5 - s**6
    if t <= 1:
        return t + ramp(t)
    if t <= 2:
        return t + Q(1, 2)
    if t <= 3:
        return Q(5, 2) + ramp(t-2)
    return Q(3)


def test(n):
    # Scaling makes every grid primitive an integer after multiplication.
    scale = 2*n**6
    values = [scale*primitive(Q(j,n)) for j in range(-5*n,5*n+1)]
    assert all(v.denominator == 1 for v in values)
    masses = [int(v) for v in values]
    x = 7*n//2
    left = range(-5*n,x)
    best_num, best_len = 0, 1
    winners = []
    for b in range(x,5*n+1):
        for a in left:
            num = masses[b+5*n] - masses[a+5*n]
            length = b-a
            cross = num*best_len - best_num*length
            if cross > 0:
                best_num, best_len = num, length
                winners.clear()
            if cross >= 0:
                winners.append((a,b))
    assert Q(n*best_num,scale*best_len) == 1
    assert winners == [(a,x) for a in range(-2*n,-n+1)]
    # Wrong controls: a unique optimizer, or a centered interval attaining 1.
    assert len(winners) > 1
    assert all(a+b != 0 for a,b in winners)
    print("grid 1/%d: %d intervals, %d ties, mean 1" %
          (n,len(left)*(5*n-x+1),len(winners)))


def grid_max(x,n):
    return max((primitive(x)-primitive(Q(j,n)))/(x-Q(j,n))
               for j in range(-int(x*n),1))


for n in (8,32,128,256):
    test(n)
x = Q(7,2)
assert primitive(x)-primitive(-1) == Q(9,2)
assert primitive(x)-primitive(-2) == Q(11,2)
jump = 1/(x+1)-1/(x+2)
assert jump == Q(4,99)
print("jump",jump)
for n in (16,64,256,1024):
    h = Q(1,n)
    for center in [x, Q(4)]:
        d = (grid_max(center-h,n)+grid_max(center+h,n)-2*grid_max(center,n))/h
        if center == x:
            assert d >= 2/(9-2*h)-2/(11+2*h) > jump
            print("n=%d, normalized second difference %.8f" % (n,float(d)))
        elif n >= 64:
            assert d < jump
print("Rejected unique maximizer, centered tie and same jump at 4.")
