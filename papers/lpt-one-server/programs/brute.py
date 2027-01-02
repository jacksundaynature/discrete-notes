# Second program, written without srv.h: jobs are placed in order of their starting times on a time grid, every pair is compared.
import sys
from itertools import combinations_with_replacement as cwr
s,N,P=map(int,sys.argv[1:4])
def free(a,b): return a[1]<=b[0] or b[1]<=a[0]
def compatible(j,k):                      # j=(machine,start,p)
    (m,a,p),(l,b,q)=j,k
    if m==l and not free((a,a+p+2*s),(b,b+q+2*s)): return False
    return all(free(x,y) for x in ((a,a+s),(a+s+p,a+2*s+p)) for y in ((b,b+s),(b+s+q,b+2*s+q)))
def possible(rest,done,t0,T):
    if not rest: return True
    if sum(rest)+2*s*len(rest)>2*(T-t0): return False                # the jobs left lie in [t0,T] on two machines
    for p in set(rest):
        r=list(rest); r.remove(p)
        for t in range(t0,T-p-2*s+1):
            for m in (0,1):
                j=(m,t,p)
                if all(compatible(j,k) for k in done) and possible(r,done+[j],t,T): return True
                if not done: break
    return False
def opt(ps):
    T=max(ps)+2*s
    while not possible(ps,[],0,T): T+=1
    return T
def lpt(ps):
    done=[];C=[0,0]
    for p in ps:
        m=0 if C[0]<=C[1] else 1; t=C[m]
        while not all(compatible((m,t,p),k) for k in done): t+=1
        done.append((m,t,p)); C[m]=t+p+2*s
    return max(C)
def rec(p,mx):
    if p: print(*p,'|',lpt(p),opt(p))
    if len(p)<N:
        for x in range(mx,0,-1): rec(p+[x],x)
rec([],P)
