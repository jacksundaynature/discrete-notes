# Exact checks of Steps 1, 2 and 3(i), with diagnostics for triangle counts and common edges.
import random,itertools,sys
from fractions import Fraction as Fr
from collections import defaultdict
random.seed(5)
def rref_basis(A): # affine basis by greedy
    I=[];rows=[]
    for a in A:
        v=list(a)+[1]
        for r,c in rows:
            if v[c]:
                f=v[c]; v=[x-f*y for x,y in zip(v,r)]
        c=next((j for j,x in enumerate(v) if x),None)
        if c is None: continue
        f=v[c]; rows.append(([Fr(x)/f for x in v],c)); I.append(a)
    return I
add=lambda a,b:tuple(x+y for x,y in zip(a,b)); sub=lambda a,b:tuple(x-y for x,y in zip(a,b)); neg=lambda a:tuple(-x for x in a)
def check(A,name,show=True):
    A=[tuple(map(Fr,a)) for a in set(A)]; random.shuffle(A); I=rref_basis(A); sI=set(I); X=[a for a in A if a not in sI]; D=len(I);k=len(X);n=len(A)
    II={add(a,b) for a in I for b in I}; ID={sub(a,b) for a in I for b in I}
    S={add(a,b) for a in A for b in A}; DD={sub(a,b) for a in A for b in A}
    cl=defaultdict(list)
    for x in X:
        for i in I: cl[sub(x,i)].append(x)
    W=set(cl); b=k*D-len(W); nW={neg(w) for w in W}
    assert len(ID)==D*(D-1)+1 and len(II)==D*(D+1)//2 and len(W&ID)<=2*k
    Gset={frozenset((x,y)) for x,y in itertools.combinations(X,2) if add(x,y) in II}; al=len(Gset)
    assert len(W&nW)<=4*al+2*k
    F=set()
    for w,m in cl.items():
        assert len(set(m))==len(m)
        m=m[:];random.shuffle(m)
        for u,v in zip(m,m[1:]): e=frozenset((u,v)); assert e not in F; F.add(e)
    assert len(F)==b
    assert len(DD)>=D*(D-1)+1+2*k*D-2*b-4*al-6*k-0
    assert len(S)<=D*(D+1)//2+k*D+k*(k+1)//2-al
    N=defaultdict(set)
    for e in Gset:
        x,y=e;N[x].add(y);N[y].add(x)
    ggf=0;ggg=0
    for x in X:
        nx=sum(1 for u,v in itertools.combinations(N[x],2) if frozenset((u,v)) in F); assert nx<=2*len(N[x]); ggf+=nx
        ggg+=sum(1 for u,v in itertools.combinations(N[x],2) if frozenset((u,v)) in Gset)
    ov=len(F&Gset); q=(3*al+2*b)/(k*k) if k else 0
    if show: print(f"{name}: n={n} D={D} k={k} sum-diff={len(S)-len(DD)} alpha={al} b={b} overlap={ov} GGG={ggg//3} GGF={ggf} (3a+2b)/k^2={q:.3f} slack k^2-a-(3a+2b)={k*k-al-3*al-2*b}")
    return q,ggg/3/(k*k+1),ov/(k+1)
def e(i,N): return tuple(int(j==i) for j in range(N))
N=14;E=[e(i,N) for i in range(N)]
check(E+[sub(tuple([1]*N),x) for x in E],"symmetric I u (v-I)")
u=tuple([Fr(1,3)]*N)
check(E+[add(x,u) for x in E[:7]]+[sub(x,u) for x in E[7:]],"I u (I1+u) u (I2-u)")
check(E+[add(x,u) for x in E]+[sub(x,u) for x in E],"I u (I+u) u (I-u)")
h=tuple(Fr(int(j==0)-int(j==1),2) for j in range(N)); m=tuple(Fr(int(j<2),2) for j in range(N))
check(E+[m]+[add(x,h) for x in E[2:]]+[sub(x,h) for x in E[2:]],"midpoint triangles")
B=[(5,0),(7,0),(3,1),(-1,1),(-5,1)]
for d in (4,8,12):
    P={(3,)+(0,)*(d-1)}
    for i in range(1,d):
        for x,y in B: v=[x]+[0]*(d-1);v[i]=y;P|={tuple(v),neg(v)}
    check(P,"glued d=%d"%d)
mx=[0,0,0]
for t in range(400):
    N=random.randint(3,9);E=[e(i,N) for i in range(N)];A=list(E);tgt=random.randint(N+3,4*N)
    pool=[tuple([Fr(random.randint(-1,1),random.choice((1,2)))]*N) for _ in range(2)]
    while len(A)<tgt:
        c=random.random();a,b1,c1=(random.choice(A) for _ in range(3))
        z=sub(add(a,b1),c1) if c<.5 else add(a,random.choice(pool)) if c<.7 else sub(random.choice(pool),a) if c<.85 else tuple(x/2 for x in add(a,b1))
        if z not in A:A.append(z)
    r=check(A,"rnd",False);mx=[max(x,y) for x,y in zip(mx,r)]
print("400 structured random sets: all assertions passed; max of (3a+2b)/k^2, GGG/k^2, overlap/k:",[round(float(x),3) for x in mx])
