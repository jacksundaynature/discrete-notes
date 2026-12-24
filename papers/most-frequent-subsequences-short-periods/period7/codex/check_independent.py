"""Independent exact cubic-field checks; no supplied verifier is imported.

Eigenvalue/eigenprojection derivatives use differentiated eigenvector linear
systems, not truncated power series or a polynomial projection formula.
"""
import copy
import json
from fractions import Fraction as F
from pathlib import Path
from sympy import QQ, Poly, symbols

ROOT = Path(__file__).resolve().parents[1]
x = symbols('x')
K = QQ.alg_field_from_poly(Poly(x**3 + 15*x*x + 21*x - 1, x),
                          alias='t', root_index=2)
t, Z, O = K.unit, K.zero, K.one
n = 7
w = '0001011'

def co(z):
    a = [F(int(q.numerator), int(q.denominator)) for q in z.to_list()]
    return tuple(reversed([F(0)]*(3-len(a)) + a))

lo, hi = F(0), F(1)
for _ in range(300):
    mid = (lo+hi)/2
    if mid**3+15*mid**2+21*mid-1 < 0:
        lo = mid
    else:
        hi = mid

def interval(z):
    a,b,c = co(z)
    return (a + min(b*lo,b*hi) + min(c*lo*lo,c*hi*hi),
            a + max(b*lo,b*hi) + max(c*lo*lo,c*hi*hi))

def sign(z):
    if z == Z:
        return 0
    a,b = interval(z)
    assert a > 0 or b < 0
    return 1 if a > 0 else -1

def val(z):
    a,b = interval(z)
    return float((a+b)/2)

def dot(a,b):
    return sum((u*v for u,v in zip(a,b)), Z)

def mm(a,b):
    return [[sum((a[i][k]*b[k][j] for k in range(n)),Z)
             for j in range(n)] for i in range(n)]

def mv(a,b):
    return [dot(row,b) for row in a]

def tr(a):
    return sum((a[i][i] for i in range(n)), Z)

def transpose(a):
    return list(map(list,zip(*a)))

def vadd(*terms):
    return [sum((c*v[i] for c,v in terms),Z) for i in range(n)]

def madd(*terms):
    return [[sum((c*a[i][j] for c,a in terms),Z)
             for j in range(n)] for i in range(n)]

I = [[O if i == j else Z for j in range(n)] for i in range(n)]

def solve(a,b):
    g = [list(row)+[v] for row,v in zip(a,b)]
    for k in range(n):
        p = next(i for i in range(k,n) if g[i][k] != Z)
        g[k],g[p] = g[p],g[k]
        h = g[k][k]
        g[k] = [z/h for z in g[k]]
        for i in range(n):
            if i != k:
                h = g[i][k]
                g[i] = [z-h*q for z,q in zip(g[i],g[k])]
    ans = [row[-1] for row in g]
    assert mv(a,ans) == b
    return ans

# D = t d/dt.  For e=0 or 1, the first two D derivatives of
# t^e/(1-t) coincide; the values differ by a constant.
A = [[[((t if i <= j else O)/(O-t)) if w[i] == a else Z
       for j in range(n)] for i in range(n)] for a in '01']
DA = [[[t/(O-t)**2 if w[i] == a else Z
        for j in range(n)] for i in range(n)] for a in '01']
DDA = [[[t*(O+t)/(O-t)**3 if w[i] == a else Z
         for j in range(n)] for i in range(n)] for a in '01']

def product(word):
    p,dp,ddp = I, [[Z]*n for _ in range(n)], [[Z]*n for _ in range(n)]
    for a in map(int,word):
        ddp = madd((O,mm(DDA[a],p)),(K(2),mm(DA[a],dp)),(O,mm(A[a],ddp)))
        dp = madd((O,mm(DA[a],p)),(O,mm(A[a],dp)))
        p = mm(A[a],p)
    return p,dp,ddp

P,P1,P2 = product('001')
U,U1,U2 = product('01')
H = madd((O,I),(-O,P))

def constrained(a,b,row,target):
    aa = copy.deepcopy(a)
    bb = list(b)
    aa[6] = list(row)
    bb[6] = target
    return solve(aa,bb)

e6 = [Z]*6+[O]
y = constrained(H,[Z]*n,e6,O)
assert mv(P,y) == y
ell = constrained(transpose(H),[Z]*n,y,O)
assert mv(transpose(P),ell) == ell and dot(ell,y) == O

lam1 = dot(ell,mv(P1,y))
G1 = madd((O,P1),(-lam1,I))
y1 = constrained(H,mv(G1,y),e6,Z)
assert mv(H,y1) == mv(G1,y)
lam2 = dot(ell,vadd((O,mv(P2,y)),(K(2),mv(G1,y1))))
G2 = madd((O,P2),(-lam2,I))
y2rhs = vadd((O,mv(G2,y)),(K(2),mv(G1,y1)))
y2 = constrained(H,y2rhs,e6,Z)
assert mv(H,y2) == y2rhs

ell1rhs = mv(transpose(G1),ell)
ell1 = constrained(transpose(H),ell1rhs,y,-dot(ell,y1))
assert mv(transpose(H),ell1) == ell1rhs
ell2rhs = vadd((O,mv(transpose(G2),ell)),
               (K(2),mv(transpose(G1),ell1)))
ell2 = constrained(transpose(H),ell2rhs,y,
                   -K(2)*dot(ell1,y1)-dot(ell,y2))
assert mv(transpose(H),ell2) == ell2rhs

g = dot(ell,mv(U,y))
g1 = dot(ell1,mv(U,y))+dot(ell,mv(U1,y))+dot(ell,mv(U,y1))
g2 = (dot(ell2,mv(U,y))+dot(ell,mv(U2,y))+dot(ell,mv(U,y2))
      + K(2)*(dot(ell1,mv(U1,y))+dot(ell1,mv(U,y1))+dot(ell,mv(U1,y1))))
assert g == O
nu,s2,gamma1,gamma2 = lam1,lam2-lam1*lam1,g1,g2-g1*g1
kap = gamma2-gamma1*s2/nu
gap = nu*gamma1-gamma1*gamma1-kap
assert co(nu) == (F(49,44),F(53,22),F(7,44))
for name,z in [('nu',nu),('sigma2',s2),('gamma1',gamma1),
               ('gamma2',gamma2),('kappa',kap),('gap',gap)]:
    print(name,co(z),'decimal',val(z),flush=True)
assert all(sign(z)>0 for z in (nu,s2,kap,gap))
assert interval(gap-K(F(1645,10000)))[0] > 0
assert interval(K(F(1646,10000))-gap)[0] > 0

# Independently reconstruct the row/column certificate states.
ell = [z/sum(ell,Z) for z in ell]
y = [z/sum(y,Z) for z in y]
lv = [ell]
for src,a in [(0,1),(1,0),(2,1),(3,0),(4,0),(5,1),(6,0)]:
    lv.append(mv(transpose(A[a]),lv[src]))
rv = [y]
for src,a in [(0,0),(1,0),(1,1),(3,0),(4,0),(5,1),(6,0),(7,0)]:
    rv.append(mv(A[a],rv[src]))
mu = 12*t*t/(O-t)**3
assert sign(mu)>0 and sign(O-mu)>0
assert mv(transpose(A[0]),lv[2]) == lv[0]
assert mv(transpose(A[0]),lv[7]) == vadd((O-mu,lv[0]),(mu,lv[5]))
assert mv(A[1],rv[2]) == rv[0]
assert mv(A[1],rv[8]) == vadd((O-mu,rv[0]),(mu,rv[6]))

def check_cert(cert,quiet=False):
    allv={}
    for side,base,mat,exact in [
        ('L',lv,[transpose(a) for a in A],
         {(0,1),(1,0),(2,0),(2,1),(3,0),(4,0),(5,1),(6,0),(7,0)}),
        ('R',rv,A,
         {(0,0),(1,0),(2,1),(1,1),(3,0),(4,0),(5,1),(6,0),(7,0),(8,1)})]:
        c=cert[side]; scale=c['scale']
        vv=base+[[K(F(z,scale)) for z in v] for v in c['extra']]
        assert all(all(sign(z)>=0 for z in v) and any(sign(z)>0 for z in v) for v in vv)
        need={(i,a) for i in range(len(vv)) for a in (0,1)}-exact
        totalmax=F(0)
        for i,a,comb in c['comb']:
            assert (i,a) in need
            need.remove((i,a))
            assert all(0<=j<len(vv) and h>=0 for j,h in comb)
            total=sum((F(h,scale) for j,h in comb),F(0))
            assert total<1
            totalmax=max(totalmax,total)
            rhs=vadd(*[(K(F(h,scale)),vv[j]) for j,h in comb])
            lhs=mv(mat[a],vv[i])
            assert all(sign(b-a)>=0 for a,b in zip(lhs,rhs)),(side,i,a)
        assert not need
        if not quiet:
            print('certificate',side,len(vv),'vertices',len(exact),'exact',
                  len(c['comb']),'contracting','max mass',totalmax,flush=True)
        allv[side]=vv
    for k in range(7):
        left=[v[(k-1)%7] for v in allv['L']]
        weights=[t if k and i+1>k else O for i in range(n)]
        right=[dot(weights,v) for v in allv['R']]
        best=[]
        for values in (left,right):
            b=next(i for i,a in enumerate(values)
                   if all(i==j or sign(a-z)>0 for j,z in enumerate(values)))
            best.append(b)
        if not quiet:
            print('rotation',k,'unique endpoint indices',best,flush=True)
    return allv

C=json.loads((ROOT/'cert7.json').read_text())
allv=check_cert(C)
broken=copy.deepcopy(C)
broken['L']['comb'][0][2]=[]
try:
    check_cert(broken,quiet=True)
except AssertionError as e:
    print('BROKEN CONTROL REJECTED: first L contracting RHS replaced by zero',e,flush=True)
else:
    raise AssertionError('broken certificate accepted')

# Test the unused extra equality printed in PERIOD7.md:21.
def S(word):
    return dot(ell,mv(product(word)[0],e6))
assert S('0001') == S('0')
assert S('0010') != S('0')
sdiff=S('0010')-S('0')
assert co(sdiff)==(F(-127,702),F(5599,1404),F(209,702))
assert sign(sdiff)>0
print('unused equality S(0010)=S(0) is FALSE; ratio =',val(S('0010')/S('0')),flush=True)

# On this whole interval Q1 uses the unshifted nearest lattice point;
# Q0-Q1 is affine on each side of nu/2 and minimized at an endpoint.
lower,upper=K(F(56,100)),K(F(66,100))
assert sign(nu/2-lower)>0 and sign(upper-nu/2)>0
assert sign(nu/2+lower-gamma1)>0 and sign(nu/2-upper+gamma1)>0
for point in (lower,upper):
    q0=point*point if sign(nu/2-point)>0 else (nu-point)**2
    difference=q0-(point-gamma1)**2-kap
    assert sign(difference-K(F(9,100)))>0
print('EXACT DENSITY WITNESS: Q0-Q1 > 9/100 on (14/25,33/50)',flush=True)
print('ALL INDEPENDENT CHECKS PASSED',flush=True)
