"""The exact number in the proof of Theorem 1.8.  usage: order_constant.py [no-leaves]   (control: without the leaves the number is 1/2)
Exit status 3 if the number is not greater than 5329/10000."""
import sys
from fractions import Fraction as F
x = [] if len(sys.argv) > 1 else [F(1, 1000), F(3, 1000), F(11, 1000), F(39, 1000), F(71, 500)]
R = sum(F(1) / (2 + sum(1 + 1 / y for y in x[i:])) for i in range(len(x) + 1))
q = R / (1 + sum(x))
assert isinstance(R, F)
print('leaves', [str(y) for y in x], ' K =', q, '= %.9f' % q)
sys.exit(0 if q > F(5329, 10000) else 3)
