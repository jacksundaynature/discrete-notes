"""Checks place by place the lists (set of L, set of R, set of u) -> letter in the proofs of Section 4 of the paper, and that exactly one case applies at each place."""
from rowcheck import T,state,out,states,init_rows
A='0123'
def chk(name,G,U,r,K,cases,st):
    k=K-1
    for x in range(K):
        L=G[r][x-1] if x else G[r-1][k]; R=G[r-1][x+1] if x<k else G[r][0]; u=U[r][x]
        hit=[c for c in cases if c[0](x)]
        st[0]+=1
        if len(hit)!=1 or L not in hit[0][1] or R not in hit[0][2] or u not in hit[0][3] or G[r][x]!=hit[0][4]: st[1].append((name,K,r,x,L,R,u,G[r][x],len(hit)))
        elif next(c for c in A if c not in (L,R,u))!=G[r][x]: st[1].append(('mex',name))
def lemma1(m,st):
    k=2*m;K=k+1;n=m+6; od=lambda x:x%2==1; ev=lambda x:x%2==0
    for X in states(m):
        for e in (1,-1):
            U=state(X,m,n);G=out(X,e,m,n)
            if X[0]=='O':
                i=X[1]
                if e==1:
                    chk('41-1',G,U,1,K,[(lambda x:x==0,'0','2','2','1'),(lambda x:x==1,'1','0','3','2'),(lambda x:x==2,'2','1','2','0'),(lambda x:x>=3 and od(x),'0','0','30','1'),(lambda x:x>=4 and ev(x),'1','1','21','0')],st)
                    c=[(lambda x:x==2*i,'2','1','2','0'),(lambda x:od(x) and x>2*i,'0','0','0','1'),(lambda x:ev(x) and x>2*i,'1','1','1','0')]
                    chk('41-2',G,U,2,K,[(lambda x:x==0,'0','2','0','1'),(lambda x:od(x) and x<2*i,'13','0','1','2'),(lambda x:ev(x) and 2<=x<=2*i-2,'2','1','0','3')]+c,st)
                else:
                    chk('42-1',G,U,1,K,[(lambda x:x==0,'2','1','2','0'),(od,'0','02','30','1'),(lambda x:ev(x) and 2<=x<k,'1','1','21','0'),(lambda x:x==k,'1','0','1','2')],st)
                    chk('42-2',G,U,2,K,[(lambda x:x==0,'2','1','0','3'),(lambda x:od(x) and x<2*i,'3','0','1','2'),(lambda x:ev(x) and 2<=x<=2*i-2,'2','1','0','3'),(lambda x:x==2*i,'2','1','2','0'),(lambda x:od(x) and x>2*i,'0','02','0','1'),(lambda x:ev(x) and 2*i<x<k,'1','1','1','0'),(lambda x:x==k,'1','3','1','0')],st)
                    c=[(lambda x:x==2*i,'2','1','2','0'),(lambda x:od(x) and x>2*i,'0','0','0','1'),(lambda x:ev(x) and x>2*i,'1','1','1','0')]
                chk('4x-3',G,U,3,K,[(lambda x:x==0,'0','2','0','1'),(lambda x:od(x) and x<=2*i-3,'1','3','1','0'),(lambda x:ev(x) and 2<=x<=2*i-2,'0','2','0','1'),(lambda x:x==2*i-1,'1','0','1','2')]+c,st)
            elif X[0]=='S':
                _,i,u=X
                if e==1: chk('43+',G,U,1,K,[(lambda x:x==0,'0','2','2','1'),(lambda x:x==1,'1','0','03','2'),(lambda x:x==2,'2','1','123','0'),(lambda x:od(x) and x>=3,'0','0','023','1'),(lambda x:ev(x) and 4<=x<k,'1','1','123','0'),(lambda x:x==k,'1','1','0','2')],st)
                else: chk('43-',G,U,1,K,[(lambda x:x==0,'2','1','2','0'),(od,'0','02','023','1'),(lambda x:ev(x) and 2<=x<k,'1','1','123','0'),(lambda x:x==k,'1','0','0','2')],st)
                for r in range(2,u+2):
                    p=2*(m-r+1)
                    chk('44a',G,U,r,K,[(lambda x:ev(x) and x<p,'12','123','123','0'),(lambda x:od(x) and x<p,'0','0','023','1'),(lambda x:x==p,'1','1','0','2'),(lambda x:od(x) and x>p,'21','21','1','0'),(lambda x:ev(x) and x>p,'0','0','0','1')],st)
                if u<m-i:
                    q=2*(m-u)-2
                    chk('44b',G,U,u+2,K,[(lambda x:ev(x) and x<2*i,'12','123','1','0'),(lambda x:od(x) and x<2*i,'0','0','023','1'),(lambda x:ev(x) and 2*i<=x<=q,'13','1','0','2'),(lambda x:od(x) and 2*i<x<q,'2','0','1','3'),(lambda x:od(x) and x>q,'21','21','1','0'),(lambda x:ev(x) and x>q,'0','0','0','1')],st)
                    chk('44c',G,U,u+3,K,[(lambda x:ev(x) and x<2*i,'1','1','1','0'),(lambda x:od(x) and x<2*i,'0','02','02','1'),(lambda x:x==2*i,'1','30','0','2'),(lambda x:od(x) and x>2*i,'21','21','1','0'),(lambda x:ev(x) and x>2*i,'0','30','0','1')],st)
                if i==m and e==1: chk('44d',G,U,2,K,[(lambda x:x==0,'2','2','1','0'),(od,'0','02','02','1'),(lambda x:ev(x) and 2<=x<k,'1','1','1','0'),(lambda x:x==k,'1','0','0','2')],st)
def lemma2(m,st):
    k=2*m;K=k+1; od=lambda x:x%2==1; ev=lambda x:x%2==0
    for P in range(1,K):
        if P==k-1: continue
        G=[T(P,m)]+init_rows(P,m,5);U=[None]+[T(k,m)]*5
        if P%2:
            t=(P-1)//2
            chk('5o0',G,U,1,K,[(lambda x:ev(x) and x<=2*t,'0','02','0','1'),(lambda x:od(x) and x<P,'1','1','1','0'),(lambda x:od(x) and x>=P,'13','0','1','2'),(lambda x:ev(x) and P<x<k,'2','1','0','3'),(lambda x:x==k,'2','1','2','0')],st)
            chk('5o1',G,U,2,K,[(lambda x:ev(x) and x<k,'0','02','0','1'),(lambda x:od(x) and x<=k-3,'1','13','1','0'),(lambda x:x==k-1,'1','0','1','2'),(lambda x:x==k,'2','1','2','0')],st)
        elif P<k:
            t=P//2
            chk('5e0',G,U,1,K,[(lambda x:ev(x) and x<=2*t-2,'13','1','0','2'),(lambda x:od(x) and x<=2*t-3,'2','0','1','3'),(lambda x:od(x) and x>=2*t-1,'21','21','1','0'),(lambda x:ev(x) and P<=x<k,'0','0','0','1'),(lambda x:x==k,'0','2','2','1')],st)
            chk('5e1',G,U,2,K,[(lambda x:x==0,'1','30','0','2'),(od,'21','21','1','0'),(lambda x:ev(x) and 2<=x<k,'0','30','0','1'),(lambda x:x==k,'0','2','2','1')],st)
        else:
            chk('5k0',G,U,1,K,[(lambda x:ev(x) and x<k,'2','1','0','3'),(lambda x:od(x) and x<=k-3,'3','0','1','2'),(lambda x:x==k-1,'3','2','1','0'),(lambda x:x==k,'0','3','2','1')],st)
            chk('5k1',G,U,2,K,[(lambda x:x==0,'1','2','0','3'),(od,'31','31','1','0'),(lambda x:ev(x) and 2<=x<k,'0','20','0','1'),(lambda x:x==k,'0','3','2','1')],st)
            chk('5k2',G,U,3,K,[(lambda x:x==0,'1','0','0','2'),(od,'21','1','1','0'),(lambda x:ev(x) and 2<=x<k,'0','0','0','1'),(lambda x:x==k,'0','2','2','1')],st)
st=[0,[]]
for m in range(2,17): lemma1(m,st); lemma2(m,st)
print('places',st[0],'differences from the lists',len(st[1])); seen=set()
for z in st[1]:
    if z[0] not in seen: seen.add(z[0]); print('  (case,K,row,x,L,R,u,G,hits)',z)
