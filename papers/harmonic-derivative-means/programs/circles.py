"""Floating point tests by direct angular sampling."""
from cmath import rect
from math import fsum, isclose, pi
from itertools import product

def mean(values, p):
    return fsum(abs(x)**p for x in values)/len(values)

def require(condition):
    if not condition:
        raise ArithmeticError('comparison failed')

def close(x,y):
    return isclose(x,y,rel_tol=2e-11)

def samples(r,n,offset):
    return [rect(r,2*pi*(j+offset)/n) for j in range(n)]

def kernel(z,m,k,s):
    return (1+z)**m/((1-z)**(m+1)*(1-s*z)*(1-k*z))

def shear(z,m,k,w):
    return (1+z)**(m-1)/((1-z)**(m+1)*(1-k*w*z))

def trial(z,m,k):
    # Test the larger analytic product family. No geometry assumed.
    b=z*(z-.4j)/(1+.4j*z)
    v=z*(.6+z)/(1+.6*z)
    return ((1+b)/(1-b))**m/((1-1j*z*z)*(1-k*v))

counts=[0,0,0]
for r in (.25,.5,.875):
    zs=samples(r,1024,0)
    finer=samples(r,2049,.17)
    for p in (.5,1,2,3.5,4,6):
        doubled=mean([1/(1-z*z) for z in zs],p)
        require(close(doubled,mean([1/(1-r*z) for z in zs],p)))
        require(not isclose(doubled,mean([1/(1-z) for z in zs],p),rel_tol=1e-9))
        counts[0]+=1
        for k,m in product((0,1/3,.8),(1,2)):
            old=mean([kernel(z,m,k,1) for z in zs],p)
            new=mean([kernel(z,m,k,r) for z in zs],p)
            peak=mean([shear(z,m,k,1) for z in zs],p)
            require(old-new>=(p*r/2)**2*((2*m+2+k)**2-(2*m+1+k+r)**2)-1e-12)
            require(peak<new<old)
            require(mean([trial(z,m,k) for z in zs],p)<new)
            if p in (2,4,6):
                require(mean([trial(z,m,k) for z in zs],p)<peak)
            require(close(peak,mean([shear(z,m,k,1) for z in finer],p)))
            sign=(-1)**m
            co=mean([sign*k*z*shear(z,m,k,1) for z in zs],p)
            require(close(co,(k*r)**p*peak))
            counts[1]+=1
            if r==.5 and k==1/3 and p==2:
                print('m, peak, improved, original, co-peak, co-original:',
                      m,*(format(x,'.10f') for x in (peak,new,old,co,(k*r)**p*old)))
            if k:
                for phase in (1j,rect(1,2*pi/3),-1):
                    shifted=mean([shear(z,m,k,phase) for z in zs],p)
                    require(shifted<peak and not isclose(shifted,peak,rel_tol=1e-9))
                    counts[2]+=1
require(counts==[18,108,216])
print('rejected radius substitutions, grid cases, rejected phase ties:',*counts)

# Near alignment, changing only xi leaves degree one unchanged.
# Estimate the degree-two loss after subtracting the means.
from math import cos
trials=0
for m,k,p,angle in product((1,2),(0,.8),(.3,1.93,2.07,3.9,4.1),(.03,.15,.5)):
    t=p/2
    a=t*t*(2*m+k)**2/2+t*k*k/2
    phase=rect(1,angle)
    q=1-cos(angle)
    target=2*a*t
    losses=[]
    for r in (.08,.04,.02):
        grid=samples(r,1024,.31)
        diff=fsum(abs(shear(z,m,k,1))**p*(1-abs((1-z*z)/(1-phase*z*z))**p)
                  for z in grid)/len(grid)
        losses.append(diff/(q*r**4))
    require(abs(losses[-1]-target)<abs(losses[0]-target))
    require(isclose(losses[-1],target,rel_tol=.015))
    trials+=1
print('degree-two loss tests:',trials)
