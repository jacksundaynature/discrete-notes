"""Adverse checks outside the passing assertions."""
from fractions import Fraction as F

# The ratio of n=0 terms for columns 1 and 0 in row 1.
a = F(99,100)
ratio = (2+11*(1-a))/14
assert ratio < F(1,6)
print("column ratio at a=99/100, row 1, n=0:",ratio,"< 1/6")

# The single n=0 bound in the mixture must not be applied to each
# higher n by assuming the ratio is increasing in the parameter.
def moment(a, n):
    b = 12*a-6
    assert b.denominator == 1
    value = F(1)
    for i in range(int(b)):
        value *= (6+i)/(12-11*a+n+i)
    return value

assert moment(F(11,12),100) < moment(F(5,6),100)
print('moment 100 decreases between 5/6 and 11/12')

# Differentiate the old correction at a=7/8 and compare after scaling.
s = F(1, 2**16)
a = F(7, 8)
rho = 11*a-5
assert rho == F(37,8)
assert (1-a)*12*a/(5+a) == F(21,94)
assert (1-s)**9 > F(1,2)**8
assert rho-(1+a)*s/(1-s) > 4
assert F(21,94)*64*F(1,2)*4 > 24
assert 72**4 * F(12,19)**12 * F(7,19)**7 < 4**4
print('old derivative bound fails at a=7/8, s=2^-16; new loss < 4')

