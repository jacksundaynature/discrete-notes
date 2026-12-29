"""Rational homogeneous Lyapunov calculation on the cleared field."""
from fractions import Fraction as Q
from math import comb

def require(ok, message):
    if not ok:
        raise ValueError(message)

def field(m, a, beta, k, alpha, gamma, c, r):
    # Coordinates u=x/a-1, v=y/y0-1. Index each degree by the power of v.
    p = alpha*a**m/(beta+a**m)
    y0 = r*a*(1-a/k)/p
    require(y0 and c*p == gamma, "equilibrium")
    def power(n, i):
        return comb(n, i) if i >= 0 else 0

    terms = {}
    for d in range(7):
        for j in range(min(d, 1)+1):
            i = d-j
            f = -alpha*y0*a**(m-1)*power(m,i)
            if j == 0:
                f += r*(beta*(power(1,i)-a/k*power(2,i))
                        + a**m*(power(m+1,i)-a/k*power(m+2,i)))
            g = (alpha*c-gamma)*a**m*power(m,i) - gamma*beta*(i == 0)
            if f or g:
                terms[d,j] = f,g
    require((0,0) not in terms, "constant term")
    require(terms[1,0][0] == terms[1,1][1] == 0, "trace")
    A, B = -terms[1,1][0], terms[1,0][1]
    require(A*B > 0, "determinant")
    return terms, A, B

def obstructions(terms, A, B):
    ratio = A/B
    energy = {2: [1, 0, ratio]}
    values = []
    for d in range(3,7):
        # Derivative of the lower-degree terms against the nonlinear field.
        q = [Q(0)]*(d+1)
        for n, row in energy.items():
            for (degree, j), (f, g) in terms.items():
                if degree+n-1 != d:
                    continue
                for i, h in enumerate(row):
                    if i < n:
                        q[i+j] += (n-i)*h*f
                    if i:
                        q[i+j-1] += i*h*g

        # L H_d = lambda E^(d/2) - q. Solve in powers of v.
        def solve(h0, lam):
            h = [h0]
            for j in range(d+1):
                rhs = -q[j]
                if d%2 == 0 and j%2 == 0:
                    rhs += lam*comb(d//2,j//2)*ratio**(j//2)
                if j:
                    rhs += A*(d-j+1)*h[j-1]
                h.append(rhs/(B*(j+1)))
            return h
        base = solve(Q(0), Q(0))[-1]
        direction = (Q(1), Q(0)) if d%2 else (Q(0), Q(1))
        scale = -base/(solve(*direction)[-1]-base)
        h0, lam = (z*scale for z in direction)
        row = solve(h0, lam)
        require(row.pop() == 0, "homological equation")
        energy[d] = row
        if d%2 == 0:
            values.append(lam)
    return tuple(values)

def sample(m, b, a, r, gamma, alpha, shift=0):
    k = a*(2-(m-2)*b)/(1-(m-1)*b)+shift
    return field(m, a, b*a**m, k, alpha, gamma, gamma*(1+b)/alpha, r)

def test(m, b, a, r, gamma, alpha):
    terms, A, B = sample(m,b,a,r,gamma,alpha)
    l4, l6 = obstructions(terms,A,B)
    C = (m-1)*(m-2)*b + 2*(m+1)
    s = (1-(m-1)*b)/(1+b)
    cubic = -s*C/(6*(1+b))
    require(l4 == 3*A*cubic/4, "degree four")
    if not C:
        quintic = -s*m*(m+1)*(2*m-1)/(90*(1+b))
        require(l6 == 5*A*quintic/8 and l6 != 0, "degree six")
    else:
        require(l4 != 0, "unexpected degeneracy")
    return l4, l6

def reject(label, calculation):
    try:
        calculation()
    except ValueError as error:
        require(str(error) == label, "unexpected failure")
        print("rejected:", label)
    else:
        raise RuntimeError("missed control: "+label)

count = [0,0]
for m in range(1,41):
    for a in map(Q, (-2,1)):
        for r in map(Q, (-1,1)):
            b = Q(1,2*m)
            test(m,b,a,r,r,Q(3,2))
            count[0] += 1
            if m >= 3 and m != 5:
                star = Q(-2*(m+1),(m-1)*(m-2))
                test(m,star,a,r,-r,Q(-2))
                count[1] += 1
print("orders 1 and 2, m=1..40:", *count)
for b in [Q(-41,10),Q(-4),Q(-39,10)]:
    print("m=3, a=1, r=-1, gamma=alpha=1, b =", b, "L4,L6 =", *test(3,b,Q(1),Q(-1),Q(1),Q(1)))
reject("trace", lambda: sample(3,Q(-4),Q(1),-1,1,1,Q(1,100)))
reject("determinant", lambda: sample(3,Q(-4),Q(1),1,1,1))
reject("false center", lambda: require(obstructions(*sample(3,Q(-4),Q(1),-1,1,1)) == (0,0), "false center"))
# At m=1, b=-2 even a positive determinant does not suffice.
reject("trace", lambda: field(1,Q(1),Q(-2),Q(2),Q(1),Q(1),Q(-1),Q(1)))
require(2-(1-2)*Q(-2) == 0, "missing m=1 exclusion")
print("m=1, b=-2 forces k=0")
