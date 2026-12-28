from fractions import Fraction as F
from math import factorial, comb, prod, isqrt


def radical_weight(n):
    return prod(p-1 for p in range(2,n+1) if n%p == 0
                and all(p%k for k in range(2,isqrt(p)+1)))


def bounds():
    for e,B in [(1,40),(2,20)]:
        A = {n: radical_weight(n) for n in range(2,B+1)}
        tail = F(1,e*B**e)
        raw = tail + sum(F(a,n**(e+2)) for n,a in A.items())
        kernel = tail + sum(F(a*n**(2-e),(1+n*n)**2) for n,a in A.items())
        minus = tail + sum(F((1 if e==1 and a==n-1 else a)*n**(2-e),
                             (1+n*n)**2) for n,a in A.items())
        assert raw < (F(3,8) if e==1 else F(1,8))
        assert kernel < F(3,10) and minus < F(1,5)
        print("parity",e,"upper thousandths",*[int(1000*x)+1 for x in (raw,kernel,minus)])
    for r,den in [(2,20),(3,100),(4,0),(5,1000)]:
        assert F(1,2*4**r)+F(17,972*9**(r-2)) < (F(1,den) if den else F(3,1000))
    for a,b,c in [(F(82,100),1,1),(F(94,100),F(21,20),F(101,100)),
                  (F(7,8),F(33,32),F(129,128))]:
        assert a*(9*997*F(99,100000)-5*b*F(1001,1000)) > 3*b*c*c
        assert 3*a*F(99,100)>2*b*b
    for d in range(5,1000):
        assert F(1,5*d*(d+2))>F(17,4**(d+1))
        if d>=7:
            assert F(4,4**d)<F(1,10*d*(d+1))
    for q in range(3,2001):
        h=(2*q-1).bit_length()
        L=2**20*q*q*h*h
        S,T=256*q*h,128*L*h
        assert L*L==32*q*S*T and 2*q*L*3**(10*h)<8**(10*h) and T*3**(11*h)<8**(11*h)
        assert T>=384*L
        assert F(17*h,S)+F(16*44*4,7*3*128*h)<F(2,5)
    print("constant and parameter checks passed")


def split():
    for c in [[0,1,-2,3,0,1],[0,2,1,-1,4,-2,3],[0,1,0,-1]]:
        a=[sum(F(c[m],m**(2*r)) for m in range(1,len(c))) for r in range(35)]
        for t in (F(1,4),F(3,7),F(1),F(7,3)):
            for d in range(1,35):
                value=sum(a[i]*a[d-i]*(-t)**i for i in range(d+1))
                derivative=sum(i*a[i]*a[d-i]*(-t)**(i-1) for i in range(1,d+1))
                total=slope=F(0)
                for k in range(1,len(c)):
                    for m in range(1,len(c)):
                        w=F(k*k,m*m)
                        weight=F(c[m]*c[k],k**(2*d))
                        total+=weight*(1/(1+w*t)+(-t)**d*t/(t+w))
                        slope+=weight*(w/(1+t*w)**2-(-t)**d*(d/(t+w)+w/(t+w)**2))
                assert total==value and slope==derivative
    print("finite splitting and derivative: 408 pairs passed")


def char_table(D):
    f=abs(D)
    # Build prime values by Euler's criterion, then use multiplicativity.
    values=[1]*f
    prime=bytearray([1])*f
    values[0]=0
    values[1]=1
    for p in range(2,f):
        if not prime[p]:
            continue
        if p==2:
            v=0 if D%2==0 else 1 if D%8 in (1,7) else -1
        else:
            v=pow(D,(p-1)//2,p)
            if v==p-1:
                v=-1
        assert v in (-1,0,1)
        prime[2*p:f:p]=bytes((f-1)//p-1)
        power=p
        while power<f:
            for m in range(power,f,power):
                values[m]*=v
            power*=p
    assert sum(values)==0 and values[-1]==(1 if D>0 else -1)
    return values


def coefficients(chi,T,d):
    f=len(chi)
    e=1 if chi[-1]<0 else 2
    top=2*d+e
    sums=[0]*(top+1)
    for x,v in enumerate(chi):
        if not v: continue
        term=v
        for j in range(top+1):
            sums[j]+=term
            term*=x
    # Divide the exponential generating functions recursively.
    bern=[F(0)]
    for j in range(1,top+1):
        bern.append((F(sums[j],factorial(j))-
                     sum(bern[i]*F(f**(j+1-i),factorial(j+1-i))
                         for i in range(j)))/f)
    return [abs(bern[j]*prod(1-chi[p%f]*p**(j-1) for p in T))
            for j in range(e,top+1,2)]


def test(a,d):
    return sum((-1)**i * (1 if d%2==0 else -i)*a[i]*a[d-i] for i in range(d+1))


def enclosure(chi,T,B):
    f=len(chi)
    e=1 if chi[-1]<0 else 2
    scale=10**26
    def atan(q):
        return sum(F((-1)**i,(2*i+1)*q**(2*i+1)) for i in range(31))
    pi=16*atan(5)-4*atan(239)
    P=pi*scale//1
    assert F(P,scale)<pi-F(16,63*5**63) and pi+F(4,63*239**63)<F(P+1,scale)
    root=isqrt(f*scale**2)
    a0=coefficients(chi,T,0)[0]
    lo=a0*(2*P)**e/(2*(root+1)*(scale*f*prod(T))**(e-1))
    hi=a0*(2*(P+1))**e/(2*root*(scale*f*prod(T))**(e-1))
    x=y=0
    for m in range(2,B+1):
        b=chi[m%f]*prod(1-p for p in T if m%p==0)
        x+=b*(scale//(m**e*(m*m+1)))
        y+=b*((2*scale*m**(2-e))//(m*m+1)**2)
    err=F(1,e*B**e) if T else F(1,2*B*B)
    return (lo-F(1,2)-F(x+B,scale)-err,hi-F(1,2)-F(x-B,scale)+err,
            F(1,2)+F(y-B,scale)-2*err,F(1,2)+F(y+B,scale)+2*err)


def examples():
    rejected=0
    for D,T,k in [(-163,[],3),(-163,[2],13),(89,[2,5,11,17],37),
                  (-892747,[],7),(-899563,[],41129),(-117723,[],0),(-929467,[],0)]:
        chi=char_table(D)
        B=4096 if T else 300000
        l,u,j,v=enclosure(chi,T,B)
        print(D,T,"I,J outward at scale 10^12",l*10**12//1,-((-u)*10**12//1),
              j*10**12//1,-((-v)*10**12//1))
        if not k:
            assert l>0
            if D==-117723:
                assert F(5883123,10**12)<l<u<F(5883145,10**12)
            else: assert l>F(5884,10**9)
            continue
        a=coefficients(chi,T,8)
        print("even signs",[(test(a,d)>0)-(test(a,d)<0) for d in (2,4,6,8)])
        assert u<0
        if D==-163 and not T:
            assert test(a,2)<0 and test(a,3)<0
            assert a[0]==1
            rejected+=int(test(a,2)<0)
        if D==-892747:
            assert 5*u+v<0 and test(a,5)>0 and test(a,7)<0
            rejected+=int((5*u+v>0)!=(test(a,5)>0))
            print("degree 5 derivative scaled floor",10**12*test(a,5)//(a[0]*a[5]))
        if D==-899563:
            floors=[10**12*test(a,d)//(a[0]*a[d]) for d in (2,4,6,8)]
            assert floors==[19779501241,1087573364,30581333,-34386919]
            print("even scaled floors",*floors)
            for bad in (41127,41131):
                rejected+=int(bad*l+j>F(4*bad,4**bad) or
                              (bad-2)*u+v<-F(4*(bad-2),4**(bad-2)))
        if k>=11:
            assert (k-2)*l+j>F(4*(k-2),4**(k-2)) and k*u+v<-F(4*k,4**k)
            print("certified transition",k,"least index",k-1+(1 if D<0 else 2))
        if T:
            print("a0,a1,E2 numerator before normalization",a[0],a[1],test(a,2))
            assert test(a,2)<0 and test(a,4)<0
            if D>0:
                print("degree 4",test(a,4))
                assert 35*l+j>F(94,10000) and 37*u+v<-F(117,10000)
            else:
                rejected+=int(a[0]!=coefficients(chi,[],0)[0])
                assert 11*l+j>F(36,10000) and 13*u+v<-F(48,10000)
    assert rejected==5
    print("rejected: quartet omitted at 163, linear sign at 5, two shifted records, missing factor at 2")


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("assertions must be enabled")
    bounds()
    split()
    examples()
