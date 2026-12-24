"""Tests of check_fixed_b.cpp and its certificates. Standard library only; integers and fractions only.
The steps and their costs come from the functions of check_ratio.py; the evaluation of the certificate is written separately here.
Usage: python3 test_fixed_b.py CERTIFICATE b amin amax [CERTIFICATE b amin amax ...]"""
import sys,random,itertools
from fractions import Fraction as Fr
from check_ratio import row_next,row_states,column_ok,COL,free,lr,ud,tr,TR,Check
K=2
class Cert:
    def __init__(s,fn,b,lo,hi):
        s.b,s.lo,s.hi=b,lo,hi;s.X0={};s.X1={};s.F={};s.S={}
        for l in open(fn):
            t=l.split()
            if t[0]=='#': h=dict(z.split('=') for z in t[1:]);s.D,s.L=int(h['D']),int(h['r'])
            elif t[0] in 'PQ':
                for x in {t[1],lr(t[1]),ud(t[1]),lr(ud(t[1]))}: assert (s.X0 if t[0]=='P' else s.X1).setdefault(x,int(t[2]))==int(t[2])
            else:
                n=5 if t[0]=='F' else 6;d=s.F if t[0]=='F' else s.S;assert tuple(t[1:n]) not in d;d[tuple(t[1:n])]=tuple(map(int,t[n:]))
    def cls(s,x):
        o=[f'{i}{j}:{max(-K,min(K,x[i]-x[j]))}' for i,j in ((0,1),(0,2),(1,2)) if x[i] is not None and x[j] is not None];return ','.join(o) or '-'
    def pot(s,k,p,c,x,M):
        v=s.F[k,p,c,s.cls(x)];return v[0]+v[1]*M+sum(v[2+r]*x[r] for r in range(3) if free(p[r],c[r]))
    def two(s,k,p,c,x,n,M):
        g='-' if None in x else str(max(-K,min(K,x[0]-x[1])));v=s.S.get((k,p,c,n,g),(0,0,0,0));return v[0]+v[1]*M+sum(v[2+r]*x[r] for r in (0,1) if free(p[r],c[r]))
    def f(s,k,e,M,u0,u1,turn): # table number k; pattern terms u0*xi0 + u1*L*xi1 (of the transposed pattern if turn)
        p,c,x,n,y,co=e;q=''.join(p[r]+c[r]+n[r] for r in range(3));q=tr(q) if turn else q
        return s.D*co+u0*s.X0[q]+u1*s.L*s.X1[q]+s.two(k,p[:2],c[:2],x[:2],n[:2],M)-s.two(k,p[1:],c[1:],x[1:],n[1:],M)+s.pot(k,p,c,x,M)-s.pot(k,c,n,y,M)
    def row(s,e,a): return s.f('0',e,a-1,a,1,False)
    def col(s,e,end): a=(s.hi,s.lo)[end];return s.f('12'[end],e,s.b-1,-s.b,-Fr(s.b,a),True)
EDGES=object.__new__(Check)
def places(a,b,H,W): return [('H',tuple((r,(c+t)%W) for t in range(a))) for r in range(H) for c in range(W)]+[('V',tuple(((r+t)%H,c) for t in range(b))) for r in range(H) for c in range(W)]
def fill(pl,own,rng):
    pl=list(pl);rng.shuffle(pl);o=[]
    for p in pl:
        if not any(x in own for x in p[1]):
            o.append(p)
            for x in p[1]: own[x]=p
    return o
def standard(a,b):
    N=a*b+1;return N,N,[p for p in places(a,b,N,N) if (p[1][0][1]+a*p[1][0][0])%N==(0 if p[0]=='H' else a)]
def grid(H,W,B):
    g=[['.']*W for _ in range(H)]
    for o,cs in B:
        for t,(r,c) in enumerate(cs): assert g[r][c]=='.';e=t==len(cs)-1;g[r][c]=('<' if t==0 else '>' if e else '=') if o=='H' else ('^' if t==0 else 'v' if e else '|')
    return g
def band(g,a,fun): # sum of fun(step) over all strips of three rows, horizontal bars of length a
    M=a-1;H,W=len(g),len(g[0]);st=[];s=low=0
    for L in g:
        k0=next(c for c in range(W) if L[c]!='.');x=None;S=[None]*W
        for z in range(2*W):
            c=(k0+z)%W;u=L[c];p=L[c-1];x=(x-1 if p=='.' and x is not None else M-1) if u=='.' else M if u=='<' else (x-1 if x is not None else None) if u in '=>' else None;assert u!='.' or x>=0;S[c]=(p,u,x)
        st.append(S)
    for i in range(H):
        for c in range(W):
            A=[st[(i+j)%H][c] for j in range(3)];B=[st[(i+j)%H][(c+1)%W] for j in range(3)];co=0
            for u,v in zip(A,B): o=[t for t in row_next(u,M) if t[0]==v[1]];assert len(o)==1 and o[0][1]==v[2];co+=o[0][2]
            n=''.join(v[1] for v in B);assert column_ok(n);v,mn=fun((''.join(u[0] for u in A),''.join(u[1] for u in A),tuple(u[2] for u in A),n,tuple(u[2] for u in B),co));s+=v;low+=mn<0
    return s,low
def total(ck,a,H,W,B): # compares the sums of both sides for a maximal packing with horizontal bars a, vertical bars b
    b=ck.b;g=grid(H,W,B);X=sum(len(c) for _,c in B);T=(a*b+1)*X-(a+b)*H*W
    lam=(Fr(1,ck.lo)-Fr(1,a))/(Fr(1,ck.lo)-Fr(1,ck.hi));assert 0<=lam<=1 # 1/a = lam/hi+(1-lam)/lo
    def rowf(e): v=ck.row(e,a);return v,v
    def colf(e): v=ck.col(e,0),ck.col(e,1);return lam*v[0]+(1-lam)*v[1],min(v)
    s1,l1=band(g,a,rowf);s2,l2=band([[TR[x] for x in c] for c in zip(*g)],b,colf)
    assert b*s1+a*s2==6*ck.D*T and T>=0 and l1==l2==0,(a,b,b*s1+a*s2,6*ck.D*T,l1,l2);return T
def main(fn,b,lo,hi):
    rng=random.Random(7);ck=Cert(fn,b,lo,hi);n=0;Ts=[]
    for a in sorted({lo,lo+1,(lo+hi)//2,hi}):
        if a*b<=100: assert total(ck,a,*standard(a,b))==0;Ts.append(a)
        for _ in range(2):
            H,W=rng.randint(b+2,3*b),rng.randint(a+2,2*a);own={};total(ck,a,H,W,fill(places(a,b,H,W),own,rng));n+=1
    print(fn,f'b={b} {lo}<=a<={hi}:',n,'maximal packings with b*sum(f) + a*sum(f^T) = 6*D*T exactly, no negative step. T=0 for the packing S: a =',Ts,flush=True)
    E=list(EDGES.edges(b-1));
    for end in (0,1): v=[ck.col(e,end) for e in E];print(f'  columns alpha=1/{(hi,lo)[end]}: conditions {len(v)} minimum {min(v)} zeros {v.count(0)} negative {sum(x<0 for x in v)}',flush=True);assert min(v)>=0
    if lo<=12:
        E=list(EDGES.edges(lo-1));v=[ck.row(e,lo) for e in E];print(f'  rows length {lo}: conditions {len(v)} minimum {min(v)} zeros {v.count(0)} negative {sum(x<0 for x in v)}',flush=True);assert min(v)>=0
        tight=[e for e,x in zip(E,v) if x==0];out=[];name=lambda e:''.join(e[0][r]+e[1][r]+e[3][r] for r in range(3)) # control: lower by 1 a value used by steps with equality
        neg=lambda:sum(ck.row(e,lo)<0 for e in tight)
        for nm,d in (('xi0',ck.X0),('xi1',ck.X1)):
            p=name(tight[0]);old=dict(d)
            for x in {p,lr(p),ud(p),lr(ud(p))}: d[x]-=1
            out.append((nm,neg()));d.clear();d.update(old)
        e=next(e for e in tight if (e[0],e[1],ck.cls(e[2]))!=(e[1],e[3],ck.cls(e[4])));k=('0',e[0],e[1],ck.cls(e[2]));old=ck.F[k];ck.F[k]=(old[0]-1,)+old[1:];out.append(('F',neg()));ck.F[k]=old
        k=next(k for e in tight if (e[0][:2],e[1][:2],e[3][:2])!=(e[0][1:],e[1][1:],e[3][1:]) for k in [('0',e[0][:2],e[1][:2],e[3][:2],'-' if None in e[2][:2] else str(max(-K,min(K,e[2][0]-e[2][1]))))] if k in ck.S);old=ck.S[k];ck.S[k]=(old[0]-1,)+old[1:];out.append(('S',neg()));ck.S[k]=old
        print('  control (number of negative steps after lowering by 1 a value used by steps with equality; all must be positive):',out,flush=True);assert all(x>0 for _,x in out)
if __name__=='__main__':
    A=sys.argv[1:]
    for i in range(0,len(A),4): main(A[i],*map(int,A[i+1:i+4]))
