"""Floating-point cross-check from the defining integral. No proof uses it."""
from math import pi, sin, cos, tan, sqrt, log, log1p, exp, fsum, acos
from pathlib import Path


def nodes(order):
    for j in range(1, order//2+1):
        x = cos(pi*(j-.25)/(order+.5))
        for _ in range(9):
            p, q = 1., x
            for i in range(2,order+1):
                p, q = q, ((2*i-1)*x*q-(i-1)*p)/i
            dp = order*(p-x*q)/(1-x*x)
            x -= q/dp
        w = 1/((1-x*x)*dp*dp)
        yield (1-x)/2, w
        yield (1+x)/2, w


grid = list(nodes(80))


def integral(N,x):
    # Direct quadrature of the density divided by its value at x.
    a = tan(x)
    width = min(pi/2-x, 60/(sqrt(N)+N*a))
    def term(u):
        return exp(N*log1p(-2*sin(u/2)**2-a*sin(u)))
    return width*fsum(w*term(width*v) for v,w in grid)


def bisect(fun,a,b):
    if not fun(a)<0<fun(b):
        raise ValueError("bad bracket")
    for _ in range(54):
        m = (a+b)/2
        if fun(m)>0:
            b = m
        else:
            a = m
    return (a+b)/2


def peak(mode,k,n):
    N = n-2 if mode=='single' else (n-1)*k-1
    d = (2+k)/N if mode=='single' else 2/(n-2)
    chord = mode=='chord'
    def neg_slope(x):
        return 1-(1+d)*N*(sin(x) if chord else x)*integral(N,x)
    hi = acos(1/(1+d)) if chord else min(1.56,sqrt(3*d))
    for j in range(1,90):
        lo = hi*(1-j/100)
        if neg_slope(lo)<0:
            break
    else:
        return -1.
    x = bisect(neg_slope,lo,hi)
    if chord:
        z = 2*sin(x/2)**2
        drift = d*z-fsum(z**i/i for i in range(2,121)) if z<0.5 else (1+d)*z+log(cos(x))
    elif x<.08:
        z = x*x
        drift = z*(d/2-z*(1/12+z*(1/45+z*(17/2520+z*(31/14175+z*691/935550)))))
    else:
        drift = (1+d)*x*x/2+log(cos(x))
    return log(integral(N,x)/integral(N,0))+N*drift


def boundary(k):
    def equation(y):
        return (y/2-y*y/12)/(y-y*y/3)-log(pi*k*y)/2
    y = bisect(equation,1.5,2.9999)
    b = 4*k*(y-y*y/3)
    approx = b+(-8*y*y/15+7*y-12)/(6-y)
    real = bisect(lambda n:-peak('geo',k,n),b,b+1.4)
    print(k, format(real,'.6f'), format(approx,'.6f'), format(real-approx,'.3g'))


def chord_limit(k):
    L = log(2*pi*k)
    real = bisect(lambda n:-peak('chord',k,n),3*k/L,5*k/L)
    print(k, format(L*L*(real*L/(4*k)-1),'.6f'))


def verify(mode,j,n):
    if not peak(mode,j,n-1)>0>peak(mode,j,n):
        raise ValueError('adjacent signs')


if __name__=='__main__':
    lines = (Path(__file__).resolve().parents[1]/'output'/'certificates.txt').read_text().splitlines()
    counts = dict(geo=2,single=1,chord=2)
    for line in lines:
        fields = line.split()
        if fields[0] in counts:
            mode = fields[0]
        elif fields[0].isdigit():
            if int(fields[0])!=counts[mode]:
                raise ValueError('table index')
            for s in fields[1:]:
                verify(mode,counts[mode],int(s))
                counts[mode]+=1
    if counts!=dict(geo=101,single=21,chord=26):
        raise ValueError('incomplete table')
    print('quadrature agrees at all 143 adjacent pairs')
    for bad in (6,8):
        try:
            verify('geo',3,bad)
        except ValueError:
            print('rejected k=3 threshold',bad)
        else:
            raise ValueError('false threshold accepted')
    print('k real approximation difference (numerical)')
    for i in range(2,7):
        boundary(10**i)
    print('k scaled chordal correction (numerical, limit 0.25)')
    for i in (4,6,8,10):
        chord_limit(10**i)
