# Tripodo's vertex deficit q_r(d,u) specialised to row-regular matrices (all d_i=k, hence w_j=1/k).
from mpmath import mp, mpf, log
mp.dps=40
def par(k):
    t=mpf(k-1);R=mpf(k*k);v=R-t
    g=(v/t-log(R/t))/v**2
    return t,R,v,g
def q(k,d,u):
    t,R,v,g=par(k); r=mpf(k); b=1/t+2*g*t
    al=1/r-1/(2*t)+(r-mpf(1)/2)*g; be=r/(2*t)-g*(R+r/2)
    F=lambda d,u:(b*R/2+g*R*R/(2*d*d))*u-g*R*R*u*u+log(d/r)
    return F(r,1/r)+al*(d-r)+be*(d*u-1)-F(d,u)
def gours(k,c):
    g=par(k)[3];B=k*g;u=mpf(k)/c
    return log(u)-B*(u-1)+(1-B)*(1/u-1)
bad={};md=0;mine=1
for k in range(2,201):
    B=k*par(k)[3]
    for c in range(1,6*k+1):
        Q=q(k,mpf(c),mpf(1)/k);u=mpf(k)/c
        md=max(md,abs(Q-(gours(k,c)-B/2*(1-u)**2)))
        if c!=k: mine=min(mine,gours(k,c))
        if Q<-mpf(10)**-30: bad.setdefault(k,[]).append(c)
print("identity q(c,1/k)=g(k/c)-(B/2)(1-k/c)^2, max error",mp.nstr(md,5))
print("min of g over c!=k, k<=200:",mp.nstr(mine,5))
print("first k with a negative column deficit:",min(bad) if bad else None)
for k in [2,3,4,5,6,7,8,10,14,15,20,50,200]: print(k,"negative at c =",bad.get(k,[])[:12],"q(1,1/k)=",mp.nstr(q(k,mpf(1),mpf(1)/k),6))
