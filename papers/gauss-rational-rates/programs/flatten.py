"""Transport-free test of the positive modified Gauss construction."""
import mpmath as m

m.mp.dps = 85
rho = m.mpf(2)
grid = [rho*m.exp(2j*m.pi*j/96) for j in range(96)]
samples = [(m.cos(m.pi*j/256), m.sin(m.pi*j/256)**2/256)
           for j in range(1, 256)]


def polynomial(k):
    # Taylor coefficients through degree 2k of exp(sum a_j z^(2j)).
    p = [m.mpf(1)]
    for i in range(1,k+1):
        p.append(sum(p[i-j]/(rho**(4*j)-1) for j in range(1,i+1))/i)
    return lambda z: m.polyval(p[::-1], z*z)


def rule(n,p):
    # Stieltjes recurrence on a discrete approximation to the modified measure.
    mass = [w/abs(p(m.exp(1j*m.pi*j/256)))**2
            for j,(_,w) in enumerate(samples,1)]
    norm = sum(mass)
    old = [0]*len(samples)
    cur = [1/m.sqrt(norm)]*len(samples)
    off = [m.mpf(0)]
    diag = []
    for i in range(n):
        diag.append(sum(w*x*y*y for w,(x,_),y in zip(mass,samples,cur)))
        v = [(x-diag[-1])*y-off[-1]*z for (x,_),y,z in zip(samples,cur,old)]
        off.append(m.sqrt(sum(w*y*y for w,y in zip(mass,v))))
        old,cur = cur,[y/off[-1] for y in v]
    matrix = m.diag(diag)
    for i in range(1,n):
        matrix[i,i-1] = matrix[i-1,i] = off[i]
    nodes,vec = m.eigsy(matrix)
    return [(x,norm*vec[0,i]**2*abs(p(m.exp(1j*m.acos(x))))**2)
            for i,x in enumerate(nodes)]


def evaluate(n,k):
    p = polynomial(k)
    nodes = rule(n,p)
    if min(a for _,a in nodes) <= 0 or abs(sum(a for _,a in nodes)-m.mpf('0.5')) > m.mpf('1e-60'):
        raise ValueError("mass or positivity")
    values = []
    for u in grid:
        z = (u+1/u)/2
        err = 1/u-sum(a/(z-x) for x,a in nodes)
        scaled = err*u**(2*n+1)
        lead = (1-1/u**2)*p(u)/p(1/u)
        if abs(scaled-lead) > 5*rho**(-2*n):
            raise ValueError("multiplier")
        values.append(abs(scaled))
    return min(values),max(values)


for n in (10,18,26):
    for k in (0,1,3,6):
        lo,hi = evaluate(n,k)
        print(n,k,m.nstr(lo,12),m.nstr(hi,12))
        if k == 0 and hi < 1.2:
            raise ValueError("unmodified control failed to exceed 1.2")
        if k == 6 and max(abs(hi-1),abs(lo-1)) >= m.mpf('0.0001'):
            raise ValueError("flattening failed")
print("Rejected the flat-error tolerance for every unmodified rule.")
