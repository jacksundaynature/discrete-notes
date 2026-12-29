"""Direct rational interpolation and two-support barycentric checks."""
from mpmath import mp as m

m.dps = 90
j = m.j
def F(z):
    return m.log((z+1)/(z-1))/2

def grid(count):
    for k in range(count):
        w = 5*m.expjpi(m.mpf(2*k)/count)
        yield (w+1/w)/2

def roots(c, guesses):
    return [m.findroot(lambda z: m.polyval(c,z), x, solver='newton') for x in guesses]

def interpolate(n):
    z = list(grid(2*n+1))
    y = [F(t) for t in z]
    rows = [[t**k for k in range(n+1)] + [-f*t**k for k in range(n)] for t,f in zip(z,y)]
    sol = list(m.lu_solve(m.matrix(rows), [f*t**n for t,f in zip(z,y)]))
    p = sol[:n+1][::-1]
    q = [1]+sol[n+1:][::-1]
    x, weights = m.gauss_quadrature(n, 'legendre')
    poles = roots(q, x)
    dq = [(n-k)*q[k] for k in range(n)]
    residues = [m.polyval(p,t)/m.polyval(dq,t) for t in poles]
    def r(t):
        return m.polyval(p,t)/m.polyval(q,t)
    def rule(t):
        return p[0]+sum(b/(t-u) for b,u in zip(residues,poles))
    assert max(abs(rule(t)-F(t)) for t in z) < m.mpf('1e-65')
    assert max(abs(rule(t)-r(t)) for t in grid(8*n+4)) < m.mpf('1e-65')
    assert min(m.re(b) for b in residues)>0
    assert max(abs(m.im(b)) for b in residues)<m.mpf('1e-60')
    shift = max(abs(t-y)*m.sqrt(n*(n+1)/(1-y*y)) for t,y in zip(poles,x))
    assert shift < m.mpf('.65')
    assert max(abs(t) for t in poles)<1
    err = max(abs(r(t)-F(t)) for t in grid(8*n+4))
    assert max(abs(rule(t)+1/(t-poles[0])-F(t)) for t in z)*m.mpf('2.6')*25**n>1.92
    return shift,2*sum(abs(b) for b in residues),2*sum(abs(b-w/2) for b,w in zip(residues,weights)),m.mpf('2.6')*25**n*err

print('M=2n+1 interpolation: n, maximum scaled shift, variation, absolute weight discrepancy, off-grid-inclusive scaled error')
for n in range(1,13):
    values=interpolate(n)
    print(n,*(m.nstr(v,10) for v in values))
print('Adding one to a normalized residue: rejected at every degree')

def aaa(t, symmetric=False):
    a,b = m.mpf(5)/4,m.mpf(3)/4
    z = [a,-a,j*b,-j*b if symmetric else a*m.sin(t)+j*b*m.cos(t)]
    f = [2*F(x) for x in z]
    support = []
    approx = sum(f)/4
    for step in range(2):
        k = max((i for i in range(4) if i not in support),key=lambda i:abs(f[i]-approx))
        support.append(k)
        approx = f[k]
    assert sorted(support)==[0,1]
    L = m.matrix([[(f[k]-f[i])/(z[k]-z[i]) for i in support] for k in (2,3)])
    _,s,V = m.svd(L)
    for blend in ([False] if symmetric else [False,True]):
        w = [V[1,i].conjugate()+(s[1]/s[0])**2*V[0,i].conjugate()*blend for i in range(2)]
        u,v = support
        pole = (w[0]*z[v]+w[1]*z[u])/sum(w)
        residue = sum(w[k]*f[i]*(pole-z[support[1-k]]) for k,i in enumerate(support))/sum(w)
        assert (pole.real/a)**2+(pole.imag/b)**2 < 1
        if symmetric:
            assert abs(pole)<1e-70 and abs(residue.imag)<1e-70
        else:
            assert abs(residue.imag) > t/5
        if not blend:
            if symmetric:
                pole, residue = m.mpf(0), residue.real
            print(m.nstr(t,3),m.nstr(pole,10),m.nstr(residue,10))

print('Two supports: t, pole, residue (ordinary SVD)')
for k in range(1,5):
    aaa(m.mpf(10)**-k)
print('Symmetric control')
aaa(0,True)

print('Imaginary perturbation: n, maximum scaled shift, variation, sampled D at rho=5')
for n in range(1,13):
    def q(z):
        return m.sqrt(2*n+1)*m.legendre(n,z)-j*m.sqrt(2*n-1)*m.legendre(n-1,z)/100
    nodes, weights = m.gauss_quadrature(n,'legendre')
    def numerator(z):
        return sum(w*(q(z)-q(x))/(z-x) for x,w in zip(nodes,weights))/2
    poles=[m.findroot(q,x,solver='newton') for x in nodes]
    masses=[numerator(z)/m.diff(q,z) for z in poles]
    assert all(z.imag>0 for z in poles)
    shift=max(abs(z-x)*m.sqrt(n*(n+1)/(1-x*x)) for z,x in zip(poles,nodes))
    assert shift<m.mpf('.65')
    D=m.mpf('2.6')*25**n*max(abs(F(z)-numerator(z)/q(z)) for z in grid(4*n+2))
    assert D < m.mpf('1.92')
    assert abs(sum(masses)-1)<m.mpf('1e-60')
    print(n,*(m.nstr(v,10) for v in [shift,2*sum(abs(b) for b in masses),D]))
