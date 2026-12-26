"""Certificates of the linear programs of t3_lp.py, with an exact adaptive check (second-order centred form) on boxes in (y,s).."""

from fractions import Fraction as F
from t3_lp import lp,ks

p=F(7,20)
def mul(A,B):
    R={}
    for (a,b),x in A.items():
        for (c,d),y in B.items(): R[a+c,b+d]=R.get((a+c,b+d),0)+x*y
    return R
def add(A,B,t=1):
    R=dict(A)
    for k,x in B.items(): R[k]=R.get(k,0)+t*x
    return R
def dy(A): return {(a-1,b):a*x for (a,b),x in A.items() if a}
def ds(A): return {(a,b-1):b*x for (a,b),x in A.items() if b}
Y={(1,0):F(1)}; S={(0,1):F(1)}; ONE={(0,0):F(1)}
def polys(c,e):
    W={(k,0):x for k,x in zip(ks,c) if x}
    q1=add(Y,S); q2=add(Y,S,-1)
    minus=add(add(mul(W,mul(add(ONE,Y),add(ONE,Y))),ONE,e),mul(mul(q1,q1),add(Y,S,-(1+p))),-1)
    plus=add(add(add({(0,3):p},mul(mul(q2,q2),add(Y,S,1+p))),mul(W,mul(add(ONE,Y,-1),add(ONE,Y,-1))),-1),ONE,e)
    return minus,plus
def ev(A,y,s,ab=False):
    py=[F(1)]
    for _ in range(max(a for a,b in A) if A else 0): py.append(py[-1]*y)
    ps=[F(1),s,s*s,s*s*s]
    return sum((abs(x) if ab else x)*py[a]*ps[b] for (a,b),x in A.items())
def nonneg(A,s0,s1,limit=6000):
    Ay,As=dy(A),ds(A); Ayy,Ays,Ass=dy(Ay),ds(Ay),ds(As)
    st=[(F(0),F(1),s0,s1)]; cnt=0
    while st:
        a,b,u,v=st.pop(); cnt+=1
        if cnt>limit: return False
        m,n=(a+b)/2,(u+v)/2; h,k=(b-a)/2,(v-u)/2; val=ev(A,m,n)
        if val<0: return False
        rem=ev(Ayy,b,v,True)*h*h/2+ev(Ays,b,v,True)*h*k+ev(Ass,b,v,True)*k*k/2
        if val-abs(ev(Ay,m,n))*h-abs(ev(As,m,n))*k-rem>=0: continue
        if h>=k: st+=[(a,m,u,v),(m,b,u,v)]
        else: st+=[(a,b,u,n),(a,b,n,v)]
    return True
if __name__=='__main__':
    E=F(6,10000); n=100; bad=[]
    def cell(s0,s1,depth=0):
        x=lp([float(s0),float(s0+s1)/2,float(s1)]); c=[F(int(v*2**22),2**22) for v in x[:-1]]
        if all(nonneg(A,s0,s1) for A in polys(c,E)): return 1
        if depth==3: bad.append((float(s0),x[-1])); return 0
        m=(s0+s1)/2; return cell(s0,m,depth+1)+cell(m,s1,depth+1)
    tot=sum(cell(F(i,n),F(i+1,n)) for i in range(n))
    print('certified sigma-cells',tot,'failed',bad,' => D_v >= -q*',float(E))
    # control: e=0 near sigma=0.05 must not certify
    x=lp([.05]); print('control e=0 at 0.05 certifies:',all(nonneg(A,F(1,20),F(1,20)) for A in polys([F(int(v*2**22),2**22) for v in x[:-1]],F(0))))
    raise SystemExit(1 if bad else 0)
