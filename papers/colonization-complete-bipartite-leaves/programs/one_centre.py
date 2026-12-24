"""Exact tests of the steps of Section 3 (leaves at one core c in A). Fractions only."""
from fractions import Fraction as F
from math import factorial,comb
def rates(mx,yA=None,yB=1,sc=None):
    """returns (states tested, violations) for the three rate bounds"""
    n=bad=0
    for a in range(2,mx+1):
        al=a-1
        for b in range(2,mx+1):
            for L in range(0,mx+1):
                D=b+L
                for f in range(0,b+1):
                    for e in range(0,al+1):
                        # c empty
                        if f>=1 or e==1:
                            A=F((b-f)*e,b)+F((a-e)*f,a); g=a-e
                            if f>=1:
                                n+=1; bad+= A<min(F(1),F(2*g,a))
                            if f<b:
                                n+=1; bad+= A<yB
                        # c occupied, r leaves empty (f=0 forces e=0)
                        if f>=1 or e==0:
                            for r in range(L+1):
                                A=(b-f)*(F(e,b)+F(1,D))+F((al-e)*f,a)+F(r,D); g=al-e; ic=b-f+r
                                if ic>=1: n+=1; bad+= A<(F(ic,D) if sc is None else F(ic+sc,D))
                                if f>=1 and g>=1:
                                    y=F(min(al,2*g),a) if yA is None else yA(al,g,a)
                                    n+=1; bad+= A<y
    return n,bad
print("rate bounds:",rates(8))
print("control, extras >= min(alpha,2g)/alpha:",rates(8,yA=lambda al,g,a:F(min(al,2*g),al)))
print("control, B-births before c >= 1+1/100:",rates(8,yB=F(101,100)))
print("control, star slots (i+1)/D:",rates(8,sc=1))
def star(mxa,mxD,y):
    n=bad=0;w=None
    for al in range(1,mxa+1):
        for D in range(2,mxD+1):
            N=al+D;c=F(1)
            for t in range(0,al+1):
                if t: c*=y(al,t)
                for m in range(0,D+1):
                    if m+t==0: continue
                    q=c*F(factorial(m),D**m)*F(N**(m+t),factorial(m+t)); n+=1; bad+=q<1
                    if t and (w is None or q<w[0]): w=(q,al,D,t,m)
    return n,bad,(float(w[0]),)+w[1:]
ok=lambda al,g:F(min(al,2*g),al+1)
print("(*) :",star(10,30,ok))
print("(*) control g/(alpha+2):",star(10,30,lambda al,g:F(g,al+2)))
print("(*) control 0.8*y:",star(10,30,lambda al,g:F(4,5)*ok(al,g)))
b=0
for al in range(1,200):
    c=F(1)
    for t in range(1,al+1):
        c*=F(min(al,2*t)*al,(al+1)*t)
        if c<1: b+=1; print("  product comparison fails at alpha,t =",al,t,c)
print("product comparison failures, alpha<200:",b)
