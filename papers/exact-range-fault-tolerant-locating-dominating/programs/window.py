"""For one kind and each d: every admissible n with N(d)<n<=N(d)+n1 has a system of size F(d,n); n1 = order of a slack-0 graph.
Adding disjoint copies of that graph gives all n>N(d).  Each printed system is checked here again from the definitions (independently of sys.cpp).
usage: window.py SYS KIND d0 d1 seconds"""
import subprocess,sys,time
from math import gcd
from lower import F,N
def parse(t,s):
    a,b=t.split('|');A=[set() for _ in range(s)]
    for e in a.split():
        x,y=map(int,e.split('-'));A[x].add(y);A[y].add(x)
    return A,[tuple(map(int,q.split(','))) for q in b.split()]
def check(kind,d,n,s,A,O):
    if len(A)!=s or s+len(O)!=n:return 'count'
    T=[A[v]|{v} for v in range(s)]+[set(q) for q in O]
    if any(len(set(q))!=len(q) for q in O):return 'repeat'
    deg=[len(a) for a in A]
    for q in O:
        for v in q:deg[v]+=1
    if any(x!=d for x in deg):return 'degree'
    if min(map(len,T))<(3 if kind=='ERR' else 2):return 'small'
    at=[[] for _ in range(s)]
    for i,t in enumerate(T):
        for v in t:at[v].append(i)
    for l in at:                      # disjoint sets of size >=2 (>=3) are always separated
        for i in range(len(l)):
            for j in range(i):
                a,b=T[l[i]],T[l[j]]
                if (len(a^b)<3) if kind=='ERR' else max(len(a-b),len(b-a))<2:return 'separation'
    # the graph on the n-s other vertices: Lemma 11 of AMR-058
    x=[len(q) for q in O]
    if not(d>=6 and len(x)>=2*(d-2) and set(x)<={2,3,4} and sum(d-y for y in x)%2==0):return 'rest'
    return None
def main():
    exe,kind,d0,d1,lim=sys.argv[1],sys.argv[2],*map(int,sys.argv[3:6]);t0=time.time()
    p=15 if kind=='ERR' else 18
    for d in range(d0,d1):
        q=5*d+3 if kind=='ERR' else 6*d+7;g=gcd(p,q);P,Q=p//g,q//g;n0=N(kind,d);k=1
        while k*Q<=n0 or k*Q*d%2:k+=1
        s1,n1=k*P,k*Q;assert F(kind,d,n1)==(s1,0)
        c=0;miss=[]
        for n in range(n0+1,n0+n1+1):
            if n*d%2:continue
            s,e=F(kind,d,n);c+=1;assert F(kind,d,n+n1)==(s+s1,e)
            r=subprocess.run([exe,kind,str(d),str(s),str(e),'200','p'],capture_output=True,text=True,check=True).stdout
            if not r.startswith('found'):miss.append((n,s,e));continue
            A,O=parse(r.split('\n',1)[1],s);w=check(kind,d,n,s,A,O)
            assert w is None,(d,n,w)
            if c==1:   # controls: a changed set must be rejected
                B=list(O);y=B[0];B[0]=B[1];assert check(kind,d,n,s,A,B)
        FAIL[0]|=miss!=[]
        print(kind,d,'N',n0,'slack-0 graph',(n1,s1),'systems',c,'missing',miss,round(time.time()-t0),flush=True)
        if time.time()-t0>lim and d<d1-1:
            print(kind,'stopped by the time limit after d =',d,'(degrees',d+1,'to',d1-1,'not done)',flush=True);FAIL[0]=1;break
FAIL=[0]
if __name__=='__main__':main();sys.exit(FAIL[0])
