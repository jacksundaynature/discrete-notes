"""Rational bounds, contour moments, and an independent Gram calculation."""
from fractions import Fraction as Q
from mpmath import mp as m

# Bounds in Sections 2-4. Decimal strings represent exact rationals.
D = Q("1.92")
H = Q("2.49")
A = Q("2.78")
assert Q(50, 124) > Q(10, 124)
assert Q(50, 124) < Q(".404")
assert Q(25, 24)**2 * D + Q(50, 124) < H
assert H / (1 - H/24) < A

t = Q(".65")
gap = 1 - t/Q("1.732")
assert Q("1.732")**2 < 3 and Q("1.414")**2 < 2
assert t/(3*gap) < Q(".347")
b = Q("2.14")
assert 1 + (1/t + Q(".347"))**2 < b*b
assert Q(2, 3)/t**2 < Q("1.26")**2

# X = sum B_i^2 u^i, Y = sum B_i B_(i-1) u^i starting at i=1.
# Eliminate Y from Y=b*u+2*u*X+u*Y.
u = Q(1, 25)
tail = (b*b*u + u*u + 4*b*u*u/(1-u))/(1-4*u-u*u-8*u*u/(1-u))
limit = Q(".492")
assert tail < limit**2
assert (b/5 + u)/(1-Q(2, 5)-u) < Q(".836")
assert Q(45, 64) + Q(1, 624) < (Q(".96") - A/24)**2
assert Q(3, 4) + Q(1, 624) < (Q(".99") - A/24)**2
assert Q(25, 24)*limit < Q(".513")
assert 1 + A*A/24 < Q("1.15")**2
alias_error = Q(".404") * Q("1.15") * limit
assert D*Q(".96")*Q(".513") + alias_error/25 < Q(".955")
assert D*Q(".99")*Q(".252") + alias_error/5 < Q(".53")

log_bound = Q(".573")
assert t/Q("1.414") + t*t/(6*gap) < log_bound
assert 1 + log_bound + log_bound**2/(2*(1-log_bound/3)) < Q("1.8")
assert Q("1.3")*t*t/(3*gap**2) < Q(".47")
assert (1-Q(".47")-A/24*Q("1.47"))/Q("1.8")**2 > Q(".1")
print("Grid, majorants, disk comparison and reciprocal weights: PASS")

# Counterexamples to intermediate bounds in the draft.
x = Q(4951, 5000)
prev, current = 1, x
for k in range(1, 17):
    prev, current = current, ((2*k+1)*x*current-k*prev)/(k+1)
assert current < Q("-.024") and x*x/(1-x*x) > 50
assert Q(".909")*Q(".479") + Q(".133")*Q("12.40")/125 > Q(".442")

# Represent a+b*i*sqrt(3) by (a,b). Conjugation covers the third sample.
def mul(z, w):
    a, b = z
    c, d = w
    return a*c-3*b*d, a*d+b*c

def inverse(z):
    a, b = z
    norm = a*a + 3*b*b
    return a/norm, -b/norm

for real, imag in [(Q(13, 5), Q(0)), (Q(-13, 10), Q(6, 5))]:
    y = inverse((real, imag))
    power = y
    a, b = inverse((real-Q(1, 10), imag))
    re, im = -Q(1, 80)-Q(21, 20)*a, -Q(21, 20)*b
    for k in range(5):
        re += power[0]/(2*k+1)
        im += power[1]/(2*k+1)
        power = mul(power, mul(y, y))
    assert re*re+3*im*im < Q(".0271")**2
assert Q(5, 12)**11/(11*(1-Q(5, 12)**2)) < Q(".00001")
assert 65*Q(".02711") < D and Q("1.03") > Q("1.007")**2
print("Draft counterexamples at degrees 1 and 17 and degree-three substitution: PASS")

p = Q(9,50)
a = Q(13,5)
r = Q(12,5)
upper = p/r**2+(Q(1,3)-p*p)/r**3+p**3/(r**4*(1-p/r))+1/(5*r**5*(1-1/r**2))
assert upper*a*(Q(25,24)**2)*25 < 4
assert 32*p*p>1
print("Degree-one small disk: rejected despite old scaled bound below 4")

m.dps=100
def solve(n):
    M=2*n+1
    table=[]
    for k in range(M):
        w=5*m.expjpi(m.mpf(2*k)/M)
        t=(w+w**-1)/2
        table.append((t, m.atanh(1/t)*(w-1/w)/(2*M)))
    moments=[sum(y*t**k for t,y in table) for k in range(2*n)]
    mat=m.matrix([[moments[i+k] for k in range(n)] for i in range(n)])
    q=list(m.lu_solve(mat,[-v for v in moments[n:]]))+[1]
    nodes=sorted(m.polyroots(q[::-1],maxsteps=500,extraprec=120),key=m.re)
    masses=m.lu_solve(m.matrix([[z**k for z in nodes] for k in range(n)]),moments[:n])
    def alias(t):
        w=t+m.sqrt(t*t-1)
        return 1/(1-w**M/5**M) + 1/(1-w**(-M)/5**M)-1
    weights=[v/alias(t) for v,t in zip(masses,nodes)]
    constants=[m.atanh(1/t)-sum(c/(t-z) for c,z in zip(weights,nodes)) for t,_ in table]
    assert max(abs(c-constants[0]) for c in constants)<m.mpf('1e-63')
    assert all(c.real>0 and abs(c.imag)<m.mpf('1e-63') for c in weights)
    assert max(abs(c-constants[0]+1/(t-nodes[0])) for c,(t,_) in zip(constants,table))*a.numerator/a.denominator*25**n>1.92
    gauss = []
    for k in range(1,n+1):
        x=m.findroot(lambda t:m.legendre(n,t),m.cospi((4*k-1)/m.mpf(4*n+2)),solver='newton')
        gauss.append((x,(1-x*x)/(n*m.legendre(n-1,x))**2))
    gauss.reverse()
    shift=max(abs(z-x)*m.sqrt(n*(n+1)/(1-x*x)) for z,(x,_) in zip(nodes,gauss))
    assert shift<m.mpf(".65")
    return shift,2*sum(abs(c) for c in weights),2*sum(abs(c-y) for c,(_,y) in zip(weights,gauss))

print('Grid moments: n, maximum scaled shift, variation, absolute weight discrepancy')
for n in range(1,13):
    print(n,*(m.nstr(v,10) for v in solve(n)))
print('Residue corruption rejected at every degree')

def check(t):
    a=m.mpf('1.25')
    A=m.log(9)
    samples=[m.mpc(0,'.75'),a*m.sin(t)+m.mpc(0,'.75')*m.cos(t) if t else -m.mpc(0,'.75')]
    rows=[]
    for z in samples:
        f=2*m.atanh(1/z)
        rows.append(((f-A)/(z-a),(f+A)/(z+a)))
    h=sum(abs(l)**2 for l,r in rows)
    k=sum(abs(r)**2 for l,r in rows)
    g=sum(l.conjugate()*r for l,r in rows)
    small=(h+k-m.sqrt((h-k)**2+4*abs(g)**2))/2
    ratio=(small-h)/g
    pole=a*(ratio-1)/(ratio+1)
    res=A*(a*a-pole*pole)/a
    assert (pole.real/a)**2+(pole.imag/m.mpf('.75'))**2 < 1
    if t:
        assert abs(res.imag)>t/5
    else:
        assert abs(res.imag)<m.mpf('1e-70') and abs(pole)<m.mpf('1e-70')
    print(m.nstr(t,3),m.nstr(pole,10),m.nstr(res,10))

print('Gram check: t, pole, residue, then symmetric control')
for k in range(1,5):
    check(m.mpf(10)**-k)
check(0)

print('Complex Jacobi matrix: n, maximum scaled shift, variation, sampled D at rho=5')
for n in range(1,13):
    mat=m.matrix(n)
    for k in range(1,n):
        mat[k,k-1]=mat[k-1,k]=k/m.sqrt(4*k*k-1)
    gauss=m.eigsy(mat,eigvals_only=True)
    mat[n-1,n-1]=m.j*n/(100*m.sqrt(4*n*n-1))
    values,R=m.eig(mat)
    S=R**-1
    pairs=sorted([(z,R[0,k]*S[k,0]) for k,z in enumerate(values)],key=lambda pair:pair[0].real)
    assert all(z.imag>0 for z,v in pairs)
    shift=max(abs(z-x)*m.sqrt(n*(n+1)/(1-x*x)) for (z,v),x in zip(pairs,gauss))
    assert shift<m.mpf(".65") and abs(sum(v for z,v in pairs)-1)<m.mpf('1e-80')
    errors=[]
    for k in range(4*n+2):
        theta=m.pi*k/(2*n+1)
        y=m.mpf('2.6')*m.cos(theta)+m.mpc(0,'2.4')*m.sin(theta)
        errors.append(abs(m.atanh(1/y)-sum(v/(y-z) for z,v in pairs)))
    D=m.mpf('2.6')*25**n*max(errors)
    assert D<m.mpf('1.92')
    print(n,*(m.nstr(v,10) for v in [shift,2*sum(abs(v) for z,v in pairs),D]))
