"""Exact arithmetic for the three singularities in Figure 3."""
from sympy import I, Rational, expand, prod, sqrt, symbols

z = symbols('z')
a = (1+I*sqrt(3))/2
nodes = (a, a**2, 1/a)
centers = [
    ((2036,-1254),(-36,1254)),
    ((156,1503),(-156,-349)),
    ((-1725,1573),(725,159)),
    ((-316,289),(1316,289)),
    ((68,658),(-1068,-2390)),
    ((356,-219),(-23,797)),
]
expected = [(3,2*a-2,1-a), (a,2,2*a-1), (-1-a,2,a),
            (-1,-2*a,1+a), (a-2,-2*a,-1), (1-a,2*a-2,-3*a)]
discriminants = [8*a-12,12-4*a,8*a,8*a,8*a-12,12-4*a]
lo = Rational(1732050807568,10**12)
hi = lo+Rational(1,10**12)
assert lo**2 < 3 < hi**2


def bounds(x):
    norm = expand(x*x.conjugate(), complex=True)
    assert norm.is_real
    affine = [norm.subs(sqrt(3), t) for t in (lo, hi)]
    assert all(t.is_Rational for t in affine)
    return min(affine), max(affine)


def certify(poly, pair):
    A = poly.coeff(z,2)
    assert bounds(A)[1] <= 9
    count = 0
    for x,y in pair:
        c = (x+I*y)/1000
        assert bounds(poly.subs(z,c))[1] < Rational(1,200)**2
        assert bounds(poly.diff(z).subs(z,c))[0] > 4
        if x*x+y*y < 990**2:
            count += 1
        else:
            assert x*x+y*y > 1010**2
    (x,y),(u,v) = pair
    assert (x-u)**2+(y-v)**2 > 20**2
    return count


for j,pair in enumerate(centers):
    poly = expand(sum(x**j*prod(1-z/y for y in nodes if x != y)
                      for x in nodes), complex=False).simplify().expand()
    coeffs = [poly.coeff(z,k).simplify() for k in range(3)]
    assert all((x-y).simplify()==0 for x,y in zip(coeffs,expected[j]))
    C,B,A = coeffs
    assert (B**2-4*A*C-discriminants[j]).simplify()==0
    inside = certify(poly,pair)
    assert inside == [0,1,1,1,1,2][j]
    print('N mod 6',j,'n mod 6',(j-3)%6,'interior',inside)
    if j == 5:
        try:
            certify(poly, (pair[0],(-23,-797)))
        except AssertionError:
            print('rejected conjugated center')
        else:
            raise AssertionError('bad center accepted')
