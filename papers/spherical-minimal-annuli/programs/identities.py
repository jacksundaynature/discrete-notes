"""Check rational identities after clearing nonzero radical factors."""
import sys
from sympy import symbols, cancel

b, C, S, V, L, u = symbols("b C S V L u")
D = 1+b*C
H = 1-b*b
E = 2*D-H
q = b+C
S2 = 1-C*C


def check(label, expression):
    if cancel(expression) != 0:
        raise ArithmeticError(label)
    print('verified', label)


def main(mutation):
    # Phase derivative in units h/sqrt(2D).
    check("angle", 1/(1-b*C) - b*(2*C*D+b*S2)/((1-b*C)*E) - D/E)
    check("radius", (1-b*C)*b*b*S2/(H*D+2*b*b*S2) - b*b*S2/(D**2+b*b*S2))
    # Test each cancellation separately, then the differentiated equation.
    factor = C if mutation == 'auxiliary' else C-b
    check("auxiliary", H*q - 2*b*S2 - factor*E)
    check("numerator", 2*b*D + H*C - 2*b*S2 - C*E)
    # Transport identity in units 1/(sqrt(2)*h*sqrt(D)).
    lhs = (-b*D + H*C/2)/E - 2*H*D*q/E**2
    rhs = -2*C*D/E + b*S2/E - 4*b*S2*D/E**2
    check("transport", lhs - rhs - (-1 if mutation == 'integral' else 1)*C/2)
    # L=J/(2 sqrt(D)), V=T', with S kept formal until squaring.
    check("derivative", ((S+b*q*V)/E - (S-b*q*L)/H).subs(V, (2*S-E*L)/H))
    speed = -S/(b*q)
    dlog = 1/b+(1-S*speed)/q - (C-b*S*speed)/(2*D) - C*speed/S
    moving = C*speed*b*q/(2*D*S)
    if mutation == 'limit':
        moving = -moving
    check("critical derivative", (dlog+moving-2/b+1/(2*q)-S2/(b*q**2)+C/(2*D)).subs(S**2,S2))
    k = (1-b)/(1+b)
    x = u/k
    cos_t = (1-x*x)/(1+x*x)
    check("angle change", (2*(1+b*cos_t)/H - 1-k*(1+u*u)/(k*k+u*u)))
    check("slope change", 2*b*x/(1+b+(1-b)*x*x)-(1-k)*u/(k+u*u))


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else None)
