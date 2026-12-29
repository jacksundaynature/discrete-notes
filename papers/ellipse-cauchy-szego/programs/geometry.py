"""Compare original ellipse integrals with the series and the Gaussian sum."""
from math import cos, exp, fsum, log, pi, sin, sqrt
from sys import argv

def geometry(r):
    # Average the original Cauchy integrand and the speed on a quadrant.
    m = 16384
    def terms(i):
        angle = pi*i/(2*m)
        a, b = cos(angle), sin(angle)
        ds = sqrt((r*b)**2+a*a)
        return ds/((r*a)**2+b*b), ds
    pairs = [terms(i) for i in range(m+1)]
    def average(k):
        return (fsum(pair[k] for pair in pairs) - (pairs[0][k]+pairs[-1][k])/2)/m
    t = (r-1)/(r+1)
    q = t*t
    if 'nome' in argv:
        q *= q
    s2 = 2*fsum(q**((i+0.5)**2) for i in range(128))
    s3 = 1+2*fsum(q**(i*i) for i in range(1,129))
    return sqrt(average(0)*sqrt(r*r-1)/(s2*s3)), sqrt(average(1)*2/(r+1))

def series(r):
    t = (r-1)/(r+1)
    u = -log(t)
    x = t*t
    Y = pi*pi/u
    w = 1+2*fsum((-1)**j*exp(-Y*j*j) for j in range(1,13))
    wu = 2*fsum((-1)**j*exp(-Y*j*j)*j*j*Y/u for j in range(1,13))
    B = pi*w*w/(4*sqrt(t)*u)
    log_slope = (1/u-0.5-2*wu/w)/2  # x B'/B
    def terms():
        b = a = power = 1.0
        n = 0
        while power > 1e-24:
            yield a*a*power, b*b*power, n*a*a*power, n*b*b*power
            n += 1
            b *= (1.5-n)/n
            a += b
            power *= x
    A, L, XA, XL = map(fsum, zip(*terms()))
    C, I = sqrt(A/B), sqrt(L)
    rate = 2/(r*r-1)
    return C, I, C*rate*(XA/A-log_slope), I*rate*XL/L

print('r C I dC/dr dI/dr')
for r in (1.01, 1.25, 2, 2.99, 3, 3.01, 4, 5, 5.05, 5.07, 10, 30, 100, 250):
    C, I, dc, di = series(r)
    direct = geometry(r)
    assert max(abs(C-direct[0]),abs(I-direct[1])) < 2e-12, 'kernel normalization'
    step = (r-1)*0.0001
    lo, hi = geometry(r-step), geometry(r+step)
    for i, slope in enumerate((dc,di)):
        fd = (hi[i]-lo[i])/(2*step)
        assert abs(fd-slope) < 1e-9, 'derivative comparison'
    assert 1 < I < C < 2/sqrt(pi) and min(dc,di)>0
    print(r, *(format(v,'.11f') for v in (C,I,dc,di)))
