"""Rational checks for the explicit phase comparison."""
from fractions import Fraction as F
from math import factorial

def poly(x, degree):
    return sum((-x)**i/factorial(i) for i in range(degree+1))

def upper(x):
    return poly(x, 80)

B = F(100, 99)
x = F(1000, 99)
s = F(3, 10)
early = F(1, 100)/(1-F(1, 10000))
small = upper(99*s*s/2)
gaussian = F(119, 1000)
assert F(22, 7)/(32*7) < gaussian**2
middle = small + upper(F(14,99)) * (gaussian + upper(F(14)))
late = upper(x - x*x/198)
low = poly(2*B**2, 79)
high = early + middle + late
assert low > F(129,1000) and high < F(125,1000)
print("degree 2, common factor removed, strict rational checks")
print("phase 1 lower bound > 129/1000")
print("phase 1/10 upper bound < 125/1000")
assert high < low
print("phase-independent prediction rejected")
