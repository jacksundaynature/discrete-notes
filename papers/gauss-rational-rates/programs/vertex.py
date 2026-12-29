"""Real exterior vertex by forward recurrences for orthogonal polynomials and transforms."""
from decimal import Decimal as D, getcontext

getcontext().prec = 112
z = D(5)/4
pi = D("3.141592653589793238462643383279502884197169399375105820974944592307816406286208998628034825342117067982148086513")
table = [
    (1, "1.520819897904", "0.800000000000"),
    (2, "1.663627748198", "0.761904761905"),
    (4, "1.812957362105", "0.750733137830"),
    (8, "1.903030356702", "0.750002861034"),
    (16, "1.949962971701", "0.750000000044"),
    (32, "1.974501304775", "0.750000000000"),
]


def values(n, semi):
    # p and h are monic polynomial and its Cauchy integral at z.
    p0, p = D(1), z
    h0 = D(1)/2 if semi else D(9).ln()
    h = z*h0-(D(1)/2 if semi else 2)
    for j in range(1,n):
        beta = D(1)/4 if semi else D(j*j)/(4*j*j-1)
        p0, p = p, z*p-beta*p0
        h0, h = h, z*h-beta*h0
    return 2**(2*n+1)*h/p/(1 if semi else pi)


def compare(row, targets):
    if any(abs(x-D(y)) > D("5e-13") for x,y in zip(row,targets)):
        raise ArithmeticError("rounded value")


for n, a, b in table:
    row = (values(n,False), values(n,True))
    compare(row,(a,b))
    if abs(row[1]-D(3)/4/(1-D(2)**(-2*n-2))) > D('1e-80'):
        raise ArithmeticError("semicircle identity")
    try:
        compare(row[::-1],(a,b))
    except ArithmeticError:
        pass
    else:
        raise ArithmeticError("exchanged columns accepted")
    print(n, *(format(x,'.12f') for x in row))
print("Rejected exchanged columns for every degree.")
