"""Orders outside Theorem 1.1 (paper.md, Section 6).  NOT part of the proof.  Exact rational arithmetic.
usage: overlap.py            the three examples of the paper and a control
       overlap.py j s l1 ... l_{2s}     one graph K_{s,s}; the first s numbers are the leaves on side A
For fixed j and x=j/N it compares the maximum of prod max(1, x/rate) over ALL orders with the maximum over the orders of "form 1":
core by core until a core is born while another star misses leaves; p is that star.  From then on the only restriction is that a star
with at least one leaf, other than p, is not completed while some core is empty."""
import sys
from fractions import Fraction as Q
from itertools import groupby
if len(sys.argv)==1:
    import subprocess
    for a in ("49 2 2 2 2 40","38 2 3 3 3 40","44 3 0 6 6 0 0 30","6 3 0 0 1 0 0 1"): subprocess.run([sys.executable,"-B",__file__,*a.split()],check=True)
    sys.exit()
sys.setrecursionlimit(100000)
j,s,*l=map(int,sys.argv[1:]);m=2*s;N=sum(l)+m-1;x=Q(j,N);d=[s+u for u in l]
def cost(v):
    a=sum(u>0 for u in v[:s]);b=sum(u>0 for u in v[s:])
    R=sum((Q((s-b if i<s else s-a)+l[i]-(v[i]-1),d[i]) for i in range(m) if v[i]),Q(0))
    return max(Q(1),x/R)
def moves(v): return [i for i in range(m) if (v[i]<=l[i] if v[i] else any(v[s:] if i<s else v[:s]))]
full=tuple(u+1 for u in l);A={full:(Q(1),None)};F={};K={}
def allo(v):
    if v not in A:
        A[v]=max((allo(v[:i]+(v[i]+1,)+v[i+1:]),i) for i in moves(v));t,i=A[v];K[v]=cost(v);A[v]=(t*K[v],i)
    return A[v][0]
def form(v,p):            # p=None: phase 0; otherwise the star open when the overlap began
    if v==full: return Q(1)
    if (v,p) not in F:
        opn=[i for i in range(m) if v[i] and v[i]<=l[i]];unborn=0 in v;best=None
        for i in moves(v):
            q=p
            if p is None:
                if v[i]==0 and opn: assert len(opn)==1;q=opn[0]
            elif v[i] and v[i]==l[i] and i!=p and unborn: continue
            t=form(v[:i]+(v[i]+1,)+v[i+1:],q)
            if t is not None and (best is None or t>best): best=t
        F[v,p]=None if best is None else best*cost(v)
    return F[v,p]
st=[tuple(int(i==k) for i in range(m)) for k in range(m)]
a,k=max((allo(v),i) for i,v in enumerate(st));f=max(form(v,None) for v in st)
o=[k];v=st[k]
while v!=full: i=A[v][1];o.append(i);v=v[:i]+(v[i]+1,)+v[i+1:]
P=Q(j**j,1)
for i in range(1,j+1): P/=i
print('N',N,'l',l,'j',j,'| all>form1 exactly:',a>f,'| ratio all/form1',a/f,'~%.6f'%float(a/f),'| all<=j^j/j!:',a<=P,'~%.4f'%float(a/P))
print('worst order',' '.join(f'{i}x{len(list(g))}' for i,g in groupby(o)))
