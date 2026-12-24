# Section 9: packets, Lemma 9, Lemma 10, the rounds; each statement tested on the orbit itself
from collections import Counter
from math import gcd
from core import show
C=Counter()
def ck(k,v):
    C[k,bool(v)]+=1
def orbit(N,D,I,y):
    p=[0]+[N]*(D-1); g=lambda p,v:p[v%D]+N*(v//D); P=[];B=[];X=[]
    while 1:
        d=[g(p,v)-g(p,v-y)-I for v in range(D)]; b=[min(max(z,0),1) for z in d]; c=[z-w for z,w in zip(d,b)]
        P.append(p);B.append(b);X.append(c)
        if not any(c): return P,B,X
        p=[p[v]-c[v] for v in range(D)]
def check(N,D,I,y,wrong=0):
    P,B,X=orbit(N,D,I,y); T=len(P)-1; at=lambda A,t:A[min(t,T)]
    binf=B[T];pinf=P[T]; bad=0
    # last arrival formula
    for v in range(D):
        s=max([t for t in range(1,T+1) if X[t-1][(v-y)%D]!=0],default=0)
        ck('Lemma 9 (cells)',(pinf[v]-(s+1)*(I+binf[v]))%N==0)
    q=N*y-I*D
    if q in(0,D):
        g=gcd(N,I+(q==D)); ck('equality rows: phi = 0 mod g',all(z%g==0 for z in pinf)); return
    # rounds. J packets started in v in[1,y], O packets the rest; alive sets as starting places
    J=[v for v in range(1,y+1)];O=[v for v in range(y+1,D+1)]; tau=0;PP=N-I-1;Q=I;lj=lo=1;yy,DD=y,D;end=None
    def pos(v,t): return (v+t*y)%D
    def state_ok(t,JJ,OO,PP,Qs,lj,lo):
        # residuals, types of cells behind each alive packet
        b=at(B,t);c=at(X,t); ok=all(c[pos(v,t)]==PP for v in JJ) and all(c[pos(v,t)]==-Qs for v in OO)
        S={pos(v,t):1 for v in JJ};S.update({pos(v,t):0 for v in OO})
        for z,ty in S.items():
            l=lj if ty else lo
            ok&=all(b[(z-i*y)%D]==ty for i in range(l)) and all((z-i*y)%D not in S for i in range(1,l)) and (z-l*y)%D in S
        return ok
    while 1:
        ck('state S: (i)-(iii)',state_ok(tau,J,O,PP,Q,lj,lo)); C['rounds']+=1
        ck('state S: numbers in (iv)',(len(J),len(J)+len(O))==(yy,DD))
        if PP==0: end=('J',tau);break
        if Q==0: end=('O',tau);break
        if len(J)<=len(O):
            if PP<Q+lo: end=('J',tau+PP);break
            if len(J)==len(O): end=('O',tau+Q);break
            # remove the O next behind each J
            Jp={pos(v,tau) for v in J}; O=[v for v in O if (pos(v,tau)+lj*y)%D not in Jp]
            tau+=Q+lo;PP-=Q+lo;lj+=lo;DD-=yy
        else:
            if Q<PP+lj: end=('O',tau+Q);break
            Op={pos(v,tau) for v in O}; J=[v for v in J if (pos(v,tau)+lo*y)%D not in Op]
            tau+=PP+lj;Q-=PP+lj;lo+=lj;yy,DD=2*yy-DD,yy
    ty,t1=end; S=J if ty=='J' else O; beta=1 if ty=='J' else 0; b=at(B,t1);c=at(X,t1)
    ck('end (1): no packet of this type left',not any((z>0) if beta else (z<0) for z in c))
    cut=lambda b:{v for v in range(D) if b[v]==beta and b[(v+y)%D]!=beta}
    ck('end (2): changes only at places of the packets',cut(b)<={pos(v,t1) for v in S})
    ck('end (3): final changes among them, nonempty',cut(binf)<=cut(b) and cut(binf))
    ck('Lemma 10: common value (t1+1)(I+beta)',all((pinf[v]-(t1+1)*(I+beta))%N==0 for v in cut(binf)))
    ck('control: other type also in one column',len({pinf[v]%N for v in range(D) if binf[v]!=beta and binf[(v+y)%D]==beta})==1)
    ck('control: column (t1+2)(I+beta)',all((pinf[v]-(t1+2)*(I+beta))%N==0 for v in cut(binf)))
if __name__=="__main__":
    for N in range(1,17):
        for D in range(1,29):
            for I in range(N):
                for y in range(0,D+1):
                    if I*D<=N*y<=(I+1)*D: check(N,D,I,y)
    show(C)
