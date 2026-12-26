"""Blocks for DET:IC and ERR:IC: for every type (kind, r, first?, residue data, length) triples inside the block with the wanted degrees, no repeated pair, no forbidden pair.
All middle vertices of DET:IC whose indices differ by at most 3 are forbidden pairs (this contains all special pairs).  rho deficits (rho = sum mod 3) stay in the first block."""
import random,sys,json
def local(k,L,e,r,single):
    """the first L detectors of the order, e kept edges at the start; adjacency inside the block (the last middle vertices also have a neighbour outside)"""
    typ=[];nb={};E=[];i=0;mids=[]
    if k=='DET:IC':
        c=[];m=[];kept=(0,2)[:e]
        while len(typ)<L:
            p=len(typ);typ+=['l','c'];c.append(p+1);E.append((p,p+1))
            if i in kept:m.append(None)
            else:m.append(len(typ));typ.append('m')
            i+=1
        assert len(typ)==L
        for j in range(i):
            if m[j] is None:E.append((c[j],c[j+1]))
            else:
                E.append((c[j],m[j]))
                if j+1<i:E.append((m[j],c[j+1]))
        mids=[x for x in m if x is not None];need=[{'l':r+2,'c':r,'m':r}[x] for x in typ]
        if single:need[mids[0]]+=1
    else:
        a=[];b=[];M=[]
        while len(typ)<L:
            p=len(typ);typ+=['a','b'];a.append(p);b.append(p+1)
            if i<e:E.append((p,p+1))
            else:typ.append('m');E+=[(p,p+2),(p+1,p+2)]
            q=len(typ);typ+=['m','m'];M.append(q);i+=1
        assert len(typ)==L
        for j in range(i):
            E+=[(a[j],M[j]),(b[j],M[j]+1)]
            if j+1<i:E+=[(M[j],a[j+1]),(M[j]+1,b[j+1])]
        need=[r+(x=='m') for x in typ]
    nb=[set() for _ in range(L)]
    for x,y in E:nb[x].add(y);nb[y].add(x)
    fb=[set(nb[u]).union(*[nb[v] for v in nb[u]])|{u} for u in range(L)]
    for x in range(len(mids)):
        for y in range(x):
            if x-y<=3:fb[mids[x]].add(mids[y]);fb[mids[y]].add(mids[x])
    return need,fb
def solve(need,fb,R,steps,D=10**9):
    fb=[set(f)|{y for y in range(len(need)) if abs(x-y)>=D} for x,f in enumerate(fb)]
    s=len(need);V=range(s);rho=sum(need)%3;W=[]
    while len(W)<rho:
        x=R.choice([v for v in V if need[v]]);W.append(x);need=need[:];need[x]-=1
    if sum(need)==0:return [],W
    t=[dict() for _ in V];deg=[0]*s
    def rem(a,b):
        c=t[a][b]
        for x,y in((a,b),(b,c),(c,a)):del t[x][y];del t[y][x]
        for x in(a,b,c):deg[x]-=1
    for k in range(steps):
        L=[v for v in V if deg[v]<need[v]]
        if not L:return sorted({tuple(sorted((a,b,c))) for a in V for b,c in t[a].items()}),W
        x=R.choice(L);f=[y for y in V if need[y] and y not in t[x] and y not in fb[x]]
        if len(f)<2:
            if t[x]:rem(x,R.choice(list(t[x])))
            continue
        g=[y for y in f if deg[y]<need[y]];y=R.choice(g) if g and R.random()<.85 else R.choice(f)
        z=[z for z in f if z!=y and z not in fb[y]]
        if not z:continue
        zz=[w for w in z if deg[w]<need[w]];z=R.choice(zz) if zz and R.random()<.85 else R.choice(z)
        if z in t[y]:rem(y,z)
        for w in(y,z):
            if deg[w]>=need[w]:rem(w,R.choice(list(t[w])))
        for a,b,c in((x,y,z),(y,z,x),(z,x,y)):t[a][b]=c;t[a][c]=b;deg[a]+=1
    return None
def types(k,A):
    """regular lengths and first blocks; A = smallest regular length"""
    u=9 if k=='DET:IC' else 15
    for r in range(3):
        for L in(A,A+u):yield(k,r,0,L,0,0)
        for e in range(3 if u==9 else 5):
            for single in range(2 if u==9 else 1):
                for L in range(A+1,A+u+1):
                    if (L+e)%(3 if u==9 else 5)==0:yield(k,r,1,L,e,single)
if __name__=='__main__':
    k=sys.argv[1];A=int(sys.argv[2]);steps=int(sys.argv[3]);out=[];bad=[]
    for T in types(k,A):
        _,r,first,L,e,single=T;need,fb=local(k,L,e,r,single);ans=None
        for seed in range(int(sys.argv[4])):
            ans=solve(need,fb,random.Random(seed),steps)
            if ans:break
        if ans is None:bad.append(T[1:])
        else:out.append([list(T),ans[0],ans[1]])
    print(k,'lengths',A,'to',A+(9 if k=='DET:IC' else 15),'types',len(out)+len(bad),'without a solution (r,first,L,e,single)',bad[:8],len(bad),flush=True)
    if not bad:json.dump(out,open('blocks_%s.json'%k.replace(':','_'),'w'))
