# Checks the three defining conditions for explicit graphs. Independence: rank of the rigidity matrix at one integer placement modulo a prime.
# Full rank there proves generic independence; dependence of E+f follows from the edge count.  Isomorphism: own canonical form.
import random,itertools,sys
from math import comb
P=(1<<61)-1
def rank(E,d,n,seed=7):
    rnd=random.Random(seed);pos=[[rnd.randrange(10**6) for _ in range(d)] for _ in range(n)];piv={}
    for a,b in E:
        r={}
        for i in range(d):
            x=(pos[a][i]-pos[b][i])%P
            if x:r[a*d+i]=x;r[b*d+i]=P-x
        while r:
            c=min(r)
            if c not in piv:
                iv=pow(r[c],P-2,P);piv[c]={k:v*iv%P for k,v in r.items()};break
            f=r[c]
            for k,v in piv[c].items():
                y=(r.get(k,0)-f*v)%P
                if y:r[k]=y
                else:r.pop(k,None)
    return len(piv)
def iso(E,F,n):
    A=[[0]*n for _ in range(n)];B=[[0]*n for _ in range(n)]
    for a,b in E:A[a][b]=A[b][a]=1
    for a,b in F:B[a][b]=B[b][a]=1
    inv=lambda M:[(sum(M[v]),tuple(sorted(sum(M[u]) for u in range(n) if M[v][u])),sum(M[u][w] for u in range(n) for w in range(u) if M[v][u] and M[v][w])) for v in range(n)]
    a,b=inv(A),inv(B)
    if sorted(a)!=sorted(b):return False
    order=sorted(range(n),key=lambda v:(a.count(a[v]),-sum(A[v])));m=[-1]*n;used=[0]*n
    def rec(i):
        if i==n:return True
        v=order[i]
        for w in range(n):
            if not used[w] and a[v]==b[w] and all(A[v][order[j]]==B[w][m[order[j]]] for j in range(i)):
                m[v]=w;used[w]=1
                if rec(i+1):return True
                used[w]=0
        return False
    return rec(0)
def test(name,E,d,n,expect=True):
    E=sorted(tuple(sorted(e)) for e in E);S=set(E);assert len(S)==len(E)
    r=d*n-comb(d+1,2);N=[f for f in itertools.combinations(range(n),2) if f not in S]
    i=len(E)==r and rank(E,d,n)==r
    ii=i and all(rank([x for x in E if x!=g]+[f],d,n)==r for f in N for g in E)
    bad=sum(iso(E,[x for x in E if x!=g]+[f],n) for f in N for g in E)
    deg=sorted(sum(v in e for e in E) for v in range(n));ok=i and ii and bad==0
    print(f'{name}: d={d} n={n} edges={len(E)} basis={i} circuits={ii} isomorphic swaps={bad}/{len(E)*len(N)} degrees={deg} coneable={n-2 not in deg}',flush=True)
    assert ok==expect,name
def num(E):
    V=sorted({v for e in E for v in e});return [(V.index(a),V.index(b)) for a,b in E]
def cone(E,n):return list(E)+[(v,n) for v in range(n)]
def arms(t):
    E=[]
    for i in range(1,t+1):E+=[('z',f'x{i}'),('z',f'y{i}'),('u',f'x{i}'),('v',f'y{i}'),(f'x{i}',f'y{i}')]
    for j in range(1,4-t):E+=[('z',f'w{j}'),('u',f'w{j}'),('v',f'w{j}')]
    return E
H8,H9=arms(2),arms(3)
H11=[e for e in H9 if e!=('x1','y1')]+[('x1','b'),('b','a'),('a','y1'),('z','b'),('u','a')]
T=[(i,j) for i in range(4) for j in range(4,8)]+[(0,1),(2,3)]
prism=[(0,1),(1,2),(0,2),(3,4),(4,5),(3,5),(0,3),(1,4),(2,5)]
octa=[e for e in itertools.combinations(range(6),2) if e not in((0,1),(2,3),(4,5))]
if __name__=='__main__':
    test('H8',num(H8),2,8);test('H9',num(H9),2,9);test('H11',num(H11),2,11)
    test('prism',prism,2,6);test('octahedron',octa,3,6);test('T=K44+2K2',T,3,8)
    test('cone(prism)',cone(prism,6),3,7);test('cone(H8)',cone(num(H8),8),3,9);test('cone(T)',cone(T,8),4,9)
    # controls that must fail
    test('control K4-e',[(0,1),(0,2),(1,2),(1,3),(2,3)],2,4,False)
    test('control n=7 swap',[(0,1),(1,2),(2,3),(3,4),(4,5),(5,6),(0,6),(0,3),(1,4),(2,5),(0,6)][:10]+[(2,6)],2,7,False)
    test('control cone(octahedron)',cone(octa,6),4,7,False)
    test('control H8 with xy moved',num([e for e in H8 if e!=('x1','y1')]+[('u','v')]),2,8,False)
