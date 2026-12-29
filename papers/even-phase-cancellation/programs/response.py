"""Laurent coefficients of the perturbed cycle and phase gradient."""
import sympy as s

w,b=s.symbols("w b",real=True)
i=s.I
C={1:s.Rational(1,2), -1:s.Rational(1,2)}
S={1:-i/2,-1:i/2}
one={0:s.Integer(1)}

def mul(a,d):
    out={}
    for n,x in a.items():
        for m,y in d.items():
            out[n+m]=out.get(n+m,0)+x*y
    return out

def add(*terms):
    out={}
    for scale,series in terms:
        for n,x in series.items():
            out[n]=out.get(n,0)+scale*x
    return out

def solve(series,k):
    return {n:x/(i*n*w+k) for n,x in series.items()}

L=add((-1,S),(-b,C))
Lp=add((-1,C),(b,S))
for degree in [2,0]:
    h=mul(C,C) if degree==2 else one
    u=solve(mul(C,h),2)
    D=mul(L,h)
    v=solve(D,0)
    vt=add((-1/w,D))
    vr=solve(add((1-degree,D),(2*b,vt)),-2)
    angle=add((1,v),(b,u))
    dx=add((1,mul(C,u)),(-1,mul(S,angle)))
    dz=add((-1,mul(u,L)),(1,mul(angle,Lp)),(1,mul(C,vr)),(-1,mul(S,vt)))
    def coeff(p,q):
        return (dz.get(-p-q,0)*C.get(p,0)*C.get(q,0)
            +L.get(-p-q,0)*(dx.get(p,0)*C.get(q,0)+C.get(p,0)*dx.get(q,0)))
    if degree==2:
        expected={
            (1,0):-3*(b+i)*(2*b+w)/(16*w*(w*w+4)),
            (1,-1):-(3*b*b+b*w+1)/(4*w*(w*w+4)),
            (1,1):i*(b+i)*(21*b*w**3+12*b*w+9*w**4+13*w*w+4+i*(b*w*w+4*b-6*w**3))/(12*w*(w*w+4)*(9*w*w+4)),
            (2,-1):i*(b+i)*(6*w*w-13*b*w+2+i*(8*b-2*w))/(48*w*(w-2*i)*(3*w-2*i))}
        for key,value in expected.items():
            assert s.cancel(coeff(*key)-value)==0
        print("quadratic perturbation: four symbolic coefficients OK")
        # Wrong sign of the adjoint correction must change a mixed mode.
        assert s.cancel(coeff(1,1)-2*dz[-2]/4-expected[1,1])!=0
        assert s.cancel(coeff(1,-1).subs({w:4,b:-1}))==0
        print("wrong sign rejected; difference mode zero at w=4, b=-1")
    modes={(p,q):s.expand_complex(s.sympify(coeff(p,q)).subs({w:1,b:0}))
           for p in range(-4,5) for q in range(-4,5) if (p,q)!=(0,0)}
    modes[0,0]=-sum(modes.values())
    print("forcing degree",degree,"at w=1, b=0")
    for key in [(0,0),(1,0),(1,-1),(1,1),(2,-1)]:
        print(key,s.simplify(modes[key]))
    assert s.simplify(modes[0,0]-(s.Rational(23,130) if degree==2 else s.Rational(1,5)))==0
