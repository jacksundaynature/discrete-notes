"""Proposition 5: linear system (floating point, HiGHS) on random instances with K<n.  mode Q: P(j holds a costly chore) <= q_j and equal costs"""
import sys,random,time
from collections import Counter
from scipy.optimize import linprog
from scipy.sparse import coo_matrix
f=lambda L,v:coo_matrix(([x for d in L for x in d.values()],([i for i,d in enumerate(L) for _ in d],[k for d in L for k in d])),shape=(len(L),v)).tocsr()
def solve(n,D,mode):  # D[j] = set of costly chores (incl. universal), chores 0..m-1
    m=max(max(d) for d in D)+1; v=2*n; Q=[];rh=[];A=[];ab=[];H=[[{} for _ in range(n)] for _ in range(m)]
    for l in range(n):
        for c in range(m):
            if c not in D[l]:H[c][l][l]=1
        cap=[{l:-1} for _ in range(n)]
        for e in D[l]:
            row={l:-1}
            for j in range(n):
                if j!=l:row[v]=1;cap[j][v]=1;H[e][j][v]=1;v+=1
            Q.append(row);rh.append(0)
        A+=[cap[j] for j in range(n) if j!=l];ab+=[0]*(n-1)
    Q.append({l:1 for l in range(n)});rh.append(1)
    cost=[]
    for j in range(n):
        d={}
        for e in D[j]:d.update(H[e][j])
        cost.append(d)
    if 1:
        for j in range(1,n):
            d=dict(cost[j])
            for k in cost[0]:d[k]=d.get(k,0)-1
            Q.append(d);rh.append(0)
    for c in range(m):
        for j in range(n):
            s=1 if c in D[j] else -1
            d={k:s for k in H[c][j]};d[n+j]=-s;A.append(d);ab.append(0)
    if 'Q' in mode:
        for j in range(n):Q.append({j:1,n+j:-1});rh.append(0)
    bd=[(1/n,1/n) if 'U' in mode else (0,1)]*n+[(1/n,1/n) if 'F' in mode else (0,1)]*n+[(0,None)]*(v-2*n)
    s=linprog([0]*v,A_ub=f(A,v),b_ub=ab,A_eq=f(Q,v),b_eq=rh,bounds=bd,method='highs');return s.status==0
def rnd(n):
    r=random.randint(0,n-2);k=random.randint(1,n-1-r) if r<n-1 else 0;m=random.randint(k+1,max(k+1,min(n*k,12)))
    rows=[random.sample(range(m),k) for _ in range(n)]
    if random.random()<.6:
        q=random.randint(2,n);rows=[random.choice(rows[:q]) for _ in range(n)]
    u=sorted(set(c for x in rows for c in x));ix={c:i for i,c in enumerate(u)}
    return [set(ix[c] for c in x)|{len(u)+i for i in range(r)} for x in rows]
if __name__=='__main__':
    for n,N in((3,3000),(4,3000),(5,3000),(6,2000),(7,1500),(8,1000),(9,400)):
        random.seed(n);bad=0;uni=0
        for _ in range(N):
            D=rnd(n);bad+=not solve(n,D,'Q');uni+=not solve(n,D,'QU')
        print('n',n,'instances',N,'infeasible',bad,'| infeasible if all q_l=1/n:',uni,flush=True)
