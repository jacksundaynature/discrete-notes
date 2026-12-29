"""Differentiate the original x,theta equations by pair weights."""
from sympy import Matrix, Rational as Q, zeros, Poly, expand, sqrt, I, re
from algebra import five, x, t, r, u


def jac(sign, points, jp, kp):
    n = len(sign)
    assert sum(points, zeros(2,1)) == zeros(2,1)
    assert all(z.dot(z) == 1 for z in points)
    M = zeros(2*n)
    for i in range(n):
        for j in range(n):
            if i == j:
                continue
            # cos(dx) cos(dtheta) and -sin(dx) sin(dtheta)
            a = sign[i]*sign[j]
            b = points[i].dot(points[j])
            same, cross = Q(1,2*n)*(a+b), Q(1,2*n)*(a-b)
            for row, k in [(0,jp),(n,kp)]:
                for col, weight in [(row,same),(n-row,cross)]:
                    M[row+i,col+j] += k*weight
                    M[row+i,col+i] -= k*weight
    return M


def rejected(poly):
    # Necessary closed-left-half-plane tests, after stripping zero roots.
    cs = poly.all_coeffs()
    while cs[-1] == 0:
        cs.pop()
    if any(v < 0 for v in cs):
        return True
    a,b,c,d,e = (cs+[0]*5)[1:6]
    return a*b-c < 0 or c*(a*b-c)-a*a*d+a*e < 0


a = Matrix([1,0])
b = Matrix([Q(3,5),Q(4,5)])
z = Matrix([-Q(1,4),sqrt(15)/4])
w = Matrix([z[0],-z[1]])
tri = [a, Matrix([-Q(1,2),sqrt(3)/2]), Matrix([-Q(1,2),-sqrt(3)/2])]
pent = [a,z,w,z,w]
test = five()
cases = 0
for n in range(3,10):
    if n == 3:
        base = tri
    elif n%2:
        base = pent + [a,-a]*((n-5)//2)
    else:
        base = [a,-a,b,-b]+[a,-a]*((n-4)//2)
    for p in range(n//2+1,n):
        signs = [1]*p+[-1]*(n-p)
        for i in range(n):
            pts = base[i:]+base[:i]
            for jp,kp in [(1,3),(-3,-1),(1,-3),(-3,1),(0,-2),(-2,0),
                          (0,2),(2,0),(-1,-1),(1,1),(-1,3),(3,-1)]:
                M = jac(signs,pts,jp,kp)
                poly = M.charpoly(x).as_poly()
                K,J = Q(jp+kp,2), Q(jp-kp,2)
                if n == 3:
                    target = x**2*(x**2-3*K*x/2+(K*K-J*J)/2)*(x**2-K*x/6+(J*J-K*K)/6)
                    assert expand(poly.as_expr()-target) == 0
                if (n,p,K) == (5,3,-1):
                    v = sum(pts[:3],zeros(2,1))
                    # Rotating the sum to the positive axis rotates
                    # the product by three times that angle.
                    product = 1
                    for point in pts[:3]:
                        product *= point[0]+I*point[1]
                    U = re(expand(product*(v[0]-I*v[1])**3))/v.dot(v) if v.dot(v) else 0
                    target = x**4*test.as_expr().subs({t:J**2-1,r:v.dot(v),u:U})
                    assert expand(poly.as_expr()-target) == 0
                stable = n == 3 and K == -1 and abs(J) == 1
                assert rejected(poly) == (not stable)
                if stable:
                    assert M.rank() == 2
                    assert poly == Poly(x**4*(x+Q(1,6))*(x+Q(3,2)),x)
                cases += 1
    print("N =",n,"cumulative exact spectra tested:",cases)

# Wrong prediction of instability must fail at both stable controls.
for jp,kp in [(0,-2),(-2,0)]:
    M = jac([1,1,-1],tri,jp,kp)
    assert not rejected(M.charpoly(x).as_poly())
    assert rejected(jac([1,1,-1],tri,jp+Q(1,1000),kp-Q(1,1000)).charpoly(x).as_poly())
    assert rejected(jac([1,1,-1],tri,jp-Q(1,1000),kp+Q(1,1000)).charpoly(x).as_poly())
print("Stable controls and both transverse perturbations passed.")
M = jac([1,1,1,-1,-1],pent,1,-1)
ranks = [(M**i).rank() for i in range(5)]
assert ranks == [10,6,4,2,0]
assert ranks[1]-2*ranks[2]+ranks[3] == 0
print("Ranks at the nilpotent control:",ranks,"(no size-two blocks)")
assert jac([1,1,-1],tri,0,0) == zeros(6)
print("Zero coupling control passed.")
