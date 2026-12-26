"""Theorem 2 check. GF(2^k) with own arithmetic (no field.py/gf.h). Builds the 3q/2 set and counts right triangles
(three non-collinear points, standard dot product) from the definition. Controls: a wrong kappa, and one extra point."""
import itertools
MOD={3:0b1011,4:0b10011,5:0b100101,6:0b1000011}
def run(k):
    q=1<<k
    def mul(a,b):
        r=0
        while b:
            if b&1: r^=a
            b>>=1; a<<=1
            if a>>k: a^=MOD[k]
        return r
    M=[[mul(a,b) for b in range(q)] for a in range(q)]
    assert all(sorted(M[a])==list(range(q)) for a in range(1,q))
    def tr(x):
        s=0
        for _ in range(k): s^=x; x=M[x][x]
        assert s in(0,1); return s
    def bad(E):  # vertex X: other points by direction; brute force over all triples
        c=0
        for X in E:
            V=[(Y[0]^X[0],Y[1]^X[1]) for Y in E if Y!=X]
            for (a,b),(d,e) in itertools.combinations(V,2):
                if M[a][d]^M[b][e]==0 and M[a][e]^M[b][d]!=0: c+=1
        return c
    def build(ka,cols):
        a,b,c=cols; E=[]
        for x,o in ((a,b^c),(b,a^c),(c,a^b)):
            E+=[(y^x,y) for y in range(q) if tr(M[M[ka][o]][y])==0]   # point y(1,1)+x(1,0)
        return E
    t=2; good=[ka for ka in range(1,q) if tr(ka)==0 and tr(M[ka][t])==1 and tr(M[ka][M[t][t]])==0]
    E=build(good[0],(0,1,t)); wrong=next(ka for ka in range(1,q) if ka not in good)
    ext=min(bad(E+[P]) for P in itertools.product(range(q),repeat=2) if P not in set(E)) if k<=4 else None
    print(q,'size',len(set(E)),'right triangles',bad(E),'| control wrong kappa',bad(build(wrong,(0,1,t))),'| control min after adding any point',ext)
for k in (3,4,5,6): run(k)
