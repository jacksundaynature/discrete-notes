"""Integer tests using common denominators for Taylor coefficients."""
from fractions import Fraction as Q
from itertools import product

def multiply(a,b):
    v=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            v[i+j]+=x*y
    return v

def power(a,n):
    v=[1]
    for _ in range(n):
        v=multiply(v,a)
    return v

def expansion(num,den,n):
    out=[]
    for i in range(n+1):
        v=num[i] if i<len(num) else 0
        for j in range(1,min(i,len(den)-1)+1):
            v-=den[j]*out[i-j]
        q,rem=divmod(v,den[0])
        if rem:
            raise ArithmeticError('nonintegral')
        out.append(q)
    return out

def check(m,u,a,b,c,d,s,t,xi,N):
    # P=(1+a z/b)/(1-a z/b), psi=(s/t) z (c+d z)/(d+c z).
    # Substitute z=b*d*t*x to make the recurrences integral.
    L=b*d*t
    A=a*d*t
    H=c*b*t
    K=s*b*d
    dil=[1,H-K*c//d,-K*L]
    base=multiply(power([1,A],m),[1,H])
    bottom=multiply(power([1,-A],m),dil)
    actual=expansion(power(base,u),power(multiply(bottom,[1,0,-xi*L*L]),u),N)
    peak=expansion(power([1,L],(m-1)*u),power(multiply(power([1,-L],m+1),[1,-K]),u),N)
    gap=0
    for x,y in zip(actual,peak):
        gap=gap*L*L+y*y-x*x
        if gap<0:
            raise ValueError("negative prefix")
    if a==b and c==d and xi==1 and actual!=peak:
        raise ValueError("lost equality")
    return gap==0

count=ties=0
for m,u,(a,b),(c,d),(s,t),xi in product((1,2),(1,2,3,4),[(-1,1),(1,3),(1,1)],
                                         [(-1,1),(-1,2),(0,1),(2,3),(1,1)],
                                         [(0,1),(1,4),(4,5),(9,10)],[-1,1]):
    ties+=check(m,u,a,b,c,d,s,t,xi,36)
    count+=1
print('prefix tests through degree 36:',count,'terminal ties:',ties)

def energies(x):
    return [sum(t*t for t in x[:i+1]) for i in range(len(x))]
# The polynomial has zero coefficients above degree two.
v=[Q(17,25),Q(31,25),Q(1)]+[Q(0)]*34
b=[Q(1)]*len(v)
inputs=energies(v)
if inputs != [Q(289,625),2]+[3]*35:
    raise ValueError('incorrect polynomial prefixes')
if not all(a<=z for a,z in zip(inputs,energies(b))):
    raise ValueError('bad input')
print('polynomial input squared sums through degree 36:',inputs[0],inputs[1],inputs[2],'(constant from degree 2)')
def divided(x):
    out=[]
    for coefficient in x:
        out.append(coefficient+(out[-1]/10 if out else 0))
    return out
gap=energies(divided(v))[2]-energies(divided(b))[2]
if gap!=Q(7713,781250):
    raise ValueError('control')
print('rejected unrestricted prefix inequality, excess:',gap)
# A subordinated function need not have geometric coefficient bounds.
k=Q(1,3)
if k<=k*k:
    raise ValueError('subordination control')
print('rejected coefficient domination for psi=k*z^2 at degree 2:',k,'>',k*k)
