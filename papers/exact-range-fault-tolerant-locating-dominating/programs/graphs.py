"""Whole graphs with all edges for small d: the traces of det.py, small.cpp and base.py, the edges outside S by the algorithm of Havel and Hakimi.
Checked from the adjacency sets only: d-regular, n vertices, |S|=F(d,n), the definition of DET:LD or ERR:LD for all pairs of vertices.  Control: S without one detector must fail."""
import sys
import det
from base import system
def outer(need):
    """simple graph with the given degrees, as a list of pairs, or None"""
    r=[[x,i] for i,x in enumerate(need)];E=[]
    while 1:
        r.sort(reverse=True);k,i=r[0]
        if k==0:return E
        if k>=len(r) or r[k][0]==0:return None
        r[0][0]=0
        for q in r[1:k+1]:q[0]-=1;E.append((i,q[1]))
def graph(h,A,d):
    s=len(h);N=[set(x) for x in h]+[set(a) for a in A]
    for i,a in enumerate(A):
        for v in a:N[v].add(s+i)
    E=outer([d-len(a) for a in A])
    if E is None:return None
    for i,j in E:N[s+i].add(s+j);N[s+j].add(s+i)
    return N
def code(kind,N,S):
    n=len(N);B=[x&S for x in N];T=[B[v]|({v}&S) for v in range(n)]
    if min(map(len,T))<(2 if kind=='DET:LD' else 3):return False
    for u in range(n):
        for v in range(n):
            if u==v:continue
            a,b=B[u],B[v]
            if kind=='ERR:LD':ok=len((a^b)-{u,v})>=3-(u in S)-(v in S)
            elif u in S and v in S:ok=a!=b
            elif u in S:ok=len(b-a)>=2 or not a<=b
            elif v in S:continue
            else:ok=len(a-b)>=2 or len(b-a)>=2
            if not ok:return False
    return True
def test(kind,d,n,h,A):
    s=len(h);N=graph(h,A,d);F=det.F(d,n) if kind=='DET:LD' else -(-3*n//(d+1))
    if N is None or len(N)!=n or s!=F or any(len(x)!=d or v in x or any(v not in N[w] for w in x) for v,x in enumerate(N)):return False,False
    return code(kind,N,set(range(s))),not code(kind,N,set(range(s-1)))
def parse(t):
    e,a=t.split('|');h=[set() for _ in range(1+max(int(c) for c in t if c.isdigit()))]
    for x,y in e.split():h[int(x)].add(int(y));h[int(y)].add(int(x))
    return h,[{int(c) for c in q} for q in a.split()]
SMALL=[(4,13,'04 06 12 13 23 45 | 15 26 034 245 016 356'),(5,16,'07 16 25 34 | 012 034 135 245 01267 03467 13567 24567'),(5,18,'07 16 25 34 | 012 034 135 236 456 147 257 067 0245 1367')]
if __name__=='__main__':
    fail=0;r=[test('DET:LD',d,n,*parse(t)) for d,n,t in SMALL];print('DET:LD witnesses of small.cpp',r);fail|=r!=[(True,True)]*3
    for d in range(4,10):
        c=0;bad=[];n=2*(d-1)*(d+2)//3+1
        while det.F(d,n)<=4*d:
            if n*d%2==0 and (d,n)!=(4,13):
                s,A=det.traces(d,n);c+=1
                if A is None or test('DET:LD',d,n,det.H(s),A)!=(True,True):bad.append(n)
            n+=1
        print('DET:LD d',d,'whole graphs',c,'n <=',n-1,'failures',bad,flush=True);fail|=bad!=[]
        c=0;bad=[]
        for s in range(2*d-1,4*d):
            for delta in range(s*(d-2)%3,d+1,3):
                n=((d+1)*s-delta)//3
                if n*d%2:continue
                C=system(s,d-2,delta,seeds=20000 if d==4 else 60);c+=1
                if C is None or test('ERR:LD',d,n,[{(v+1)%s,(v-1)%s} for v in range(s)],C)!=(True,True):bad.append(n)
        print('ERR:LD d',d,'whole graphs',c,'failures',bad,flush=True);fail|=bad!=[]
    sys.exit(fail)
