"""Exact low-dimensional elimination and bounds, using SymPy."""
from sympy import symbols, Rational as Q, Poly, expand, cancel, eye, diag, Matrix

x, t, r, u, h, s, b = symbols("x t r u h s b")


def reduced(n, G, W, L, square):
    d = Q(6-n, n)
    F = x*eye(2) + G + (1+t)*(d*(G-W-L)/(x-d) - W/(x+1) - d*L/(x+d))
    value = cancel((x+1)*(x-d)**2*(x+d)**(n-4)*F.det())
    return Poly(expand(value).subs(b**2, square), x)


def five():
    a = (3+2*r-2*u)/10
    return reduced(5, Matrix([[a,b],[b,1-a]]), diag(r/6,0),
                   diag(0,(4-r)/10), (r-u**2)/25)


def check(five_poly):
    G = Matrix([[(1+h)/2,b],[b,(1-h)/2]])
    four = reduced(4, G, diag(Q(1,3),0), diag(0,0), h*(1-h)/4)
    assert four.nth(3) == -(2+h)/4
    print("N=4 cubic coefficient:", four.nth(3))
    c = [five_poly.nth(i) for i in range(7)]
    assert c[6] == 1 and c[5] == Q(9,5)
    A = 8*r**2 + 4*r*u - 48*r + 16*u + 3
    B = 4*r*u - 8*r - 1
    assert expand(6250*c[1]-t*(A*t+5*B)) == 0
    assert expand(100*c[4]-(81-4*r**2-12*r+8*(r-1)*u-4*(4*r-1)*t)) == 0
    assert expand(500*c[2].subs(t,0)-(8*u-4*r-3)) == 0
    assert expand(250*c[3].subs(t,0)-(1-20*r+(12*r-16)*u)) == 0
    H2 = expand(c[5]*c[4]-c[3])
    H3 = expand(c[3]*H2-c[5]**2*c[2]+c[5]*c[1])
    assert expand(500*H2-(727-36*r**2+48*r*u-68*r-40*u
                          -2*(8*r**2-4*r*u+44*r+9)*t)) == 0
    print("N=5 coefficients, ascending:", c)
    P = Poly(125000*H3,t)
    assert P.degree() == 2
    # Bound each monomial containing r by a multiple of r using
    # r <= 1/4, |u| <= 1/2. Replace a pure u^2 by r.
    for i in range(3):
        poly = P.nth(i)
        if i == 0:
            poly = expand(poly + 18152*(u-(44*r-3)/16))
        bound = 0
        for (j,k),a in Poly(poly,r,u).terms():
            if j:
                if a > 0 or k%2:
                    bound += abs(a)*r*Q(1,4)**(j-1)*Q(1,2)**k
                elif (j,k) == (1,0):
                    bound += a*r
            elif k == 2:
                bound += max(0,a)*r
            else:
                assert k <= 1
                bound += abs(a)*s if k else a
        print("Upper bound for coefficient",i,":",bound)
        if i == 0:
            assert bound.subs(r,0) < 6561 and bound.coeff(r) < 0
        else:
            a,b1,c1 = Poly(bound.subs(r,s**2),s).all_coeffs()
            assert a < 0 and c1-b1**2/(4*a) < {1:-7776,2:168}[i]
    for v in [Q(15,16),Q(42)]:
        value = 168*v**2-7776*v+6561
        assert value < 0
        print("Quadratic at",v,"=",value)
    # Check both substitutions against the determinant of the Hurwitz matrix.
    det3 = Matrix([[c[5],c[3],c[1]], [1,c[4],c[2]], [0,c[5],c[3]]]).det()
    assert expand(H3-det3) == 0
    assert expand(det3-(c[3]*H2-c[5]**2*c[2]-c[5]*c[1])) != 0
    print("Wrong Hurwitz sign detected.")


if __name__ == "__main__":
    check(five())
