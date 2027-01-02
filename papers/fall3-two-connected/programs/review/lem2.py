import os; src=open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'lem.py')).read().split('t5=t6=gr=0')[0]; exec(src)
import time
lib=[(1,[(0,0),(0,0),(0,0)])]*3
for n in (4,6,7):
    for l in open(f'g{n}.txt'):
        z=list(map(int,l.split()))[1:];E=[(i,z[3*i+j]) for i in range(n) for j in range(3)]
        if signing(n,E): lib.append((n,E))
def glue2(a,b):
    n,E=a;m,F=b; E=E[:];F=F[:]; e=E.pop(rng.randrange(len(E)));f=F.pop(rng.randrange(len(F)))
    return n+m,E+[(x+n,y+n) for x,y in F]+[(e[0],f[1]+n),(f[0]+n,e[1])]
def glue3(a,b):
    n,E=a;m,F=b; v=rng.randrange(n); u=rng.randrange(m) # delete white v of a, black u of b
    p=[x for x,y in E if y==v]; q=[y for x,y in F if x==u]; rng.shuffle(q)
    N=n+m-1; E2=[(x,y if y<v else y-1) for x,y in E if y!=v]; F2=[((x if x<u else x-1)+n,y+n-1) for x,y in F if x!=u]
    return N,E2+F2+[(a,b+n-1) for a,b in zip(p,q)]
def order(n,E):
    E=sorted(E); return n,E
t0=time.time();g=t5=t6=mult=0
while time.time()-t0<95:
    G=rng.choice(lib)
    for _ in range(rng.choice((1,2,2,3,3,4))):
        H=rng.choice(lib)
        if G[0]+H[0]>13: continue
        G=rng.choice((glue2,glue3))(G,H) if min(G[0],H[0])>1 else glue2(G,H)
    n,E=order(*G); S=signing(n,E)
    assert S, 'not extremal'
    fl=[rng.choice((1,-1)) for _ in range(2*n)]; F=[(b,w,s*fl[b]*fl[n+w]) for b,w,s in S]; assert ext(n,n,F)
    g+=1; mult+=len(set(E))<len(E); t5+=lem5(n,F); t6+=lem6(n,F) 
print('random glued graphs',g,'with parallel edges',mult,'2-edge cuts',t5,'3-edge cuts (incl. in graphs with 2-cuts)',t6)
