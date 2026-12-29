"""Exact local and finite-dimensional tests, with deliberately false variants."""
from fractions import Fraction as R
from itertools import product


def dot(a,b):
    return sum(x*y for x,y in zip(a,b))


def cross(a,b):
    return tuple(a[i-2]*b[i-1]-a[i-1]*b[i-2] for i in range(3))


def combine(*terms):
    return tuple(sum(w*v[i] for w,v in terms) for i in range(3))


def reject(condition):
    if condition:
        raise ArithmeticError("control accepted")


T,N,B = (1,0,0),(0,1,0),(0,0,1)
count = wrong = 0
for p in map(R, ('5/4','3/2','2','5/2','3','4')):
    for base in (R(1,2),R(2)):
        k = base**p.denominator
        U = base**(p.numerator-p.denominator)
        for h,g,j in product((-2,0,3),(-1,0,1),(1,2)):
            F = (h,g,j)
            W = (0,U,0)
            W1 = (-k*U,-g,-j)
            k1 = -k*g/(U*(p-1))
            T1 = (0,k,0)
            T2 = (-k*k,k1,-k*j/U)
            W2 = (g*k-p*U*k1,(h-k*U)*k,0)
            # Two fixed-force variations, expressed in Cartesian coordinates.
            for x,dx,flux,dflux in [(T1,T2,W1,W2),
                                    (cross(F,T),cross(F,T1),cross(F,W),cross(F,W1))]:
                assert flux == combine((U/k,dx),((p-2)*U/k*dx[1],N))
                assert cross(T,combine((1,dflux),(k*U-h,x))) == (0,0,0)
                if g == 0:
                    assert combine((1,cross(F,W)),(-j/k,W1)) == (0,0,h*U+j*j/k)
            for y,z,b,f in product((-1,0,1),repeat=4):
                # d/ds of the unnormalized variation has T component -ky.
                X = (0,y,z)
                V = (-k*y,b,f)
                # Squared derivative of normalized T+tX is
                # (|T'+tV|^2*(1+t^2|X|^2)-((T+tX).(T'+tV))^2)/(1+t^2|X|^2)^2.
                linear = 2*dot(T1,V)
                quad = dot(V,V)-k*k*dot(X,X)-(dot(T,V)+dot(T1,X))**2
                actual = (U/k)*(quad+(p-2)*linear**2/(4*k*k))+dot(F,T)*dot(X,X)
                claimed = (U/k)*(k*k*y*y+(p-1)*b*b+f*f)+(h-k*U)*(y*y+z*z)
                assert actual == claimed
                wrong += actual != claimed-2*h*(y*y+z*z)
                count += 1
reject(wrong == 0)
print('Hessian cases:',count,'reversed sign mismatches:',wrong)


def rank(matrix):
    rows = [list(map(R,row)) for row in matrix]
    r = 0
    for j in range(len(rows[0])):
        for i in range(r,len(rows)):
            if rows[i][j]:
                rows[r],rows[i] = rows[i],rows[r]
                for l in range(r+1,len(rows)):
                    w = rows[l][j]/rows[r][j]
                    rows[l] = [a-w*b for a,b in zip(rows[l],rows[r])]
                r += 1
                break
    return r


for m in range(3,13):
    # Synthetic horizontal means with full rank and separate zero sums.
    v = [1,-1]+[0]*(m-2)
    w = [1,1,-2]+[0]*(m-3)
    means = [v+w,w+v]
    jumps = []
    for start in (0,m):
        for i in range(m):
            row = [0]*(2*m)
            row[start+i] = 1
            row[start+(i-1)%m] = -1
            jumps.append(row)
    assert rank(means+jumps)-rank(means) == 2*m-4
    if m == 3:
        single = [row[:m] for row in means]
        reject(rank(single+[row[:m] for row in jumps])>rank(single))
print('Two families: ranks verified for m=3..12. One family fails at m=3.')

# Compare the angular form before integrating by parts to the derivative
# of the boundary term plus the claimed negative density.
for t in [R(i,10) for i in range(1,11)]:
    s, x = 2*t/(1+t*t),(1-t*t)/(1+t*t)
    for U,k,d in product((R(1),R(2)),(R(1,3),R(2)),(R(1),R(5))):
        du = -d*s/k
        integrand = U*s*s-(U+d*x/k)*x*x
        boundary_derivative = -du*s*x-U*(x*x-s*s)
        assert integrand == boundary_derivative-d*x/k
        if x:
            reject(U*s*s-(U-d*x/k)*x*x == boundary_derivative-d*x/k)
print('Planar cosine: 80 identities passed. Reversed axial term rejected for nonzero cosine.')
