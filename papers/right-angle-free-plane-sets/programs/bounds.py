"""Bounds of the paper in exact arithmetic."""
from fractions import Fraction as Fr
def g(n,k):
    a,b=divmod(n,k); return (k-b)*a*(a-1)//2+b*(a+1)*a//2
def bound(q,f):          # inequality (1)
    r=(q+1-f)//2; best=q
    for n in range(q+1,2*q-1):
        if 2*r*g(n,2*q-n)<=n*(n-1): best=n
    return best
def boundR(q,f):         # inequality (5), sets without right angles
    D=q+1-f; best=q
    for n in range(q+1,2*q-1):
        if D*g(n,2*q-n)+2*f*(n-q)<=n*(n-1): best=n
    return best
def below(n,q,c):        # n < (7-sqrt 29) q + c, exactly
    x=7*q+c-n            # need x > sqrt(29) q
    return x>0 and x*x>29*q*q
def G(f,q,n): return (q+1-f)*n*n+(f*(q+2)-q*(q+1))*n-q*(q+1)*(q-1+f)
if __name__=='__main__':
    def pp(q):
        p=next(d for d in range(2,q+1) if q%d==0)
        while q%p==0:q//=p
        return q==1
    for q in [2,3,4,5,7,8,9,11,13,16,17,19,23,25,27,32,64,101,1024]:
        print(q,'W',{f:bound(q,f) for f in ([1] if q%2==0 else [0,2])},'R',{f:boundR(q,f) for f in ([1] if q%2==0 else [0,2])})
    bad=0;cnt=0
    for q in filter(pp,range(3,1500)):
        for f in ([1] if q%2==0 else [0,2]):
            cnt+=1; b=bound(q,f)
            if b>q and not below(b,q,Fr(1,2) if f==2 else 0): bad+=1
            # golden-ratio remark: every integer n >= phi q + 2 violates G_f(n)<=0
            n=2+q
            while (n-2)*(n-2)<(n-2)*q+q*q: n+=1
            if G(f,q,n)<=0: bad+=1
    print('explicit bounds checked for',cnt,'cases, failures',bad)
    bad=sum(g(n,2*q-n)!=14*n-20*q for q in range(2,500) for n in range(-(-8*q//5),5*q//3+1))
    print('g(n,2q-n)=14n-20q for 8q/5<=n<=5q/3, q<500: failures',bad)
    print('control, constant 1.61 instead of 7-sqrt 29:',sum(bound(q,0)>=1.61*q for q in filter(pp,range(1001,1500,2))),'failures')
