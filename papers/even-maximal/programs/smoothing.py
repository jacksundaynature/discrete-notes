"""Average over Gaussian translations of the original input and its primitive."""
from math import exp, fsum, pi, sqrt


def spline(x):
    t = abs(x)
    if t >= 3:
        return 0.
    if 1 <= t <= 2:
        return 1.
    z = t if t < 1 else t-2
    return (t < 1) + (1-z)**3 * (1+3*z+6*z*z)


def integral(x):
    if x < 0:
        return -integral(-x)
    if x >= 3:
        return 3.
    if 1 <= x <= 2:
        return x+.5
    y = x if x < 1 else x-2
    return (x if x < 1 else 2.5) + y - y**4*(2.5-3*y+y*y)


def blur(fun, x, sigma):
    # Composite midpoint sum on [-10,10], 4000 normal variates.
    return fsum(w*fun(x-sigma*z) for z,w in weights)


def maximize(x,sigma):
    right = blur(integral,x,sigma)
    def avg(r):
        return (right + blur(integral,r,sigma))/(x+r)
    lo, hi = 0., x
    for _ in range(45):
        r = (lo+hi)/2
        if avg(r) < blur(spline,r,sigma):
            lo = r
        else:
            hi = r
    return avg((lo+hi)/2)


weights = []
for j in range(-2000,2000):
    z = (j+.5)/200
    weights.append((z,exp(-z*z/2)/(200*sqrt(2*pi))))
assert abs(fsum(w for _,w in weights)-1) < 1e-14
for sigma in [.12,.10,.08,.07]:
    slopes = []
    for r in [1.25,1.5,1.75]:
        # Differentiate the Gaussian kernel in the convolution.
        slope = -fsum(w*z*spline(r-sigma*z) for z,w in weights)/sigma
        assert slope < 0
        slopes.append(-slope)
    print("sigma %.2f: minus input slopes %.3g %.3g %.3g" % (sigma,*slopes))
    if sigma == .12:
        first = slopes[1]
    assert slopes[1] < min(slopes[0],slopes[2])
assert slopes[1] < first*1e-5
for sigma in [1e-3,1e-4,1e-5]:
    h = 300*sigma
    m = [maximize(3.5+j*h,sigma) for j in [-1,0,1]]
    diff = (m[2]-2*m[1]+m[0])/h
    print("sigma %.0e: normalized second difference %.7f" % (sigma,diff))
    assert diff > .02
assert slopes[1] < 1e-10
print("Rejected a uniform slope floor of 1e-10 on the sampled plateau.")
