# For every two-terminal series-parallel network with m edges: build the pivot flip graphs
# on spanning trees (T) and on s-t separating spanning 2-forests (F); test Hamiltonian
# connectivity (laceability if bipartite).
import itertools,sys,time,random
def nets(M):
    L={1:['e']}
    for m in range(2,M+1):
        s=set()
        for i in range(1,m):
            for a in L[i]:
                for b in L[m-i]:
                    s.add(('S',a,b) ); s.add(('P',a,b))
        L[m]=list(s)
    return L
def build(t):
    E=[];nv=[2]
    def go(t,s,u):
        if t=='e':E.append((s,u));return
        if t[0]=='P':go(t[1],s,u);go(t[2],s,u)
        else:
            m=nv[0];nv[0]+=1;go(t[1],s,m);go(t[2],m,u)
    go(t,0,1);return nv[0],E
def canon(t):
    if t=='e':return 'e'
    k=t[0]
    def flat(x):
        if x!='e' and x[0]==k:return flat(x[1])+flat(x[2])
        return [canon(x)]
    c=flat(t)
    if k=='P': c.sort()
    else: c=min(c,c[::-1])   # reversal of a chain (heuristic dedup)
    return k+'('+','.join(c)+')'
def forests(n,E,two):
    k=n-1-(1 if two else 0);res=[]
    for S in itertools.combinations(range(len(E)),k):
        p=list(range(n))
        def f(x):
            while p[x]!=x:p[x]=p[p[x]];x=p[x]
            return x
        ok=True
        for i in S:
            a,b=f(E[i][0]),f(E[i][1])
            if a==b:ok=False;break
            p[a]=b
        if ok and (not two or f(0)!=f(1)):res.append(sum(1<<i for i in S))
    return res
def flip(E,V):
    N=len(V);A=[0]*N
    for i in range(N):
        for j in range(i+1,N):
            d=V[i]^V[j]
            if bin(d).count('1')==2:
                a=(d&-d).bit_length()-1;b=d.bit_length()-1
                if set(E[a])&set(E[b]):A[i]|=1<<j;A[j]|=1<<i
    return A
def bip(A):
    col={0:0};st=[0]
    while st:
        x=st.pop();y=A[x]
        while y:
            j=(y&-y).bit_length()-1;y&=y-1
            if j not in col:col[j]=1-col[x];st.append(j)
            elif col[j]==col[x]:return None
    return col
def bits(x):
    while x:
        b=x&-x;yield b.bit_length()-1;x^=b
def hpath(A,s,t,limit=200000,tries=5):
    N=len(A);full=(1<<N)-1
    for tr in range(tries):
        cnt=[0]
        def dfs(v,un):
            if not un:return v==t
            cnt[0]+=1
            if cnt[0]>limit:raise TimeoutError
            if v==t:return False
            # connectivity and dead-end pruning
            seen=1<<t;fr=1<<t
            while fr:
                nx=0
                for x in bits(fr):nx|=A[x]
                fr=nx&un&~seen;seen|=fr
            if seen!=un:return False
            c=[]
            forced=None
            for u in bits(A[v]&un):
                if u==t and un!=(1<<t):continue
                d=bin(A[u]&un).count('1')
                if d==0 and u!=t:
                    if un!=(1<<u):return False
                if d==1 and u!=t: forced=u
                c.append((d,random.random(),u))
            if forced is not None:c=[(0,0,forced)]
            c.sort()
            for _,_,u in c:
                if dfs(u,un&~(1<<u)):return True
            return False
        try:return dfs(s,full&~(1<<s))
        except TimeoutError:pass
    return None
def check(A):
    N=len(A)
    if N<=1:return 'ok',None
    col=bip(A)
    for s in range(N):
        for t in range(s+1,N):
            if col and N>2 and col[s]==col[t]:continue
            r=hpath(A,s,t)
            if r is not True:return ('FAIL' if r is False else 'unknown'),(s,t)
    return ('lace' if col else 'ok'),None
if __name__=='__main__':
    sys.setrecursionlimit(10000)
    M=int(sys.argv[1]);L=nets(M);seen=set();T0=time.time()
    for m in range(1,M+1):
        st={}
        for t in L[m]:
            c=canon(t)
            if c in seen:continue
            seen.add(c);n,E=build(t)
            for two in (False,True):
                V=forests(n,E,two)
                if len(V)>int(sys.argv[2]):st['skip']=st.get('skip',0)+1;continue
                A=flip(E,V);r,w=check(A)
                st[r]=st.get(r,0)+1
                if r in('FAIL','unknown'):print(r,c,'2F' if two else 'T',len(V),w,flush=True)
        print('m',m,st,'t=%.0f'%(time.time()-T0),flush=True)
