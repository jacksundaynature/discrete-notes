"""Finite examples and deliberately false predictions."""
from math import pi, sqrt, log, cos
from flows import direct, rotating, wave, threshold, core

for n in (14, 28):
    eps = sqrt(3)/(n+.31)
    truth = sqrt(3)/eps
    assert abs(direct(2,0,0,1,eps)[0]-truth) < 2e-7
    print("autonomous", n, "OK")

offset, stretch = rotating(2,1.5,.7,1)
print("fast shift and stretch %.5f %.5f" % (offset,stretch))
assert 1.16 < stretch < 1.21
for n in (100, 200):
    for f in (0., .25, .45, .75):
        eps = sqrt(3)/(n+f-offset)
        actual, trace = direct(2,1.5,.7,1,eps)
        print("fast", n, f, "%.6f %.6f" % (actual,trace))
        assert abs(trace-(-1)**n*stretch*cos(pi*f)) < .025
        if f == 0:
            assert abs(actual-n) < 1e-7
        if f == .25:
            assert abs(actual-n-f) > .04
print("REJECTED constant fast correction")

for b, a, d, expected in [(.5,1.5,.7,1),(0,2,0,0),(-.091,1.5,.7,0),(-.089,1.5,.7,1)]:
    for eps in (.02,.01):
        value = direct(b,a,d,1,eps,locked=True)
        print("trap", b,a,d,eps,value)
        assert value == expected

for d,w in [(1.,1.),(.5,1.),(.25,1.),(.75,4.),(.5,2.)]:
    for eps in (.003,.0003,.00003):
        actual, trace = direct(1,0,d,w,eps)
        estimated = wave(d,w,eps)
        print("wave",d,w,eps,"%.5f %.5f %.5f" % (actual,trace,estimated))
        assert abs(trace-estimated) < .05
        if d/w <= .25:
            assert abs(actual-1) < 1e-6
        if d == .5 and w == 2 and eps == .00003:
            assert abs(trace/log(8/eps)**2) < .1
        if w == d == 1 and eps == .00003:
            assert abs(actual-2*sqrt(d/w)*log(1/eps)/pi) > .55
print("REJECTED unshifted logarithmic coefficient")

for b,w,d in [(1,-1,-1),(-1,1,-1),(-1,-1,1)]:
    observed = direct(b,0,d,w,.00003)[0]
    print("sign",b,w,d,"%.5f" % observed)
    assert abs(observed*b*w-7.36099) < 1e-5
print("REJECTED frequency-independent sign of the offset")

gamma = core(64.)
print("central angle %.5f" % gamma)
assert abs(gamma-core(32.)) < .005
for a,d in [(1.5,0.),(1.5,.7)]:
    shift = threshold(a,d,gamma)
    print("threshold shift %.5f" % shift)
    for n in (10,20,40):
        for f in (.2,.8):
            lam = n+f-shift
            eps = a/lam**2
            value = direct(1,a,d,1,eps,locked=True)
            print("turn",a,d,"%.5f" % lam,value)
            assert value == n+1
            assert abs(value-lam) < 2
            assert abs(value*eps) < .26
            if f == .2:
                assert abs(value-lam-shift) > .7
print("REJECTED inverse epsilon scale")
print("PASS")
