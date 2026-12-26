"""Theorem 3 check: E={(t, c t^(p^j))} for q=p^m, form x x'+ d y y'. Own field arithmetic (any k), brute force.
Prints for every class the pairs (j,c) giving a right-angle-free graph, checks the criterion, and runs controls."""
import itertools,sys
def field(p,m):
    q=p**m
    dig=lambda a:[a//p**i%p for i in range(m)]
    A=[[sum(((x+y)%p)*p**i for i,(x,y) in enumerate(zip(dig(a),dig(b)))) for b in range(q)] for a in range(q)]
    for f in range(q):
        F=dig(f)
        def mul(a,b):
            r=[0]*(2*m-1);x=dig(a);y=dig(b)
            for i in range(m):
                for j in range(m): r[i+j]+=x[i]*y[j]
            for i in range(2*m-2,m-1,-1):
                for j in range(m): r[i-m+j]-=r[i]*F[j]
                r[i]=0
            return sum((r[i]%p)*p**i for i in range(m))
        M=[[mul(a,b) for b in range(q)] for a in range(q)]
        if all(0 not in M[a][1:] for a in range(1,q)): return q,A,M
def run(p,m):
    q,A,M=field(p,m)
    neg=[A[a].index(0) for a in range(q)]
    def pw(a,e):
        r=1
        while e:
            if e&1:r=M[r][a]
            a=M[a][a];e>>=1
        return r
    sq={M[a][a] for a in range(1,q)}
    classes={'std':1}
    if p>2: classes['other']=next(d for d in range(1,q) if (neg[d] in sq)!=(neg[1] in sq))
    def free(E,d):
        for X in E:
            V=[(A[Y[0]][neg[X[0]]],A[Y[1]][neg[X[1]]]) for Y in E if Y!=X]
            for (a,b),(e,f) in itertools.combinations(V,2):
                if A[M[a][e]][M[d][M[b][f]]]==0: return False
        return True
    for name,d in classes.items():
        ell= p>2 and neg[d] not in sq
        from math import gcd
        good=[];bad=0
        cs=range(1,q) if q<=32 else [1,2,3,5,7]
        for j in range(1,m):
            g=p**gcd(j,m)-1; G={pw(a,g) for a in range(1,q)}
            for c in cs:
                E=[(t,M[c][pw(t,p**j)]) for t in range(q)]
                dc=neg[M[d][M[c][c]]]; pred=M[dc].index(1) not in G
                got=free(E,d); assert got==pred,(p,m,j,c)
                col=len({M[y][M[x].index(1)] for x,y in E if x})==1
                assert not col
                if got: good.append((j,c))
                else: bad+=1
        print(f"q={q} {name} {'elliptic' if ell else 'hyperbolic' if p>2 else 'char2'}: right-angle-free noncollinear graphs {len(good)}, graphs with right angles {bad}, first {good[:1]}",flush=True)
if __name__=="__main__":
    for p,m in [(2,2),(2,3),(2,4),(2,5),(3,2),(3,3),(5,2),(7,2),(3,4),(2,6)]: run(p,m)
