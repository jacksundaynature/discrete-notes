"""Floating-point diagnostic using the midpoint equation on each half-wave."""
from math import pi, tan, sqrt, prod, gamma
from itertools import product
from functools import lru_cache

def check(condition):
    if not condition:
        raise ArithmeticError("spectral comparison failed")

@lru_cache(None)
def frequency(length,b,n):
    # y is the phase beyond the left end of the nth half-wave.
    lo,hi = 0.,pi/2
    for _ in range(58):
        y = (lo+hi)/2
        u = ((n-1)*pi+2*y)/length
        if u*tan(y) < b:
            lo = y
        else:
            hi = y
    return ((n-1)*pi+lo+hi)/length

def spectrum(length,b):
    return [frequency(length,b,n) for n in range(1,int(length/pi)+2)]

def trace(sides,b,s):
    axes = [spectrum(length,b) for length in sides]
    energies = [sum(u*u for u in mode) for mode in product(*axes)]
    if s == 0:
        return sum(e<=1 for e in energies)
    return sum(max(0,1-e)**s for e in energies)

def weyl(sides,s):
    d = len(sides)
    return prod(sides)*gamma(1+s)/((4*pi)**(d/2)*gamma(1+s+d/2))

lengths = (0.125,1.,2.25,3.,5.5,11.,30.,100.,1000.)
shrink = extend = 0
for B in (0.125,0.75,1.,2.5,8.,32.):
    c = B/(1+B*B)
    h = c/12
    b = 1/(1/B+h/2)
    for length in lengths:
        for n,u in enumerate(spectrum(length,b),1):
            check(frequency(length+h,B,n) < u)
            extend += 1
        for r in (0.125,0.5,0.875,0.99):
            short = length-c*(1-r*r)
            for n,u in enumerate(spectrum(length,B),1):
                if u <= r:
                    check(short>0 and frequency(short,B*r,n)<u)
                    shrink += 1
print("Tested modes up to frequency 1, extension and active shortening:",extend,shrink)
check(frequency(100.5,2,1)>frequency(100.,1,1))
check(frequency(97.,0.5,1)>frequency(100.,1,1))
print("Controls rejected: half extension and excessive shortening")

for length in lengths:
    check(trace((length,),1.,1) <= weyl((length,),1))
for sides in product(lengths,repeat=2):
    for s in (1,1.5,2):
        check(trace(sides,1.,s) <= weyl(sides,s))
print("Interval tests:",len(lengths),"rectangle tests:",3*len(lengths)**2)
square = (5/sqrt(2),)*2
check(trace(square,2.1,0)==1 and trace(square,2.2,0)==0)
check(weyl(square,0)<1)
print("Square counts at 2.1 and 2.2: 1 and 0")
check(trace((2.,),0.5,1)>weyl((2.,),1))
print("Control rejected: interval at b=1/2, length 2")

# Start with the proved admissible value 1 at order 1.
tests = 0
for d in (2,3,4):
    for q in (0.125,0.5,1,3):
        h = 0.5*q/(d*(2+d/2+q))
        b = 1/(1+h/2)
        for sides in product((2.,5.,12.,22.), repeat=d):
            wide = tuple(x+h for x in sides)
            v = weyl(wide,1+q)*(1-d*h/min(wide))
            check(trace(sides,b,1+q) <= trace(wide,1.,1+q)+1e-11)
            check(trace(wide,1.,1+q) <= v+1e-11)
            check(v <= weyl(sides,1+q)+1e-11)
            tests += 1
print("Direct lifted trace comparisons:",tests)
