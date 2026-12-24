"""a>b>=2, same side. Exact.  yhat_g: A-births before c2; y_g: also after c2.
cond2: product of d smallest min(1,yhat) >= (d/(d+1))^d for all d.   cond3: M^t*prod(t smallest y)/t! >= (t/(t+1))^t, M=a-1-b."""
from fractions import Fraction as F
def R(a,b,c,g,f): return F((b-f)*(a-c-g),b)+F(g*f,a)
def yhat(a,b): return sorted(min([F(1)]+[R(a,b,1,g,f) for f in range(1,b+1)]) for g in range(1,a))
def y(a,b): return sorted(min([F(1)]+[R(a,b,c,g,f) for c in (1,2) if g<=a-c for f in range(1,b+1)]) for g in range(1,a))
def cond2(a,b,s=1):
    p=F(1)
    for d,v in enumerate(yhat(a,b),1):
        if v==1: break
        p*=v
        if p*s<F(d,d+1)**d: return False
    return True
def cond3(a,b):
    M=a-1-b;p=F(1)
    if M<1: return False
    for t,v in enumerate(y(a,b),1):
        p*=v*M/t
        if p<F(t,t+1)**t: return False
    return True
if __name__=='__main__':
    print("b<a<2b, a<=80, cond2 fails:",[(a,b) for a in range(3,81) for b in range(a//2+1,a) if not cond2(a,b)])
    f=[(a,b) for b in range(2,31) for a in range(2*b,6*b+20) if not cond3(a,b)]
    print("a>=2b (b<=30,a<6b+20): cond3 fails:",f); print("  of these cond2 fails too:",[x for x in f if not cond2(*x)])
