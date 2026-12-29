"""Exact rational identities and deliberately altered controls."""
import sympy as sp

a, b, k, z, d = sp.symbols("a b k z d")
X, Y = a+z, b+k/z
Q = z**2*Y + k*X
beta = a*b-k


def check(label, expr, zero=True):
    value = sp.cancel(expr)
    if (value == 0) != zero:
        raise AssertionError((label, value))
    print(label, "OK" if zero else "rejected")


# Solve the tangent equations using reciprocal intercepts.
normal = sp.Matrix([1/X, 1/Y])
matrix = sp.Matrix.vstack(normal.T, normal.diff(z).T)
point = matrix.inv()*sp.Matrix([1, 0])
for actual, expected in zip(point, [k*X**2/Q, (z*Y)**2/Q]):
    check("coordinate", actual-expected)
velocity = point.diff(z)
for actual, expected in zip(velocity, [-z*X, z*Y]):
    check("velocity", actual-2*k*beta*expected/Q**2)
centre = sp.Matrix([a/2, b/2])
area = (point-centre).row_join(velocity).det()
check("centred area", area-k*beta/Q)
check("untranslated control", point.row_join(velocity).det()-k*beta/Q, False)
H = z*Y
check("norm", H**2+k*beta-b*Q)
factor = (H-d)/(H+d)
ld = sp.diff(factor, z)/factor
for sign in [1, -1]:
    error = sp.cancel(area + sign*d*ld/2)
    check("log primitive sign "+str(sign), error.subs(d**2, -k*beta), sign == 1)

m, nu, u, v, B, t, w, r, s, alpha = sp.symbols("m nu u v B t w r s alpha")
Z = -m*u*v/(t-v)
q = Q.subs({a:-m*u, b:B-nu*v, k:m*nu*u*v, z:Z})
check("change to t", Z.diff(t)/q-1/(m*u*(B*v-nu*t**2)))
f = (t+w)/(t-w)
check("single line primitive", sp.cancel(f.diff(t)/f).subs(w**2, B*v/nu)
      - 2*nu*w/(B*v-nu*t**2))
moving = f.subs({t:s**2*r/(r-u), w:alpha*s})
check("moving factor", moving-(r*s+alpha*(r-u))/(r*s-alpha*(r-u)))
check("reversed interval", f.diff(t)/f+(1/f).diff(t)*f)
check("doubled interval control", 2*f.diff(t)/f, False)
