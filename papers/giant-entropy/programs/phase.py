"""Finite-generation and finite-window diagnostics, standard library only."""
from cmath import rect
from math import exp, expm1, sin, pi, sqrt, fsum

def laplace_minus_one(x, c, depth):
    # Iterate in coordinates relative to 1 to keep tiny perturbations.
    z = -x / c**depth
    for i in range(depth + 1):
        a, b = z.real, z.imag
        z = complex(expm1(a) - 2 * exp(a) * sin(b/2)**2, exp(a) * sin(b))
        if i < depth:
            z *= c
    return z

def phase(c, a, depth, grid):
    energy, split, wrong = [], [], []
    for j in range(-6, 6):
        t = a * c**j
        x = t*c/(c-1)
        u0 = laplace_minus_one(x, c, depth).real
        # Conjugate pairs have the same square. Sample midpoints.
        squares = []
        for i in range(grid//2):
            angle = 2*pi*(i+.5)/grid
            g = laplace_minus_one(x-rect(t, angle), c, depth)
            squares.append(abs(g-u0)**2)
        collision = fsum(squares)*2/grid
        prefactor = c*c/2 * exp(c*u0)
        energy.append(collision)
        split.append(prefactor*collision)
        wrong.append(prefactor*(laplace_minus_one(t/(c-1), c, depth).real-u0)**2)
    return fsum(energy), fsum(split), fsum(wrong)

for c in (10, 100):
    for a in (1, 1/sqrt(c)):
        coarse = phase(c, a, 12, 512)
        fine = phase(c, a, 20, 1024)
        assert max(abs(x-y) for x, y in zip(coarse, fine)) < 1e-10
        assert abs(fine[1]-fine[2]) > 1e-5
        print(f"c={c} phase={a:.8f} sumsq={fine[0]:.10f} split={fine[1]:.10f} wrong={fine[2]:.10f}")
        if c == 100:
            assert fine[0] > .129 if a == 1 else fine[0] < .125
print("grid/depth comparison passed, unequal pairs control rejected in all four cases")
