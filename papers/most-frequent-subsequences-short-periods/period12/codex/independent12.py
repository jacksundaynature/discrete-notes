"""Independent exact verification; no supplied Python module is imported.

Eigenvectors come from polynomial adjugates, checked modulo the quintic.
All interval operations are outward rounded integer operations.
"""
from fractions import Fraction
from pathlib import Path
from math import comb
import json
import copy
import itertools

HERE=Path(__file__).resolve().parent
SOURCE=HERE.parent/'cert12.json'
W='000100111011'
CYCLES=('00011','00111')
F=[-1,161,1748,12964,-185,1]
BITS=300
UNIT=1<<BITS

def trim(a):
    while len(a)>1 and not a[-1]: a.pop()
    return a

def padd(a,b):
    c=[0]*max(len(a),len(b))
    for i,x in enumerate(a):c[i]+=x
    for i,x in enumerate(b):c[i]+=x
    return trim(c)

def pmul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    return trim(c)

def modf(a):
    a=a[:]
    while len(a)>=len(F):
        q=a[-1]; d=len(a)-len(F)
        for j,x in enumerate(F):a[d+j]-=q*x
        trim(a)
    return a

def pvalue(a,t):
    z=0
    for x in reversed(a):z=z*t+x
    return z

def polynomial_action(w,letter,z,left=False):
    p=len(w); out=[[0] for _ in w]
    for r in range(p):
        if w[r]!=letter:continue
        for s in range(p):
            d=int(r<=s)
            if left:out[s]=padd(out[s],[0]*d+z[r])
            else:out[r]=padd(out[r],[0]*d+z[s])
    return out

def transfer_coefficient(w,u,m,cut=0):
    p=len(w)
    z=[[int(r==(cut-1)%p)] for r in range(p)]
    for a in u:z=polynomial_action(w,a,z)
    num=[0]
    for r in range(p):num=padd(num,[0]*int(cut>0 and r>=cut)+z[r])
    L=len(u)
    return sum(x*comb(m-i+L,L) for i,x in enumerate(num) if i<=m)

class Interval:
    __slots__=('lo','hi')
    def __init__(self,lo,hi=None):
        self.lo=lo; self.hi=lo if hi is None else hi
        assert self.lo<=self.hi
    @classmethod
    def rational(cls,n,d=1):
        assert d>0
        return cls(n*UNIT//d,-((-n*UNIT)//d))
    def __add__(self,o):
        if isinstance(o,int):o=Interval.rational(o)
        return Interval(self.lo+o.lo,self.hi+o.hi)
    __radd__=__add__
    def __neg__(self):return Interval(-self.hi,-self.lo)
    def __sub__(self,o):return self+-o
    def __mul__(self,o):
        if isinstance(o,int):o=Interval.rational(o)
        vals=[a*b for a in (self.lo,self.hi) for b in (o.lo,o.hi)]
        return Interval(min(vals)//UNIT,-((-max(vals))//UNIT))
    __rmul__=__mul__
    def __truediv__(self,o):
        if isinstance(o,int):o=Interval.rational(o)
        assert o.lo>0
        lows=[a*UNIT//b for a in (self.lo,self.hi) for b in (o.lo,o.hi)]
        highs=[-((-a*UNIT)//b) for a in (self.lo,self.hi) for b in (o.lo,o.hi)]
        return Interval(min(lows),max(highs))

ZERO=Interval(0)
ONE=Interval(UNIT)

def inner(a,b):return sum((x*y for x,y in zip(a,b)),ZERO)
def scaled(a,z):return [a*x for x in z]
def action(t,a,z,left=False):
    # Reconstructed directly from A_a[r,s] in PAPER2 (1).
    out=[ZERO for _ in W]
    for r in range(len(W)):
        if W[r]!=a:continue
        for s in range(len(W)):
            x=(t if r<=s else ONE)/(ONE-t)
            if left:out[s]=out[s]+z[r]*x
            else:out[r]=out[r]+x*z[s]
    return out

def word(t,u,z,left=False):
    for a in u[::-1] if left else u:z=action(t,a,z,left)
    return z

def spectral_data():
    # On [58/10000,59/10000], F' >= 161-740*(59/10000)^3 > 160.
    lo=Fraction(58,10000); hi=Fraction(59,10000)
    assert pvalue(F,lo)<0<pvalue(F,hi)
    assert 161-740*hi**3>160
    while hi-lo>Fraction(1,1<<240):
        mid=(lo+hi)/2
        if pvalue(F,mid)<0:lo=mid
        else:hi=mid
    T=Interval(Interval.rational(lo.numerator,lo.denominator).lo,
               Interval.rational(hi.numerator,hi.denominator).hi)
    data=json.loads((HERE/'spectral_polynomials.json').read_text())
    ys=[]; ls=[]
    for j,item in enumerate(data):
        assert item['word']==CYCLES[j]
        ypoly=item['right']; lpoly=item['left']
        for polys,left in [(ypoly,False),(lpoly,True)]:
            z=polys
            for a in CYCLES[j][::-1] if left else CYCLES[j]:
                z=polynomial_action(W,a,z,left)
            denominator=[1,-5,10,-10,5,-1]
            for a,b in zip(z,polys):
                diff=padd(a,[-x for x in pmul(denominator,b)])
                assert modf(diff)==[0], 'polynomial eigenvector identity'
        y=[pvalue(a,T) for a in ypoly]
        l=[pvalue(a,T) for a in lpoly]
        assert all(x.lo>0 if W[r]=='1' else x.lo==x.hi==0 for r,x in enumerate(y))
        assert all(x.lo>0 for x in l)
        y=scaled(ONE/sum(y,ZERO),y)
        l=scaled(ONE/inner(l,y),l)
        ys.append(y);ls.append(l)
    return T,ys,ls,lo,hi

class Rejected(Exception):pass

def require(condition,message):
    if not condition:raise Rejected(message)

def upper_ratio(a,b):
    assert b.lo>0
    return Fraction(a.hi,b.lo)

def upward_decimal(q,places=8):
    scale=10**places
    v=-((-q.numerator*scale)//q.denominator)
    return str(v//scale)+'.'+str(v%scale).zfill(places)

def run_checks(broken=False,verbose=False):
    cert=json.loads(SOURCE.read_text(),parse_float=str)
    # The approximate root seed is deliberately ignored.
    if broken:cert['certs'][0]['comb'][0][2]=[]
    T,Y,L,lo,hi=spectral_data()
    if verbose:
        print('Root bracket width < 2^-240; eigenvector identities modulo F: PASS',flush=True)
    bounds={}
    def save(key,value):bounds[key]=min(bounds.get(key,value),value)
    def E(k):return [ONE if r==(k-1)%12 else ZERO for r in range(12)]
    def B(k):return [T if k and r>=k else ONE for r in range(12)]
    edge_total=0
    max_coefficient=0
    try:
        for ci,c in enumerate(cert['certs']):
            side=c['side'];left=side=='L';s=Interval.rational(c['scale'],10**9)
            states=[];free=set()
            for j,v in enumerate(CYCLES):
                z=(L if left else Y)[j]
                if j:z=scaled(s,z)
                letters=v[::-1] if left else v
                for a in letters:
                    free.add((len(states),int(a)))
                    states.append(z)
                    z=action(T,a,z,left)
            states.extend([[Interval.rational(x,1<<50) for x in v] for v in c['extra']])
            require(all(x.lo>=0 for z in states for x in z),'nonnegative vertices')
            require(all(sum(z[r].lo for z in states)>0 for r in range(12)),'positive spanning sum')
            pending={(i,a) for i in range(len(states)) for a in (0,1)}-free
            theta=0
            for i,a,terms in c['comb']:
                require((i,a) in pending,'edge coverage')
                pending.remove((i,a))
                require(all(isinstance(n,int) and n>=0 and 0<=j<len(states) for j,n in terms),'valid coefficients')
                total=sum(n for j,n in terms)
                require(total<(1<<50),'strict contraction')
                theta=max(theta,total)
                lhs=action(T,str(a),states[i],left)
                rhs=[sum((Interval.rational(n,1<<50)*states[j][r] for j,n in terms),ZERO) for r in range(12)]
                require(all(x.hi<=y.lo for x,y in zip(lhs,rhs)),'noncycle domination')
            require(not pending,'edge coverage')
            edge_total+=len(c['comb']);max_coefficient=max(max_coefficient,theta)
            max_eval=lambda f:max(inner(f,z).hi for z in states)
            for k in range(12):
                b=max_eval(E(k) if left else B(k))
                save(('A' if left else 'B',0,k),b)
                save(('A' if left else 'B',1,k),(Interval(b)/s).hi)
            if left:
                save(('G',1,0),max_eval(Y[1]))
                save(('G',0,1),(Interval(max_eval(Y[0]))/s).hi)
            else:
                save(('G',0,1),max_eval(L[1]))
                save(('G',1,0),(Interval(max_eval(L[0]))/s).hi)
            if verbose:print('Certificate',ci,side,'vertices',len(states),'contracting edges',len(c['comb']),
                'max sum',str(Fraction(theta,1<<50)),flush=True)
        rows=[]
        for k,endwords in enumerate(cert['words']):
            lowa=[inner(L[j],word(T,endwords[j],E(k))) for j in range(2)]
            lowb=[inner(B(k),word(T,endwords[j+2],Y[j])) for j in range(2)]
            winners=[]
            for j in range(2):
                i=1-j
                lhs=[Interval(bounds['A',i,k])*Interval(bounds['B',i,k]),
                     Interval(bounds['A',i,k])*Interval(bounds['G',i,j]),
                     Interval(bounds['G',j,i])*Interval(bounds['B',i,k])]
                rhs=[lowa[j]*lowb[j],lowa[j],lowb[j]]
                ratios=[upper_ratio(a,b) for a,b in zip(lhs,rhs)]
                if all(q<1 for q in ratios):winners.append((j,ratios))
            require(len(winners)==1,'strict dominant cycle')
            j,ratios=winners[0]
            rows.append((k,j,ratios))
            if verbose:print('Rotation',k,'dominant',CYCLES[j],*[upward_decimal(q) for q in ratios],flush=True)
        worst=max(q for k,j,ratios in rows for q in ratios)
        if verbose:
            print('All 36 ratios <',upward_decimal(worst),flush=True)
            print('All 36 ratios < 99141/100000:',worst<Fraction(99141,100000),flush=True)
        return {'accepted':True,'rows':rows,'worst':worst,'edges':edge_total,'theta':Fraction(max_coefficient,1<<50)}
    except Rejected as e:
        if verbose:print('REJECTED:',str(e),flush=True)
        return {'accepted':False,'reason':str(e)}

def check_small():
    count=0
    for k in range(12):
        w=W[k:]+W[:k]
        for n in range(6):
            for chars in itertools.product('01',repeat=n):
                u=''.join(chars)
                for m in range(5):
                    dp=[1]+[0]*len(u)
                    for a in w*m:
                        for j in range(len(u)-1,-1,-1):
                            if u[j]==a:dp[j+1]+=dp[j]
                    assert dp[-1]==transfer_coefficient(w,u,m)
                    assert dp[-1]==transfer_coefficient(W,u,m,cut=k)
                    count+=1
    print('Direct DP / direct transfer / rotated endpoints:',count,'cases PASS',flush=True)

if __name__=='__main__':
    check_small()
    ans=run_checks(verbose=True)
    assert ans['accepted']
    bad=run_checks(broken=True,verbose=True)
    assert not bad['accepted'] and bad['reason']=='noncycle domination'
    print('Independent zero-combination control: REJECTED',flush=True)
