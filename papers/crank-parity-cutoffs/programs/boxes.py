"""Degree 20 via a change of variable in the Taylor coefficient."""
from math import factorial, comb
from collections import defaultdict

d = 20
rows = [
    [-40,-29,-25,-21,-18,-15,-12,-9,-6,-3,-1,2,5,8,10,13,16,19,23,27,32],
    [-40,-28,-24,-21,-18,-15,-12,-9,-7,-4,-1,1,4,7,10,13,16,19,23,28,33],
    [-40,-27,-23,-20,-18,-15,-13,-10,-7,-5,-2,1,4,6,9,12,16,19,23,28,34],
    [-40,-26,-23,-20,-18,-15,-13,-10,-8,-5,-2,0,3,6,9,12,15,19,23,28,35],
]


def polynomial():
    # 2^d d! times the y^d coefficient.
    out = defaultdict(int)
    for r in range(d+1):
        for h in range((d-r)//2+1):
            left = d-r-2*h
            for l in range(left+1):
                j = left-l
                f = (-1)**h * comb(d+l,l) * 2**(d-h-l)
                f *= factorial(d)//(factorial(r)*factorial(h))
                for t in range(h+1):
                    v = f*comb(h,t)
                    out[r+t,left+t] += v
                    out[r+t,left+t+2] -= (j+1)*v
    return out


def translate(poly, start, step, denom, degree):
    # Substitute (start + step*u)/denom and multiply by denom^degree.
    # Swap the two variables on output.
    result = defaultdict(int)
    for (i,j), v in poly.items():
        factor = v * denom**(degree-i)
        for k in range(i+1):
            result[j,k] += factor*comb(i,k)*start**(i-k)*step**k
    return result


def bound(poly, a, b, sign):
    first = translate(poly, 8*a, 1, 32, d)
    box = translate(first, 500*b-1, 501, 36000, d+2)
    total = sign*box.pop((0,0)) + sum(min(0,sign*v) for v in box.values())
    return total//(2**d * 32**d * 36000**(d+2))


p = polynomial()
assert p[20,0] == 2**20 and p[0,0] == 2**20*factorial(20)//(2**10*factorial(10))
for b,row in enumerate(rows):
    assert len(row) == 21 and -40 <= min(row) and max(row) <= 40
    assert all(x < y for x,y in zip(row,row[1:]))
    floors = [bound(p,a,b,(-1)**i) for i,a in enumerate(row)]
    assert min(floors) > 100
    assert bound(p,row[0],b,-1) < 0
    print("band", b, "minimum floor", min(floors), "reversed sign rejected")
assert 6*360**2*4560**20*1000**180 < 20*2718**180
assert 6*360**2*4560**20*1000**180 > 20*2700**180
print("Exponential inequality passed; replacing 2.718 by 2.700 fails")
