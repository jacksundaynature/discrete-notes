"""Independent small finite-field arithmetic (written separately from gf.h): GF(p^k) as polynomials over F_p
modulo a monic irreducible found by brute force (irreducibility checked by root-freeness for k<=3)."""
import itertools
class GF:
    def __init__(self,q):
        p=next(d for d in range(2,q+1) if q%d==0); k=0;t=q
        while t>1: t//=p;k+=1
        assert p**k==q, "q must be a prime power"
        self.p,self.k,self.q=p,k,q
        self.mod=None
        if k>1:
            for coeffs in itertools.product(range(p),repeat=k):   # x^k + c_{k-1}x^{k-1}+...+c_0
                if all(sum(c*pow(a,i,p) for i,c in enumerate(coeffs))+pow(a,k,p) not in [0] and (sum(c*pow(a,i,p) for i,c in enumerate(coeffs))+pow(a,k,p))%p!=0 for a in range(p)):
                    self.mod=list(coeffs);break
            assert k<=3
        self.els=list(itertools.product(range(p),repeat=k))  # tuples (a_0..a_{k-1})
        self.zero=tuple([0]*k); self.one=tuple([1]+[0]*(k-1))
    def add(self,a,b): return tuple((x+y)%self.p for x,y in zip(a,b))
    def neg(self,a): return tuple((-x)%self.p for x in a)
    def sub(self,a,b): return self.add(a,self.neg(b))
    def mul(self,a,b):
        p,k=self.p,self.k; m=[0]*(2*k-1)
        for i,x in enumerate(a):
            if x:
                for j,y in enumerate(b): m[i+j]=(m[i+j]+x*y)%p
        for i in range(2*k-2,k-1,-1):
            c=m[i]
            if c:
                m[i]=0
                for j in range(k): m[i-k+j]=(m[i-k+j]-c*self.mod[j])%p
        return tuple(m[:k])
    def is_square(self,a):
        return any(self.mul(x,x)==a for x in self.els)
