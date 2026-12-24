"""rebuild a periodic code from the support of the primal optimum, find its period lattice, check it from the definition"""
import sys,numpy as np
from det import constraints
w,h=6,4;z=np.load('logs/kng64.primal.npz');bit=lambda p,x,y:p>>(y*w+x)&1
def tr(p,f):return sum(bit(p,*f(x,y))<<(y*w+x) for y in range(h) for x in range(w))
S=set()
for p in map(int,z['p']):S|={p,tr(p,lambda x,y:(w-1-x,y)),tr(p,lambda x,y:(x,h-1-y)),tr(p,lambda x,y:(w-1-x,h-1-y))}
R={p:[q for q in S if all(bit(p,x+1,y)==bit(q,x,y) for y in range(h) for x in range(w-1))] for p in S};D={p:[q for q in S if all(bit(p,x,y+1)==bit(q,x,y) for y in range(h-1) for x in range(w))] for p in S}
print('windows',len(S),'right successors',sorted(len(v) for v in R.values())[::len(S)//6],'down',sorted(len(v) for v in D.values())[::len(S)//6])
# component under unique successors
p0=min(S);comp={p0:(0,0)};st=[p0];per=set()
while st:
    p=st.pop();x,y=comp[p]
    for q,(a,b) in [(q,(x+1,y)) for q in R[p]]+[(q,(x,y+1)) for q in D[p]]:
        if q in comp:per.add((a-comp[q][0],b-comp[q][1]))
        else:comp[q]=(a,b);st.append(q)
per.discard((0,0));print('component',len(comp),'periods',len(per))
def red(v):
    A=[list(t) for t in v];g=[0,0];o=[]
    while any(t[1] for t in A):
        A.sort(key=lambda t:abs(t[1]) or 10**9);p=A[0];A=[p]+[[t[0]-(t[1]//p[1])*p[0],t[1]%p[1] if p[1]>0 else t[1]-(t[1]//p[1])*p[1]] for t in A[1:]]
        if not any(t[1] for t in A[1:]):g=p;A=A[1:];break
    import math
    a=0
    for t in A:a=math.gcd(a,t[0])
    if g[1]<0:g=[-g[0],-g[1]]
    return a,(g[0]%a if a else g[0]),g[1]
a,b,c=red(per);n=a*c;print('period lattice',(a,b,c),'index',n)
val={}
for p,(x,y) in comp.items():
    for j in range(h):
        for i in range(w):
            X,Y=x+i,y+j;k=((X-(Y//c)*b)%a,Y%c);assert val.setdefault(k,bit(p,i,j))==bit(p,i,j),'clash'
print('cells known',len(val),'detectors',sum(val.values()),'density',sum(val.values())/n)
f=lambda x,y:val[((x-(y//c)*b)%a,y%c)]
bad=0
for A,B in constraints('KNG')[1]:
    for y in range(c):
        for x in range(a):
            s=lambda V:sum(f(u+x,v+y) for u,v,_ in V);bad+=not(s(A)>=2 or (B is not None and s(B)>=2))
print('violations',bad)
open('logs/kng_35_72.txt','w').write(repr((a,b,c))+'\n'+repr(sorted(x+a*y for (x,y),v in val.items() if v))+'\n')
for y in range(16):print(''.join('#' if f(x,y) else '.' for x in range(48)))
