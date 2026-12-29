"""Outward bounds on a fixed grid. All scaled numbers are integers."""
from fractions import Fraction as F
from math import factorial

S = 10**30
N = 40
H = S//N


def ceildiv(a, b):
    return -(-a//b)


def exp_bounds(t):
    # 1+s <= exp(s) <= 1/(1-s), followed by 48 squarings.
    assert abs(t) <= 40*S
    m = 2**48
    lo = S + t//m
    hi = ceildiv(m*S*S, m*S-t)
    for _ in range(48):
        lo = lo*lo//S
        hi = ceildiv(hi*hi, S)
    return lo, hi


def log_high(y):
    lo, hi = 0, 20*S
    assert exp_bounds(hi)[0] >= y >= S
    while hi-lo > S//10**14:
        t = (lo+hi)//2
        if exp_bounds(t)[0] >= y:
            hi = t
        else:
            lo = t
    return hi


def cosh_bounds(x):
    l,u = exp_bounds(x)
    v,w = exp_bounds(-x)
    return (l+v)//2, ceildiv(u+w,2)


def powered(y):
    return exp_bounds(ceildiv(61*log_high(y),100))[1]


def atan_sum(d, n):
    return sum(F((-1)**i,(2*i+1)*d**(2*i+1)) for i in range(n))


def trig(t, offset, n):
    return sum((-1)**i*t**(2*i+offset)/factorial(2*i+offset)
               for i in range(n))


def constants():
    pi_l = 16*atan_sum(5,14)-4*atan_sum(239,7)
    pi_u = 16*atan_sum(5,15)-4*atan_sum(239,6)
    l,r = F(39,200)*pi_l,F(39,200)*pi_u
    sine = trig(l,1,10)
    assert F(1830298,10**7) < sine/pi_u
    assert trig(r,1,11)/pi_l < F(18303,100000)
    assert pi_u*trig(l,0,11)/(2*sine) < F(22351,10000)
    b = F(39,100)
    # Integrate the expansion in powers of (1-exp(-2u))/2.
    term = total = 1/b
    for i in range(1,25):
        term *= (i-1+b)/(2*i+b)
        total += term
    assert total > F(319970,100000)
    assert total + term < F(16,5)
    assert 4**161 > F(305251,100000)**100
    assert F(1830298,10**7)*F(305251,10**5)*(F(61,100)*total-1) > F(161,100)*F(33029,10**5)
    assert exp_bounds(135*S//100)[1] < 4*S
    assert exp_bounds(165*S//100)[0] > 5*S
    assert exp_bounds(-15*S)[1]*10**7 < 4*S
    assert exp_bounds(-18*S)[1]*10**8 < 2*S
    assert exp_bounds(-62*S//10)[1]*10000 < 21*S
    assert exp_bounds(-161*14*S//100)[1]*10**8 < S
    assert exp_bounds(-39*34*S//1000)[1]*122000 < 33029*S
    assert 33029*exp_bounds(-161*31*S//1000)[0]-122000*exp_bounds(-62*S//10)[1] > -25*S
    assert exp_bounds(3*S)[1] < 21*S
    assert 122000*exp_bounds(-39*335*S//10000)[0] > 33029*S
    assert 122000*exp_bounds(-39*3375*S//100000)[1] < 33029*S
    print('mass, drift and tail constants passed')


def cells():
    grid = [i*H+H//2 for i in range(16*N)]
    costs = []
    inverse = []
    for u in grid:
        log_cost = log_high(S+exp_bounds(6*S-3*u//2)[1])
        costs.append(ceildiv(log_cost*powered(cosh_bounds(u)[1]),S))
        inverse.append(ceildiv(S*S,cosh_bounds(u-H//2)[0]))
    for i in range(31*N//10,14*N):
        x = grid[i]
        # Divide by cosh(x)^q using a lower bound on the denominator.
        # Obtain it directly by an integer power comparison.
        c = cosh_bounds(x)[0]
        lo, hi = S, c+1
        target = c**61*S**39
        while hi-lo > 1:
            mid = (lo+hi)//2
            if mid**100 <= target:
                lo = mid
            else:
                hi = mid
        conv = sum(v*inverse[abs(i-j)] for j,v in enumerate(costs))
        cost = ceildiv(18303*N**3*conv,10**5*(N*N-1)**2*lo) + S//10**8
        gain = 33029*exp_bounds(-161*x//100)[0]//100000
        loss = ceildiv(122*(5*N*N+1)*exp_bounds(-2*x)[1],500*N*N)
        yield i, gain-loss, cost


def test(data, p, start, bounded):
    value = 0
    for i,v,c in data:
        if i < start*N//10:
            continue
        if bounded:
            if i == 134:
                left = i*H
                v = (33029*exp_bounds(-161*left//100)[0]
                     -122000*exp_bounds(-2*left)[1])//100000
            main = min(p*v,12000*v)
        else:
            assert v >= 0
            main = p*v
        y = main - S//1000 - ceildiv(1001*c,1000)
        value += exp_bounds(y)[0]-S
    print('P',p,'10R',start,'floor(1e5 * lower sum)',value*100000//(S*N))
    return value*1000 > (100*start+2236-4000+1)*S*N


constants()
data = list(cells())
assert test(data,10000,31,True)
assert test(data,12000,34,False)
assert not test(data,8000,31,True)
