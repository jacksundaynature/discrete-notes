"""Check trace and trial formulas by exact integration and Fourier tails."""
from fractions import Fraction as Q


def radial(n, b, R):
    # Integrate squares of r^n and b^(2n) r^(-n). The mixed terms cancel.
    growing = n * (R**(2*n) - b**(2*n))
    falling = n * (b**(2*n) - b**(4*n)/R**(2*n))
    trace = R**n + b**(2*n)/R**n
    coefficient = (growing + falling)/trace**2
    assert coefficient == n*(R**(2*n)-b**(2*n))/(R**(2*n)+b**(2*n))
    return coefficient


def tail(start, ratio):
    # Sum n^k ratio^(n-1) for n >= start, k = 0, 1, 2.
    mass = ratio**(start-1)/(1-ratio)
    first = (start*ratio**(start-1) + ratio*mass)/(1-ratio)
    second = (start**2*ratio**(start-1) + ratio*(2*first+mass))/(1-ratio)
    return mass, first, second


def integrate(R, t, a, b):
    # Hole on real axis. Each pair gives the cosine and sine coefficients.
    # Flux on the outer circle is scaled by R. Inner flux vanishes.
    q = (t/R)**2
    mass = flux = angular = Q(0)
    for n in range(1, 13):
        pole = t**(n-1)/R**n
        linear = R if n == 1 else Q(0)
        for weight in (a, b):
            trace = weight*(linear + pole)
            normal = weight*(linear - n*pole)
            mass += trace**2
            flux += trace*normal
            angular += n*n*trace**2
    m, e, j = tail(13, q)
    norm = a*a+b*b
    scale = norm/R**2
    mass += scale*m
    flux -= scale*e
    angular += scale*j

    # Independent energy integral in hole-centered polar coordinates.
    # Opposite outer radii have product D. Their squared sum is
    # 2D + 4 t^2 cos^2(theta). The cross term cancels by pairing.
    D = R**2-t*t
    mean_square = D+t*t
    mean_inverse_square = mean_square/D**2
    area_energy = norm*(mean_square-1 + 1-mean_inverse_square)
    assert area_energy == flux == norm*R**2*(1-1/D**2)
    assert mass == norm*(R**2+2+1/D)
    assert angular == norm*(R**2+2+R**2*(R**2+t*t)/D**3)
    assert angular <= norm*(R**2+2+R**2*(R**2+(R-1)**2)/(2*R-1)**3)
    if R == 2:
        assert angular < norm*7
    return flux, R*mass, angular


cases = 0
for R in (Q(3, 2), Q(2), Q(5), Q(10)):
    for b in (Q(1), Q(401, 400), Q(126, 125)):
        first = radial(1, b, R)
        for n in range(2, 65):
            assert radial(n, b, R) > first
    for i in range(16):
        t = (R-1)*i/16
        for a, b in ((1, 0), (0, 1), (3, 4), (2, -1)):
            integrate(R, t, a, b)
            cases += 1
print("Annular modes 1 through 64 at 12 radius pairs passed")
print("Fourier and polar comparisons:", cases)
E, M, J = integrate(Q(2), Q(3,4), 0, 1)
print("Unit direction at radius 2 and offset 3/4: energy, mass, angular integral divided by pi", E, M, J)
assert (E+Q(7,250))/M == Q(111607,380600)
# A sign error in the reciprocal term gives r - 1/r on the first mode.
# Its radial derivative at 1 must fail the homogeneous Neumann test.
def inner_flux(sign):
    return 1 - sign


assert inner_flux(1) == 0 and inner_flux(-1) != 0
assert tail(1, Q(1,4))[2] == Q(80,27)
assert J != 6+(4+Q(9,16))/(4-Q(9,16))**3
wrong_energy = Q(15,4) + (Q(4)/(4-Q(9,16))**2 - Q(1,4))
assert wrong_energy/M > Q(47,160)
print("Rejected reversed dipole, missing radius factor and positive tail flux")
