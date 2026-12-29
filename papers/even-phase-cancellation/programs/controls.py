"""Finite signed atoms and short-time deterministic controls."""
from itertools import product

def test(X,Z,k):
    # Enumerate all symmetric parity-square tests on a finite point set by
    # their polarized Gram matrix in an interpolation basis.
    nodes=sorted(set(X+[-x for x in X]))
    for sign in (1,-1):
        basis=[[int(x==a)+sign*int(-x==a) for x in X] for a in nodes]
        for f,h in product(basis,repeat=2):
            if sum(z*(f[(j+k)%len(X)]-f[j])*(h[(j+k)%len(X)]-h[j])
                   for j,z in enumerate(Z)):
                return False
    return True

X=[1,2,3,4,-1,-2,-3,-4]
Z=[1,2,3,4,-1,-2,-3,-4]
for k in range(8):
    assert test(X,Z,k)
    shifted=[x+10 for x in X]
    assert test(shifted,Z,k)==(k in (0,4))
    assert test(X,[z+1 for z in Z],k)==(k==0)
    assert test([1,2,3,4,-2,-1,-3,-4],Z,k)==(k in (0,4))
print("eight phases, all lags: baseline, translation, response bias, reordering OK")

# Integrate the state and the images of three columns together.
def rhs(v,sigma,axis):
    x,y,z=v[:3]
    out=[10*(y-x),x*(28-z)-y,x*y-8*z/3]
    for j in (3,6,9):
        a,b,c=v[j:j+3]
        col=[10*(b-a),(28-z)*a-b-x*c,y*a+x*b-8*c/3]
        col[axis]-=sigma*v[axis]*v[j+axis]
        out.extend(col)
    return out

def add(v,d,k):
    return [x+d*y for x,y in zip(v,k)]

def evolve(sign,axis,steps):
    v=[sign,2*sign,3]+[1,0,0,0,1,0,0,0,1]
    dt=.5/steps
    for _ in range(steps):
        def f(u):
            return rhs(u,.15*sign,axis)
        a=f(v)
        b=f(add(v,dt/2,a))
        c=f(add(v,dt/2,b))
        d=f(add(v,dt,c))
        v=add(v,dt/6,[p+2*q+2*r+s for p,q,r,s in zip(a,b,c,d)])
    return v[3:]

for steps in (500,1000):
    for axis in (0,2):
        plus=evolve(1,axis,steps)
        minus=evolve(-1,axis,steps)
        S=(-1,-1,1)
        residual=max(abs(x-S[j//3]*S[j%3]*y) for j,(x,y) in enumerate(zip(plus,minus)))
        if axis==0:
            assert residual<1e-12
        else:
            assert residual>1e-3
    print("Lorenz RK4",steps,"steps: x twin passes, z twin rejected")
