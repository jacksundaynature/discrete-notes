"""Exact outer Fourier residuals. No numerical library or fitted error estimate."""
from fractions import Fraction as F
from math import comb
from pathlib import Path

def add(out, poly, scalar=1, shift=0):
    for k, v in poly.items():
        out[k+shift] = out.get(k+shift, 0) + scalar*v

def mul(a, b):
    out = {}
    for i, x in a.items():
        add(out, b, x, i)
    return out

def size(a):
    return sum(map(abs, a.values()))

def fold(a, parity):
    # Cosine or sine amplitudes, indexed by nonnegative frequency.
    out = {0:a.get(0,0) if parity == 1 else 0}
    for i, v in a.items():
        if i:
            j = abs(i)
            out[j] = out.get(j,0) + (1 if i > 0 else parity)*v
    return out

def series(s, p):
    t = {-1:p/9, -2:F(-s,9)}
    power = {0:F(1)}
    powers = []
    for j in range(76):
        powers.append(power)
        power = mul(power,t)
    root = {0:F(1)}
    for j in range(1,21):
        root[2*j] = root[2*j-2] * F(3-2*j,2*j)*F(-s,9)
    speed = mul(root, {-k:9*v for k,v in root.items()})
    return powers, speed

def residual(s, p, pure, even, q, a, series_data):
    if not (0 < q < F(13,100) and (even or a[0] == 0)):
        raise ValueError("bad parameter or parity")
    parity = 1 if even else -1
    b = pure*q
    powers, speed = series_data
    const = a[0]
    log_coeff = -b*const
    log9 = sum(F(4, (2*j+1)*2**(2*j+1)) for j in range(40))
    trace = {0:const+log_coeff*log9}
    flux = {0:log_coeff}
    unit = {1:F(1), 0:-p/9, -1:F(s,9)}
    term = {0:F(1)}
    for k, c in enumerate(a[1:],1):
        term = mul(term,unit)
        add(trace,term,c)
        add(flux,{m:m*v for m,v in term.items()},c)
    for j, power in enumerate(powers):
        if j and log_coeff:
            add(trace,power,-log_coeff/j)
            add(flux,{m:m*v for m,v in power.items()},-log_coeff/j)
        for k, c in enumerate(a[1:],1):
            scale = parity*c*(k+b)/(k-b)*comb(j+k-1,j)/81**k
            add(trace,power,scale,-k)
            add(flux,{m:(m-k)*v for m,v in power.items()},scale,-k)
    # Rounding here bounds the sizes of the later common denominators.
    scale_down = 10**30
    def rounded(poly):
        return {k:F(v*scale_down//1,scale_down) for k,v in poly.items()}
    error = rounded(flux)
    short = rounded(trace)
    add(error,mul(speed,short),-q)
    tail = F(4,9)
    # Joint l1 bound for trace and flux errors.
    remainder = abs(log_coeff)*F(4,2**81)
    j = 76
    remainder += 3*abs(log_coeff)*tail**j/(1-tail)
    for k, c in enumerate(a[1:],1):
        first = (1+k+2*j)*comb(j+k-1,j)*tail**j
        remainder += 5*first*abs(c)*(k+b)/(k-b)/81**k
    remainder += F(len(trace)+len(flux),scale_down)
    speed_error = 24*F(1,9)**21
    bound = size(fold(error,parity)) + (1+10*q)*remainder + q*speed_error*size(short)
    amplitude = abs(fold(trace,parity)[1])-remainder
    if amplitude <= F(1,2):
        raise ValueError("small trace")
    return bound

def enclose(q, error, gap):
    if error >= F(1,10**12):
        raise ValueError("large residual")
    if not 0 < q-error < q+error < gap:
        raise ValueError("bad gap")
    return q-error, q+error

def reject(name, action):
    try:
        action()
    except ValueError as exc:
        print("rejected",name,str(exc))
        return
    raise RuntimeError("accepted "+name)

def fixed(x, digits):
    x = int(x)
    scale = 10**digits
    return "%d.%0*d" % (x//scale, digits, x%scale)

def check():
    bounds = {}
    for line in Path(__file__).with_name("data.txt").read_text().splitlines():
        s, num, den, pure, even, raw, *vec = map(int,line.split())
        p = F(num,den)
        q = F(raw,10**16)
        a = [F(x,10**40) for x in vec]
        key = (s,p,pure)
        if s not in (-1,1) or pure not in (0,1) or even not in (0,1) or len(a)!=33:
            raise ValueError("format")
        sectors = bounds.setdefault(key,{})
        if even in sectors:
            raise ValueError("duplicate")
        data = series(s,p)
        def test(value, coeff):
            return enclose(value,residual(s,p,pure,even,value,coeff,data),F(13,100))
        sectors[even] = test(q,a)
        if key == (1,1,1) and even:
            reject("shifted q",lambda:test(q+F(1,10000),a))
            reject("degree two",lambda:test(q,a[:3]))
            reject("zero vector",lambda:test(q,[F(0)]*33))
            reject("low gap",lambda:enclose(q,F(1,10**14),F(8,100)))
    wanted = {(s,p,h) for s,p in [(1,0),(1,F(4,5)),(1,1),(1,F(3,2)),(1,3),(-1,1)]
              for h in [0,1] if not h or p<=1}
    if bounds.keys()!=wanted:
        raise ValueError("coverage")
    print("s p problem  first and second positive eigenvalues (outward rounding)")
    results = {}
    for key, pair in bounds.items():
        v,w = sorted(pair.values())
        if v[1]>=w[0]:
            raise ValueError("overlap")
        s,p,h = key
        results[key] = (v,w)
        def interval(i):
            return "["+fixed(i[0]*10**13//1,13)+","+fixed(-(-i[1]*10**13//1),13)+"]"
        print(s,p,"pure" if h else "mixed",interval(v),interval(w))
    def increasing(keys, index):
        pairs = [results[k][index] for k in keys]
        if any(a[1]>=b[0] for a,b in zip(pairs,pairs[1:])):
            raise ValueError("ordering")
        return pairs[-1][0]-pairs[0][1]
    for keys,index in [
        ([(1,F(4,5),1),(-1,1,1)],0),
        ([(1,1,1),(-1,1,1)],0),
        ([(-1,1,0),(1,F(3,2),0)],1),
        ([(1,p,0) for p in [0,F(4,5),1,F(3,2),3]],1),
        ([(1,0,1),(1,1,1)],1)]:
        print("gap at least",fixed(increasing(keys,index)*10**13//1,13))
    reject("reversed order",lambda:increasing([(1,3,0),(1,0,0)],1))
    print("PASS")

if __name__ == "__main__":
    check()
