"""Sanity checks of covrad.py against known values and the certificate of Theorem 2."""
import sys; sys.path.insert(0, sys.argv[1] if len(sys.argv)>1 else '.')
from fractions import Fraction as F
from covrad import covering_radius
print('S(1,1,1) triangle:', covering_radius([(-1,-1),(1,0),(0,1)])[0], '(formula (1): 1)')
print('S(1,1,2) triangle:', covering_radius([(-1,-1),(1,0),(0,2)])[0], '(formula (1): 4/5)')
print('S(1,2,3) triangle:', covering_radius([(-1,-1),(2,0),(0,3)])[0], '(formula (1): 6/11)')
for c in [F(3,2),F(2),F(3),F(5)]:
    mu,p,U=covering_radius([(-1,-2),(1,0),(0,c)])
    print('conv{(-1,-2),(1,0),(0,%s)}:'%c, mu, '(c+3)/(2c+2) =', (c+3)/(2*c+2))
