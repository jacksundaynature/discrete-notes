"""The window identities of Section 4 and cases 0, 1, 3 and 4 of Lemma 4 of paper.md, in exact integers, on maximal packings of the torus of side L
(random greedy, and greedy completions of planes and blocks).  Fixed seed.  Control: a third of the bars is deleted (lines marked BROKEN)."""
import numpy as np,sys
R=np.random.default_rng(5)
def greedy(m,L,mode):
    T=np.zeros((L,)*3,int);ST=[]   # 0 empty, 1..3 type
    def put(i,p):
        c=[tuple((p[j]+(t if j==i else 0))%L for j in range(3)) for t in range(m)]
        if any(T[x] for x in c): return
        for x in c: T[x]=i+1
        ST.append((i,p))
    if mode!='random':
        for p in np.ndindex(L,L,L):
            x,y,z=p
            if mode=='planes' and (x+z)%m==0 and y%m==0: put(1,p)
            if mode=='blocks' and y%m==0 and (x+z)%m==0 and (y//m+z//m)%2==0: put(1,p)
            if mode=='blocks' and z%m==0 and (x+y)%m==0 and (y//m+z//m)%2==1: put(2,p)
    A=[(i,p) for i in range(3) for p in np.ndindex(L,L,L)]
    for k in R.permutation(len(A)): put(*A[k])
    return T,ST
def run(m,L,mode,kap,tau,s,brk=False):
    T,ST=greedy(m,L,mode)
    if brk:                                            # control: remove a third of the bars
        for (i,p) in ST[::3]:
            for t in range(m): T[tuple((p[j]+(t if j==i else 0))%L for j in range(3))]=0
    N=L**3;w=[sum(np.roll((T>0)&(T!=i+1),-t,axis=i) for t in range(m)) for i in range(3)]
    cells=int((T>0).sum());z=[int((w[i]==0).sum()) for i in range(3)];ex=[int(np.maximum(w[i]-1,0).sum()) for i in range(3)]
    i0=all(z[i]<=(2*m-1)*sum(1 for q in ST if q[0]==i) for i in range(3))
    i1=2*m*cells==sum(int(x.sum()) for x in w) and sum(ex)==2*m*cells-3*N+sum(z)
    # code c1 and the count of (c1(p)=2, c1(p+s e2)=3)
    h2=sum(np.roll(T==2,-t,axis=0) for t in range(m))
    c1=np.where(w[0]==1,np.where(h2==1,2,3),0)
    ev=(c1==2)&(np.roll(c1,-s,axis=1)==3)
    n1=n2=n3=n4=n5=0;K=int(np.ceil((1-kap)*m))
    for x,y,zz in zip(*np.nonzero(ev)):
        xb=next((x+t)%L for t in range(m) if T[(x+t)%L,y,zz]==2)
        xq=next((x+t)%L for t in range(m) if T[(x+t)%L,(y+s)%L,zz]==3)
        g=next((g for g in range(1,m+1) if T[xq,(y+s-g)%L,zz] in (1,3)),None)
        if g is None: n1+=1;continue
        if g<K: n2+=1;continue
        ty=T[xq,(y+s-g)%L,zz]
        if ty==1: n5+=1;continue
        # is row y+s-g inside the bar through (xb,y,zz)?
        a=next(q for q in STB[(xb,zz)] if (y-q)%L<m)
        if (y+s-g-a)%L<m: n4+=1
        else: n3+=1
    return N,cells,i0,i1,ex,z,int(ev.sum()),(n1,n2,n3,n4,n5),[sum(1 for q in ST if q[0]==i) for i in range(3)],T,ST
import collections
def main():
    global STB
    bad=0;tot=0;ctl=0
    for m,L in ((5,15),(6,18),(8,16),(8,20)):
        for mode in ('random','planes','blocks'):
            for brk in (False,True):
                st=R.bit_generator.state
                T,ST=greedy(m,L,mode);STB=collections.defaultdict(list)
                for (i,p) in ST:
                    if i==1: STB[(p[0],p[2])].append(p[1])
                R.bit_generator.state=st
                for kap,tau in ((.25,.25),(.5,.5)):
                    for s in (1,m//2,m-1):
                        R.bit_generator.state=st
                        N,c,i0,i1,ex,z,ev,(n1,n2,n3,n4,n5),nb,_,_=run(m,L,mode,kap,tau,s,brk)
                        K=int(np.ceil((1-kap)*m));t=int(np.ceil(tau*m))
                        A1=n1<=z[1]*m                              # no predecessor
                        A2=n2*(m-K+1)<=ex[1]*m                     # short gap
                        A4=n4<=ex[0]                               # two hits in the window of p''
                        A5=n5*t<=m*(nb[0]*t*(t+m-K+1)+ex[0])       # predecessor of type 1
                        ok=(i0,i1,A1,A2,A4,A5);tot+=not brk;ctl+=brk and not all(ok);bad+=(not brk) and not all(ok)
                        if s==m//2 and kap==.5: print(m,L,mode,'BROKEN' if brk else '','m*density',round(m*c/N,3),'events',ev,(n1,n2,n3,n4,n5),'ok',ok,flush=True)
    print('tests',tot,'failures',bad,'broken packings with a violated inequality',ctl);sys.exit(0 if bad==0 and ctl>0 else 1)
main()
