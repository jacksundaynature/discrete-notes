"""Exact finite-field certificates. Only Python integers and Fractions."""
from fractions import Fraction as Q
from math import comb, factorial
import json
from pathlib import Path

brackets = [(545,546),(854,855),(1139,1141),(1411,1413),(1674,1676)]
ratios = [(497,501),(551,554),(574,577),(587,590),(596,598)]


def require(condition, reason):
    if not condition:
        raise ValueError(reason)


def triangle(n):
    for i in range(n+1):
        for j in range(n+1-i):
            yield i,j


def expand(m,n,coeff):
    require(len(coeff) == n*(n+1)//2, "size")
    p = dict.fromkeys(triangle(n),0)
    for (i,j),c in zip(triangle(n-1),coeff):
        d = m+2*i+2*j
        p[i,j] += (d+2)*c
        p[i+1,j] -= d*c
        p[i,j+1] -= d*c
    return p


def lift(p,n):
    # Homogenize by Horner's rule, omitting the exponent of W.
    layer = {}
    for d in range(n+1):
        old = layer
        layer = {}
        for i,j in triangle(d):
            layer[i,j] = (old.get((i-1,j),0) + old.get((i,j-1),0)
                          + old.get((i,j),0))
            if i+j == d:
                layer[i,j] += p.get((i,j),0)
    return layer


def enclose(m,k,p):
    n = max(i+j for i,j in p)
    boundary = [0]*(n+1)
    image = dict.fromkeys(triangle(n+1),0)
    for (i,j),c in p.items():
        for r in range(j+1):
            boundary[i+r] += (m+2*i+2*j)*c*comb(j,r)*(-1)**r
        if i:
            image[i-1,j] -= 40000*4*i*(i+m)*c
        if j:
            image[i,j-1] -= 40000*2*j*(2*j-1)*c
        image[i+1,j] += k*k*c
        image[i,j] -= 400*m*k*c
    require(not any(boundary), "boundary")
    den = lift(p,n+1)
    num = lift(image,n+1)
    require(min(den.values()) > 0, "positivity")
    # Round out to multiples of 10^-9.
    scale = 10**9
    low = min(num[a]*scale//(40000*den[a]) for a in den)
    high = max(-((-num[a]*scale)//(40000*den[a])) for a in den)
    return Q(low,scale),Q(high,scale)


def t(k):
    return Q(k*k,40000)


def test_fields(bounds):
    def lower(i,k):
        return bounds[i,k][0]+Q(i*k,100)

    def upper(i,k):
        return bounds[i,k][1]+Q(i*k,100)

    decreasing = 0
    negative = 0
    for i in range(9):
        for s in range(0,1700,50):
            h = 1 if not s else (upper(i+1,s)-lower(i+1,s-50))/(t(s)-t(s-50))
            g = (lower(i,s+100)-upper(i,s+50))/(t(s+100)-t(s+50))
            d = max(Q(k,200)*(h-g)-1 for k in (s,s+50))
            if s < 800+300*i:
                require(d < -Q(1,20), "slope")
                decreasing += 1
            else:
                require(bounds[i+1,s][1]-bounds[i,s][0]+max(0,d)/2 < -Q(1,2), "gap")
                negative += 1
        if i >= 5:
            require(bounds[i+1,1700][0]-bounds[i,1700][1] > Q(1,2), "end")
            continue
        a,c = brackets[i]
        require(bounds[i+1,a][0]-bounds[i,a][1] > Q(1,1000), "left")
        require(bounds[i,c][0]-bounds[i+1,c][1] > Q(1,1000), "right")
        r = a-a%50
        h = (upper(i,a)-lower(i,r))/(t(a)-t(r))
        g = (lower(i,r+50)-upper(i,c))/(t(r+50)-t(c))
        require(Q(a,200)*g > i, "growth")
        x,y = ratios[i]
        require(bounds[i,a][0] > Q(x*c,100000), "lower ratio")
        require(bounds[i,a][1]+Q(c-a,100)*(Q(c,200)*h-i) < Q(y*a,100000), "upper ratio")
        print("sector",i,"field /100",a,c,"energy ratio /1000",x,y)
    print("decreasing gap cells",decreasing,"negative gap cells",negative)


def controls(bounds):
    def reject(reason,action,label):
        try:
            action()
        except ValueError as error:
            require(str(error)==reason,"unexpected failure")
            print("rejected",label,"at",reason)
            return
        raise RuntimeError("control accepted")
    reject("boundary",lambda: enclose(1,545,{(0,0):1}),"constant in sector one")
    reject("positivity",lambda: enclose(0,545,{(0,0):-1}),"negative trial")
    reject("positivity",lambda: enclose(0,545,{(0,0):0}),"zero trial")
    damaged = bounds.copy()
    damaged[0,545] = enclose(0,545,{(0,0):1})
    require(damaged[0,545] == (0,t(545)), "constant interval")
    reject("left",lambda: require(damaged[1,545][0]>damaged[0,545][1],"left"),"wide interval")
    changed = bounds.copy()
    changed[0,545],changed[1,545] = bounds[1,545],bounds[0,545]
    reject("left",lambda: test_fields(changed),"swapped enclosures")


def oscillator():
    p = [100,201,189,114,52,-53,7]
    deriv = [(i+1)*a for i,a in enumerate(p[1:])]+[0]
    diff = [v-2*w for v,w in zip(deriv,p)]
    shift = [0]+p
    for i,c in enumerate(p):
        shift[i] -= Q(3,4)*c
    def norm(v):
        return sum(a*b*Q(factorial(i+j),4**(i+j+1))
                   for i,a in enumerate(v) for j,b in enumerate(v))
    val = norm(diff)+norm(shift)-Q(591,1000)*norm(p)
    require(val == -Q(31120809,26214400), "trial")
    require(val+Q(1,100)*norm(p)>0, "trial control")
    print("oscillator integral",val,"rejected 0.581 with same trial")


if __name__ == "__main__":
    data = {}
    for line in Path(__file__).with_name("witnesses.txt").read_text().splitlines():
        m,k,n,coeff = json.loads(line)
        require(all(type(v) is int for v in [m,k,n,*coeff]), "integers")
        require((m,k) not in data and n in (12,14), "index")
        data[m,k] = enclose(m,k,expand(m,n,coeff))
    require(len(data)==380,"count")
    print("certified samples",len(data))
    controls(data)
    test_fields(data)
    oscillator()
