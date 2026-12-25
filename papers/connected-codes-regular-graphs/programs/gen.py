import random
from codes import *
def randreg(n,d,rng):
    """random simple d-regular graph by the pairing model with switches"""
    while True:
        p=[v for v in range(n) for _ in range(d)];rng.shuffle(p);E=[(p[i],p[i+1]) for i in range(0,len(p),2)]
        for _ in range(400):
            c={};bad=[]
            for i,(u,v) in enumerate(E):
                k=(min(u,v),max(u,v))
                if u==v or k in c:bad.append(i)
                c[k]=1
            if not bad:
                N=[0]*n
                for u,v in E:N[u]|=1<<v;N[v]|=1<<u
                return N
            i=bad[0];j=rng.randrange(len(E))
            if i!=j:(u,v),(x,y)=E[i],E[j];E[i],E[j]=(u,y),(x,v)
def connreg(n,d,rng):
    while True:
        N=randreg(n,d,rng)
        if len(comps(N))==1:return N
def bridged(n1,n2,d,rng):
    """d odd: two pieces joined by a bridge"""
    def piece(n):
        while True:
            N=connreg(n,d,rng);u=rng.randrange(n);v=rng.choice(list(bits(N[u])))
            # subdivide uv by a new vertex and give it d-2 further... only for d=3
            N=change(N,[(u,v)],[])+[0];N[u]|=1<<n;N[v]|=1<<n;N[n]=1<<u|1<<v
            return N
    A,B=piece(n1),piece(n2);return change(union(A,B),[],[(n1,n1+1+n2)])
def union(A,B):return list(A)+[x<<len(A) for x in B]
