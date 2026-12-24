"""exact certificate for a given target density p/q on the window: patterns met by optimal periodic codes are forced tight, the least slack of the others is maximised,
then the tight equations are solved in rationals.  usage: exact.py GRID w h p q OUT LOG(record file with optimal codes)"""
import sys,json,re,ast,time
from math import lcm
from fractions import Fraction as F
from cert2 import *
from scipy.sparse import hstack,eye
def codes(log,p,q):
    return [(ast.literal_eval(b),set(ast.literal_eval(c))) for a,b,c in re.findall(r'^RECORD \w+ (\S+) (\([^)]*\)) (\[.*\])$',open(log).read(),re.M) if F(a)==F(p,q)]
def windows(G,W,L,S):
    a,b,c=L;q=grid(G)[0];S={(i//q%a,i//q//a,i%q) for i in S};inn=lambda v:((v[0]-(v[1]//c)*b)%a,v[1]%c,v[2]) in S
    M={'TRI':[(0,-1,1,1),(0,1,1,0)],'KNG':[(0,-1,1,0),(1,0,0,-1)],'SQR':[(0,-1,1,0),(1,0,0,-1)]}[G];grp={(1,0,0,1)};fr=[(1,0,0,1)]
    while fr:
        x=fr.pop()
        for m in M:
            z=(m[0]*x[0]+m[1]*x[2],m[0]*x[1]+m[1]*x[3],m[2]*x[0]+m[3]*x[2],m[2]*x[1]+m[3]*x[3])
            if z not in grp:grp.add(z);fr.append(z)
    out=set()
    for m in grp:
        for y in range(c):
            for x in range(a):out.add(sum(1<<i for i,v in enumerate(W) if inn((m[0]*v[0]+m[1]*v[1]+x,m[2]*v[0]+m[3]*v[1]+y,v[2]))))
    return out
if __name__=='__main__':
    G=sys.argv[1];w,h,p,q=map(int,sys.argv[2:6]);t0=time.time();W,P,T,rep,red,A,cnt,off=prep(G,w,h);nz=np.nonzero(np.diff(A.indptr))[0];B=A[nz].T.tocsr();c=cnt[rep];lam=F(p*len(W),q)
    tight=set()
    for L,S in codes(sys.argv[7],p,q):
        ws=np.array(sorted(windows(G,W,L,S)),np.uint64);assert np.isin(ws,P).all();can=ws.copy();ix={v:i for i,v in enumerate(W)}
        for s in syms(G,w,h)[1:]:can=np.minimum(can,restrict(ws,[ix[s(v)] for v in W]))
        tight|=set(np.searchsorted(P[rep],np.unique(can)).tolist())
    print('tight from known codes',len(tight),flush=True);n=len(rep);N=len(nz)
    while 1:
        T0=np.array(sorted(tight));o=np.ones(n,bool);o[T0]=False;O=np.nonzero(o)[0]
        # maximise sum of s_p, 0<=s_p<=CAP, slack_p >= s_p ; slack 0 on T0
        CAP=0.05;Aub=hstack([-B[O],eye(len(O))]).tocsr();bub=c[O]-float(lam);Aeq=hstack([B[T0],csr_matrix((len(T0),len(O)))]).tocsr();beq=float(lam)-c[T0]
        z=linprog(np.r_[np.zeros(N),-np.ones(len(O))],A_ub=Aub,b_ub=bub,A_eq=Aeq,b_eq=beq,bounds=[(None,None)]*N+[(0,CAP)]*len(O),method='highs-ipm')
        if z.x is None:sys.exit('no certificate of this value: '+z.message)
        sl=z.x[N:];new=O[sl<1e-6];print('least s',sl.min(),'zero',len(new),'below cap',int((sl<CAP-1e-6).sum()),'t %.1f'%(time.time()-t0),flush=True)
        if len(new)==0:break
        tight|=set(new.tolist())
        if len(new)<len(O)*0.05:
            T0=np.array(sorted(tight));print('tight set',len(T0),'least other slack',sl[sl>=1e-6].min());break
    g=z.x[:N];MT=B[T0].tolil()
    # exact elimination of the tight equations
    piv={};
    for i in range(len(T0)):
        r={j:F(int(v)) for j,v in zip(MT.rows[i],MT.data[i])};b=lam-int(c[T0[i]])
        for j in list(r):
            if j in piv and j in r:
                f=r[j];pr,pb=piv[j]
                for k,v in pr.items():
                    r[k]=r.get(k,0)-f*v
                    if r[k]==0:del r[k]
                b-=f*pb
        if not r:assert b==0,'inconsistent';continue
        j=min(r,key=lambda k:(abs(abs(r[k])-1),k));f=r[j];r={k:v/f for k,v in r.items()};b/=f
        for k0,(pr,pb) in list(piv.items()):
            if j in pr:
                f=pr[j];nr=dict(pr)
                for k,v in r.items():
                    nr[k]=nr.get(k,0)-f*v
                    if nr[k]==0:del nr[k]
                piv[k0]=(nr,pb-f*b)
        piv[j]=(r,b)
    dens=1
    for r,b in piv.values():
        for v in r.values():dens=lcm(dens,v.denominator)
        dens=lcm(dens,b.denominator)
    print('equations',len(T0),'rank',len(piv),'denominators',dens,flush=True)
    for d in list(range(1,61))+[100,200,500,1000,10000]:
        x=[F(int(round(v*d)),d) for v in g]
        for j,(r,b) in piv.items():x[j]=b-sum(v*x[k] for k,v in r.items() if k!=j)
        D=lcm(*[v.denominator for v in x],1);y=np.zeros(off,np.int64);y[nz]=[int(v*D) for v in x];L,gg=value(D,y,cnt,T,red);val=F(L,D*len(W))
        if val==F(p,q):break
    print('certified',val,'D',D,'free rounding 1/%d'%d,'max |g|',max(abs(y)),'t %.1f'%(time.time()-t0));json.dump(dict(grid=G,w=w,h=h,D=D,L=L,bound=str(val),gx={str(int(k)):int(v) for k,v in zip(T[0][1],gg[0]) if v},gy={str(int(k)):int(v) for k,v in zip(T[1][1],gg[1]) if v}),open(sys.argv[6],'w'))
