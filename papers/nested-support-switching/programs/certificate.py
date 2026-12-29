"""Rational basin tests. Only Python integers and fractions are used."""
from fractions import Fraction as F
from math import factorial

U = (6, 10, 5)  # units of 1/22
W = ((0, -36, -24), (-45, 0, -18), (-10, -45, 0))  # units of 1/30
N = 360
scale = 5280
cases = {'zero': (0, 0, 0), 'S/32': (0, 165, 0),
         'F/5': (288, 480, 240), 'S/8': (0, 660, 0),
         'S/5': (0, 1056, 0), 'F/2': (720, 1200, 600),
         'S/2': (0, 2640, 0), '2S/3': (0, 3520, 0)}
if 3**75 * F(75**(N+1), factorial(N+1)) >= F(1, 10**40):
    raise ArithmeticError("Taylor order too small")

def mul(v):
    return tuple(sum(a*b for a, b in zip(row, v)) for row in W)

def certificate(start, ticks):
    # Column j carries (T J)^j (N-j)! / N! times the initial deviation.
    den = scale * factorial(N) * 240**N
    v = [x - 240*y for x, y in zip(start, U)]
    columns = []
    weight = den // scale
    for j in range(N+1):
        columns.append(tuple(weight*x for x in v))
        if j < N:
            weight //= (N-j)*240
            v = [ticks*(w-30*x) for w, x in zip(mul(v), v)]
    mins = [den*60]*3
    min_p = den*60
    for i in range(N+1):
        row = [0, 0, 0]
        choose = 1
        for j in range(i+1):
            col = columns[j]
            for k in range(3):
                row[k] += choose*col[k]
            choose = choose*(i-j)//(j+1)
        inputs = [30*(den//22)*y+w for y, w in zip(U, mul(row))]
        mins = list(map(min, mins, inputs))
        min_p = min(min_p,inputs[0]-30*(row[0]+6*(den//22)))
    x = [F(y,22) + F(z,den) for y,z in zip(U,row)]
    h = [F(b,30*den) for b in inputs]
    return [F(b,30*den) for b in mins], x, h, F(min_p,30*den)

def require(cond):
    if not cond:
        raise ValueError("certificate rejected")

def escape(name):
    lower,x,h,_ = certificate(cases[name],175)
    p,q = h[0]-x[0],h[1]-x[1]
    gap = q - F(28,25)*p - F(11,50)*x[2]
    require(min(lower)>F(27,10000) and p>F(24,10000))
    require(gap>F(94,100000) and x[2]<F(86,1000))
    require(x[2]-h[2]>F(3,100))
    later,_,end,_ = certificate(cases[name],192)
    require(min(later[:2])>F(1,5) and end[2]<-F(14,1000))
    print(name, 'min inputs to 175/8, p, gap, c, c-input3, min first two to 24, final input 3 (floors in millionths):',
          *[int(v*10**6//1) for v in [min(lower),p,gap,x[2],x[2]-h[2],min(later[:2]),end[2]]])

def stay(name):
    # Project the input deviation via the real root and the complex pair.
    def poly(t):
        return t**3-3*t*t+t/30-F(11,150)
    lo,hi = F(2997042162,10**9),F(2997042163,10**9)
    require(poly(lo)<0<poly(hi))
    x = [F(a,scale) for a in cases[name]]
    h = [1+w/30 for w in mul(x)]
    d = [w/30 for w in mul([a-b for a,b in zip(h,x)])]
    dd = [w/30-y for w,y in zip(mul(d),d)]
    # Bound A and C by interval endpoints, including dependency errors.
    al,au = (3-hi)/2,(3-lo)/2
    bl,bu = F(11,150)/hi,F(11,150)/lo
    require(bl-au**2>F(156,1000)**2)
    margins = []
    for i in range(3):
        v = h[i]-F(U[i],22)
        # The denominator increases with r, decreases with a.
        num = [dd[i]+2*a*d[i]+b*v for a in (al,au) for b in (bl,bu)]
        den = [lo*lo-2*au*lo+bl,hi*hi-2*al*hi+bu]
        bounds = [n/t for n in num for t in den]
        require(min(bounds)>0 and max(bounds)<1)
        B = max(abs(v-A) for A in bounds)
        C = max(abs(d[i]+r*A+a*(v-A)) for r in (lo,hi)
                for A in bounds for a in (al,au))/F(156,1000)
        margins.append(F(U[i],22)**2-B*B-C*C)
    target = {'S/8': 46, 'S/5': 37, 'F/2': 17}.get(name,10)
    require(min(margins)>F(target,1000))
    print(name, 'squared margins (lower bounds in millionths):',
          *[int(v*10**6//1) for v in margins])

def early(name):
    lower,_,end,min_p = certificate(cases[name],4)
    require(min(lower[:2])>F(97,1000) and min_p>F(45,1000) and end[2]<-F(8,1000))
    print(name, 'min first two, min p, final input 3 at 1/2 (floors in millionths):',
          *[int(v*10**6//1) for v in [min(lower[:2]), min_p, end[2]]])

if __name__ == '__main__':
    for name in ('zero','S/32','F/5'):
        escape(name)
    for name in ('S/8','S/5','F/2'):
        stay(name)
    for name in ('S/2','2S/3'):
        early(name)
    for test,name in ((stay,'F/5'),(escape,'S/5'),(stay,'S/32')):
        try:
            test(name)
        except ValueError:
            print('rejected',test.__name__,name)
        else:
            raise RuntimeError('negative control passed')
