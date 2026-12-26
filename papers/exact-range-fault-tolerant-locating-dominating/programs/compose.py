"""Examples of the whole construction: 3-GDD of type g^t w^1 (found by hill climbing instead of the theorem), a base system in every group, more missing incidences up to a chosen delta; full definition of ERR:LD on all vertices, degrees, Erdos-Gallai for the edges outside."""
import json,random,sys
from base import climb,group
base=json.load(open('base.json'))
def eg(r):
    r=sorted(r,reverse=True)
    return sum(r)%2==0 and r[-1]>=0 and all(sum(r[:k])<=k*(k-1)+sum(min(x,k) for x in r[k:]) for k in range(1,len(r)+1))
def compose(par,c,res,t,extra,R):
    g,kg,_,Cg=base['%d,%d,g'%(par,c)];w,kw,dw,Cw=base['%d,%d,%d'%(par,c,res)];s=g*t+w
    assert t>=3 and w<=g*(t-1) and (g*(t-1)+w)%2==0 and g*t%2==0 and (g*g*t*(t-1)//2+g*t*w)%3==0
    G=[list(range(i*g,i*g+g)) for i in range(t)]+[list(range(g*t,s))];of={v:set(q) for q in G for v in q}
    T=climb(s,[(s-len(of[v]))//2 for v in range(s)],[of[v] for v in range(s)],R,3000*s)
    if T is None:return None
    T=[set(q) for q in T]+[{q[i] for i in a} for q,C in zip(G,[Cg]*t+[Cw]) for a in C];H=[None]*s
    for q in G:
        for i,v in enumerate(q):H[v]={q[i-1],q[(i+1)%len(q)]}
    k=(s-(2*c+2-par))//2;d=k+2;delta=dw+3*extra;assert delta<=d
    miss=[]
    for _ in range(extra):                                   # remove a triple, three more missing incidences
        i=R.choice([i for i in range(len(T)) if len(T[i])==3]);miss+=list(T.pop(i))
    four=[q for q in T if len(q)==4];used=[]
    for v in miss:
        for i in R.sample(range(len(T)),len(T)):
            q=T[i]|{v}
            if len(T[i])==4 or v in T[i] or any(len(q&z)>2 for z in four) or any(H[u]|{u}<=q for u in q):continue
            T[i]=q;four.append(q);break
        else:return None
    n=s+len(T);assert (d+1)*s-3*n==delta
    deg=[2]*s
    for q in T:
        for v in q:deg[v]+=1
    assert deg==[d]*s
    B=H+T;D=[B[v]|{v} if v<s else B[v] for v in range(n)];assert min(map(len,D))>=3
    assert all(len((B[u]^B[v])-{u,v})>=3-(u<s)-(v<s) for u in range(n) for v in range(u))
    if n*d%2==0:assert eg([d-len(q) for q in T])
    return d,n,s,delta
if __name__=='__main__':
    R=random.Random(7);tot=0;bad=[];ds=set();even=0
    for par in(0,1):
        for c in range(1,7):
            g,per=group(par,c)
            for res in range(par,per,2):
                w=base['%d,%d,%d'%(par,c,res)][0];t=3+par
                while w>g*(t-1):t+=1+par
                x=None
                for _ in range(4):
                    x=compose(par,c,res,t,R.choice((0,1,4)),R)
                    if x:break
                tot+=1
                if x:ds.add(x[0]);even+=x[0]*x[1]%2==0
                else:bad.append((par,c,res,t))
    print('compositions',tot,'failed',bad,'d',min(ds),'-',max(ds),'nd even, edges outside S possible:',even);sys.exit(bool(bad))
