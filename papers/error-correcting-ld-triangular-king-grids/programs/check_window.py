"""Checks a window certificate (KING/TRI ERR:LD) from the definition; then: can the tight windows fill a box
of H (vertical) x L (horizontal) window positions, with every condition inside the vertical stacks fulfilled?
usage: lead_window.py cert H Lmax"""
import sys
from fractions import Fraction as Q
import numpy as np
cert,H,Lm=sys.argv[1],int(sys.argv[2]),int(sys.argv[3])
f=open(cert); g,n,Dn,k=f.readline().split(); n,Dn,k=int(n),int(Dn),int(k)
rest=np.array(f.read().split(),dtype=np.int64); W=[tuple(x) for x in rest[:2*n].reshape(-1,2).tolist()]; rows=rest[2*n:].reshape(-1,4); assert len(rows)==k
nb=[(1,0),(-1,0),(0,1),(0,-1),(1,1),(-1,-1)]+([(1,-1),(-1,1)] if g=='KING' else [])
ns=set(nb); ix={c:i for i,c in enumerate(W)}
rep=lambda u,d: 0 if u is None else 2 if u==d else int((u[0]-d[0],u[1]-d[1]) in ns)
def ds(u,v):
    c={(u[0]+a,u[1]+b) for a,b in nb+[(0,0)]}|(set() if v is None else {(v[0]+a,v[1]+b) for a,b in nb+[(0,0)]})
    return [d for d in c if rep(u,d)!=rep(v,d)]
base=[ds((0,0),None)]+[ds((0,0),(i,j)) for i in range(-2,3) for j in range(-2,3) if (i,j)>(0,0)]
cons=set()
for D in base:
    for x in range(-9,12):
        for y in range(-9,12):
            I=[ix[(a+x,b+y)] for a,b in D if (a+x,b+y) in ix]; need=3-len(D)+len(I)
            if I and need>0: cons.add((sum(1<<i for i in I),need))
def pc(a):
    a=a.astype(np.uint32); a=a-((a>>1)&0x55555555); a=(a&0x33333333)+((a>>2)&0x33333333); return (((a+(a>>4))&0x0F0F0F0F)*np.uint32(0x01010101))>>24
P=np.zeros(1,dtype=np.uint32)
for i in range(n):
    P=np.concatenate([P,P|np.uint32(1<<i)])
    for m,need in cons:
        if m.bit_length()==i+1: P=P[pc(P&np.uint32(m))>=need]
# symmetries: linear parts preserving the grid, then a translation putting W on itself
sy=[]
R=(-1,0,1)
for a in R:
  for b in R:
    for c in R:
      for d in R:
        if abs(a*d-b*c)!=1 or {(a*x+b*y,c*x+d*y) for x,y in nb}!=ns: continue
        im=[(a*x+b*y,c*x+d*y) for x,y in W]; t=(min(W)[0]-min(im)[0],min(W)[1]-min(im)[1])
        im=[(x+t[0],y+t[1]) for x,y in im]
        if set(im)==set(W): sy.append([ix[q] for q in im])
S=np.zeros(len(P),dtype=np.int64)
def gather(p,src):      # bits src[j] -> j
    r=np.zeros(len(p),dtype=np.uint32)
    for j,i in enumerate(src): r|=((p>>np.uint32(i))&np.uint32(1))<<np.uint32(j)
    return r
for t in sorted({(a,b) for a,b in rows[:,:2].tolist()}):
    A=[i for i,c in enumerate(W) if (c[0]+t[0],c[1]+t[1]) in ix]; Bt=[ix[(W[i][0]+t[0],W[i][1]+t[1])] for i in A]
    phi=np.zeros(1<<len(A),dtype=np.int64); r=rows[(rows[:,0]==t[0])&(rows[:,1]==t[1])]; np.add.at(phi,r[:,2],r[:,3])
    for h in sy:
        inv=[h.index(i) for i in range(n)]
        S+=phi[gather(P,[inv[i] for i in A])]; S-=phi[gather(P,[inv[i] for i in Bt])]
val=pc(P).astype(np.int64)*len(sy)*Dn-n*S; den=n*len(sy)*Dn; m=int(val.min()); tg=P[val==m]; nx=int(val[val>m].min())
print(g,'cells',n,'sym',len(sy),'admissible',len(P),'min',Q(m,den),float(Q(m,den)),'tight',len(tg),'gap',Q(nx-m,den),flush=True)
del val,S,P
if H==0: sys.exit()
# stacks of tight windows
def shift(cf,dx,dy): return {(x+dx,y+dy):v for (x,y),v in cf.items()}
T=[{c:(int(p)>>i)&1 for i,c in enumerate(W)} for p in tg.tolist()]
def join(A,ov_new,ov_old,B,build):
    d={}
    for b in B: d.setdefault(tuple(b[c] for c in ov_new),[]).append(b)
    return [build(a,b) for a in A for b in d.get(tuple(a[c] for c in ov_old),[])]
Tcells=set(W)
ok=lambda cf:all(sum(cf[(a+x,b+y)] for a,b in D)>=3 for D in base for x in range(-3,12) for y in range(-3,H+6) if all((a+x,b+y) in cf for a,b in D))
cur=T
for s in range(1,H):
    if not cur: break
    oc=[c for c in cur[0] if (c[0],c[1]-s) in Tcells]; on=[(x,y-s) for x,y in oc]
    cur=join(cur,on,oc,T,lambda a,b,s=s:{**a,**shift(b,0,s)}); cur=[c for c in cur if ok(c)]
print('stacks of',H,'windows:',len(cur),flush=True)
if cur:
    cells=sorted(cur[0]); oc=[c for c in cells if (c[0]-1,c[1]) in cur[0]]; on=[(x-1,y) for x,y in oc]
    d={}
    for i,b in enumerate(cur): d.setdefault(tuple(b[c] for c in on),[]).append(i)
    su=[d.get(tuple(a[c] for c in oc),[]) for a in cur]
    # constraint sets lying in the union of two neighbours but in neither: check them too
    un=set(cells)|{(x+1,y) for x,y in cells}; ex=[]
    for D in base:
        for x in range(-3,12):
            for y in range(-3,H+6):
                X=[(a+x,b+y) for a,b in D]
                if all(c in un for c in X) and not all(c in cur[0] for c in X) and not all((a-1,b) in cur[0] for a,b in X): ex.append(X)
    def good(i,j):
        u={**cur[i],**shift(cur[j],1,0)}; return all(sum(u[c] for c in X)>=3 for X in ex)
    if ex: su=[[j for j in s if good(i,j)] for i,s in enumerate(su)]
    al=set(range(len(cur))); L=1; hist=[len(al)]
    while al and L<Lm: al={i for i in al if any(j in al for j in su[i])}; L+=1; hist.append(len(al)); 
    print('row lengths',hist[:12],'...',hist[-1],'EMPTY at %d windows'%L if not al else 'survives')
    if not al: print('strict bound',Q(m,den)+Q(nx-m,den)/(H*L),float(Q(m,den)+Q(nx-m,den)/(H*L)))
