"""Exact checks of cyclic polygons. Run with Python 3.9 or later."""
from fractions import Fraction
from itertools import combinations, product

U = [(-4,-3,2), (-5,-3,3), (-2,5,-4), (0,0,0), (-3,-5,3)]
K = [(30,8,-4), (750,-5,0), (360,17,-3), (120,3,7), (360,-6,-5), (300,14,0)]

# Labels are the first edge counts at which a new vertex occurs.
def examples():
    for base, scale, center, order in [
        (U, 100000, (-1,1,1), [0,1,2,10,9,3,6,7,8,4]),
        (K, 1000, (298,29,-282), [0,7,8,9,1,2,3,4,5,10,11])
    ]:
        points = [tuple(x*scale for x in v) for v in base]
        if base == U:
            points.extend([(-278198,-446911,251099), (-280766,-453162,256862),
                           (-291716,-479819,281424), (-113319,280447,-224596),
                           (-142795,355085,-284228)])
        else:
            points.extend([(706894,-3973,36), (708027,-3986,41), (725857,-4435,11),
                           (235289,12513,-972), (112177,9747,-2804)])
        for n in range(len(base), len(points)+1):
            yield [points[i if i < len(base) else i-1] for i in order if i <= n], \
                  tuple(x*scale for x in center), len(base)-1

def require(condition):
    if not condition:
        raise ValueError("failed check")

def minus(a, b):
    return tuple(x-y for x,y in zip(a,b))

def dot(a, b):
    return sum(x*y for x,y in zip(a,b))

def normal(a, b):
    return (a[1]*b[2]-a[2]*b[1], a[2]*b[0]-a[0]*b[2], a[0]*b[1]-a[1]*b[0])

def volume(a, b, c):
    return dot(normal(a,b), c)

def edges(p):
    return list(zip(p, p[1:]+p[:1]))

def extrema(p, y):
    # Coefficients from squared distances only. Zero endpoint derivatives
    # give positive outgoing and negative incoming signs by convexity.
    def sq(a,b):
        return sum((x-z)**2 for x,z in zip(a,b))
    ends = []
    for a,b in edges(p):
        delta = sq(b,y)-sq(a,y)
        ends.append((delta-sq(a,b), delta+sq(a,b)))
    peaks = [i for i,(left,right) in enumerate(ends) if ends[i-1][1] > 0 > left]
    troughs = sum(l < 0 < r for l,r in ends)
    troughs += sum(ends[i-1][1] <= 0 <= l for i,(l,r) in enumerate(ends))
    require(len(peaks) == troughs)
    return peaks, min(abs(x)//2 for pair in ends for x in pair)

def arrangement(p):
    # Each edge has two threshold planes. Use a common positive denominator.
    directions = [minus(b,a) for a,b in edges(p)]
    slabs = [(dot(d,a),dot(d,b)) for d,(a,b) in zip(directions,edges(p))]
    def count(v, t):
        projected = [dot(d,v) for d in directions]
        return sum(projected[i-1] <= t*slabs[i-1][1] and projected[i] >= t*lo
                   for i,(lo,hi) in enumerate(slabs))
    finite = infinity = 0
    for a,b in combinations(directions,2):
        v = normal(a,b)
        infinity = max(infinity, count(v,0), count(tuple(-x for x in v),0))
    for i,j,k in combinations(range(len(p)),3):
        a,b,c = (directions[h] for h in (i,j,k))
        dual = (normal(b,c),normal(c,a),normal(a,b))
        det = dot(a,dual[0])
        require(det != 0)
        for rhs in product(slabs[i],slabs[j],slabs[k]):
            v = tuple(dot(col,rhs) for col in zip(*dual))
            if det < 0:
                v = tuple(-x for x in v)
            finite = max(finite, count(v,abs(det)))
    return finite, infinity

def diagram(p):
    def area(a,b,c):
        return (b[0]-a[0])*(c[1]-a[1]) - (b[1]-a[1])*(c[0]-a[0])
    require(all(area(*t) for t in combinations(p,3)))
    require(all(volume(minus(b,a),minus(c,a),minus(d,a))
                for a,b,c,d in combinations(p,4)))
    events = []
    for (i,(a,b)),(j,(c,d)) in combinations(enumerate(edges(p)),2):
        if j-i in (1,len(p)-1):
            continue
        s,t = area(c,d,a),area(c,d,b)
        u,v = area(a,b,c),area(a,b,d)
        require(s != t)
        if s*t < 0 and u*v < 0:
            r1,r2 = Fraction(s,s-t),Fraction(u,u-v)
            gap = a[2]+r1*(b[2]-a[2])-c[2]-r2*(d[2]-c[2])
            require(gap != 0)
            events.extend([(i,r1,(i,j),gap>0),(j,r2,(i,j),gap<0)])
    events.sort()
    require(len({(i,r) for i,r,_,_ in events}) == len(events))
    names = {}
    word = ''
    for i,r,pair,over in events:
        names.setdefault(pair,'abcdef'[len(names)])
        word += names[pair] + ('+' if over else '-')
    return word, [(i,str(r)) for i,r,_,_ in events]

def confirm(p,y,cap):
    peaks,margin = extrema(p,y)
    require(len(peaks) == cap and margin > 0)
    finite,infinity = arrangement(p)
    require(max(finite,infinity) <= cap)
    word,params = diagram(p)
    require(word == ('' if cap==4 else 'a-b+c-a+b-c+'))
    print(len(p), peaks, margin, finite, infinity, word or 'simple')
    if len(p)==6 and cap==5:
        print('crossings',params)

def check_base(p,y,rows,weights):
    forms = []
    for i,j in rows:
        d = minus(p[i],p[j])
        forms.append((*d,dot(d,p[i])))
    total = tuple(dot(col,weights) for col in zip(*forms))
    require(total[:3]==(0,0,0) and total[3]<0 and min(weights)>0)
    minor = volume(*(r[:3] for r in forms[:3]))
    require(minor != 0)
    print('base',len(p),'sum',total,'minor',minor,'products',
          [dot(minus(a,y),minus(a,b)) for i,a in enumerate(p)
           for b in (p[i-1],p[(i+1)%len(p)])])

def reject(test):
    try:
        test()
    except ValueError:
        return
    raise RuntimeError("negative control accepted")

def main():
    check_base(U,(-1,1,1),[(0,4),(0,1),(1,2),(3,2)],[14,9,1,4])
    check_base(K,(298,29,-282),[(2,1),(3,2),(4,5),(5,0)],
               [91860,32760,118740,135420])
    print('n peaks min_margin finite infinity diagram')
    for p,y,cap in examples():
        confirm(p,y,cap)
        reject(lambda: require(max(arrangement(p)) <= cap-1))
        wrong_word = "a-b+c-a+b-c+" if cap==4 else ""
        reject(lambda: require(diagram(p)[0] == wrong_word))
    for n in (5,6):
        p = [(2*t,2*t*t,1-t*t-t**4,1+t*t+t**4) for t in range(1,n+1)]
        p = [tuple(Fraction(z,d) for z in (a,b,c)) for a,b,c,d in p]
        require(len(extrema(p,(0,0,0))[0])==n)
        spherical_max = arrangement(p)[0]
        require(spherical_max == n)
        reject(lambda: require(spherical_max <= n-1))
    # At a vertex of a right triangle both outgoing derivatives vanish.
    triangle = [(0,0,0),(1,0,0),(0,1,0)]
    require(extrema(triangle,(0,0,0))[0] == [1,2])
    reject(lambda: require(len(extrema(triangle,(0,0,0))[0])==3))
    print('controls rejected: 12 reduced caps, 12 exchanged diagrams, 2 sphere caps, 1 endpoint tie')

if __name__ == '__main__':
    main()
