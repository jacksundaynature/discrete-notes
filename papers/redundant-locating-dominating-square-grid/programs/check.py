"""Independent exact checks. Run from the paper directory with Python 3."""
from itertools import product
from pathlib import Path

def require(ok, reason):
    if not ok:
        raise ValueError(reason)

def test(centres, detectors, crosses):
    # Definitions 7 and 8. A report for any surviving detector at its own
    # position is unique. Test all remaining (outside) vertices against
    # absence and one another, even those at the deleted position.
    for lost in [None, *detectors]:
        live = detectors - {lost}
        seen = {frozenset()}
        for v in centres - live:
            signature = live & crosses[v]
            if signature in seen:
                return False
            seen.add(signature)
    return True

def evaluate(s,around,coeff):
    a,b,c,d = map(s.__contains__,around)
    k = a+b+c+d
    diag = a*c+b*d
    sums = [0]*6
    translated = 0
    for j in range(4):
        for step in (-1,1):
            A,B,C,D = [around[(j+step*i)%4] for i in range(4)]
            def f(u,v):
                return int((A[0]+u*(B[0]-A[0])+v*(D[0]-A[0]),
                            A[1]+u*(B[1]-A[1])+v*(D[1]-A[1])) in s)
            a0,b0,c0,d0 = f(0,0),f(1,0),f(1,1),f(0,1)
            x,y,z = f(0,-1),f(1,-1),f(2,0)
            terms = (x,x*a0,x*b0,x*b0*c0,x*y,x*b0*z)
            sums = [p+q for p,q in zip(sums,terms)]
            translated += (x*(1-a0+b0+y) - a0*(1-d0+c0+b0)
                           + f(-1,0)*d0*f(0,2) - x*b0*c0)
    slack = 6*k-14-4*diag+sum(v*t for v,t in zip(coeff,sums))
    require(slack==8*k-14+translated, ("identity",s))
    return slack,sums,k,diag

def local(w):
    blocks = [[(i,0),(i+1,0),(i+1,1),(i,1)] for i in range(w-1)]
    core = set().union(*blocks)
    crosses = {v: frozenset((i,j) for i in range(-1,w+1) for j in range(-1,3)
                             if abs(i-v[0])+abs(j-v[1]) <= 1) for v in core}
    window = sorted(set().union(*crosses.values()))
    require(len(window)==4*w+4,"window size")
    coeff = tuple(map(int,Path("data/certificate.txt").read_text().split()))
    require(len(coeff)==6,"expected six integers")
    rows = []
    for bits in product((0,1),repeat=len(window)):
        s = frozenset(v for v,on in zip(window,bits) if on)
        if not test(core,s,crosses):
            continue
        parts = [evaluate(s,block,coeff) for block in blocks]
        slack = sum(part[0] for part in parts)
        require(slack>=0,("inequality",bits))
        rows.append((slack,*parts[0][1:]))
    print("admissible",len(rows),"of",2**len(window),"tight",sum(r[0]==0 for r in rows))
    if w>2:
        return
    print("minimum slack by (k,diagonals)",sorted((key,min(r[0] for r in rows if r[2:]==key))
                                             for key in set(r[2:] for r in rows)))
    for name,fn in [
        ("raise floor",lambda r:r[0]-1),
        ("omit triple credit",lambda r:r[0]-r[1][5]),
        ("drop transfers",lambda r:8*r[2]-14),
        ("reverse transfers",lambda r:16*r[2]-28-r[0])]:
        bad = sum(fn(r)<0 for r in rows)
        require(bad>0,name)
        print("rejected",name,bad)
    rejected = sum(any(r[0]+sign*r[1][j]<0 for r in rows)
                                      for sign in [-1,1] for j in range(6))
    require(rejected==6,'mutation count')
    print('unit mutations rejected',rejected,'of 12')

tile = ("11011010","00100010","10101101","00100010")
def active(v):
    i,j = v
    return tile[j%4][i%8]=="1"

def witnesses():
    lines = Path("output/torus.txt").read_text().splitlines()
    cases = [(m,n) for m in range(3,7) for n in range(m,36//m+1)]
    require(len(cases)==len(lines),"case count")
    for line,(m,n) in zip(lines,cases):
        w,h,k,bits = line.split()
        require((int(w),int(h))==(m,n) and len(bits)==m*n and set(bits)<={"0","1"},"shape")
        vertices = set(product(range(m),range(n)))
        selected = frozenset((i,j) for i,j in vertices if bits[j*m+i]=="1")
        crosses = {(i,j):frozenset(((i+a)%m,(j+b)%n) for a,b in [(0,0),(0,1),(0,-1),(1,0),(-1,0)])
                   for i,j in vertices}
        require(len(selected)==int(k) and test(vertices,selected,crosses),"torus witness")
    print("torus witnesses passed",len(lines))

def periodic():
    phases = set(product(range(8),range(4)))
    require(sum(map(active,phases))==14,"density")
    # For each centre, include the twelve different sites at distance 1 or 2.
    # Deleting any farther detector has no effect on these signatures.
    def works(rule):
        for i,j in phases:
            centres = {(i+a,j+b) for a in range(-2,3) for b in range(-2,3) if abs(a)+abs(b)<=2}
            crosses = {(a,b):frozenset([(a,b),(a+1,b),(a-1,b),(a,b+1),(a,b-1)])
                       for a,b in centres}
            detectors = frozenset(filter(rule,set().union(*crosses.values())))
            if not test(centres,detectors,crosses):
                return False
        return True
    require(works(active),"periodic construction")
    print("plane 14 of 32, all phases and local deletions passed")
    failed = sum(not works(lambda u: active(u) and (u[0]%8,u[1]%4)!=v)
                 for v in phases if active(v))
    require(failed==14,"removed phase")
    print("rejected removed phases",failed,"of 14")
    for w,h in [(8,4),(8,8)]:
        vertices = set(product(range(w),range(h)))
        crosses = {(i,j):frozenset(((i+a)%w,(j+b)%h) for a,b in [(0,0),(0,1),(0,-1),(1,0),(-1,0)])
                   for i,j in vertices}
        ok = test(vertices,frozenset(filter(active,vertices)),crosses)
        require(ok==(h==8),"torus control")
        print("tile on torus",w,h,"valid",ok)

if __name__=="__main__":
    local(2)
    local(3)
    periodic()
    witnesses()
