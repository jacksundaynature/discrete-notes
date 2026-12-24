"""Tests that try to break check_ratio.py: exact identities on real maximal packings, lengths beyond the enumeration
without the shrinking argument, and changed certificates that must fail. Standard library only, exact fractions.
Run from the folder programs. A failed test stops the program with a nonzero exit status."""
import random,sys
from fractions import Fraction as Fr
from check_ratio import *
from test_pair import sparse
def standard(a,b):
    q=a*b+1;return q,q,[('H',[(r,(c+t)%q) for t in range(a)]) for r in range(q) for c in range(q) if (c+a*r)%q==0]+[('V',[((r+t)%q,c) for t in range(b)]) for r in range(q) for c in range(q) if (c+a*r)%q==a]
def grid(H,W,B):
    g=[['.']*W for _ in range(H)]
    for o,cs in B:
        for t,(r,c) in enumerate(cs): assert g[r][c]=='.';e=t==len(cs)-1;g[r][c]=('<' if t==0 else '>' if e else '=') if o=='H' else ('^' if t==0 else 'v' if e else '|')
    return g
def band(ck,a,rho,g):
    M=a-1;H,W=len(g),len(g[0]);r=ck.r;lam=(Fr(r)-rho)/(Fr(r)-Fr(1,r));assert 0<=lam<=1;s=0;low=0;st=[]
    for L in g:
        k0=next(c for c in range(W) if L[c]!='.');x=None;S=[None]*W
        for z in range(2*W):
            c=(k0+z)%W;u=L[c];p=L[c-1];x=(x-1 if p=='.' and x is not None else M-1) if u=='.' else M if u=='<' else (x-1 if x is not None else None) if u in '=>' else None;assert u!='.' or x>=0;S[c]=(p,u,x)
        st.append(S)
    for i in range(H):
        R=[st[(i+j)%H] for j in range(3)]
        for c in range(W):
            A=[q[c] for q in R];B=[q[(c+1)%W] for q in R];co=0
            for u,v in zip(A,B): o=[t for t in row_next(u,M) if t[0]==v[1]];assert len(o)==1 and o[0][1]==v[2];co+=o[0][2]
            n=''.join(q[1] for q in B);assert column_ok(n);ar=(''.join(q[0] for q in A),''.join(q[1] for q in A),tuple(q[2] for q in A),n,tuple(q[2] for q in B),co,M)
            v=[ck.f(j,*ar) for j in (0,1)];low+=min(v)<0;s+=lam*v[0]+(1-lam)*v[1]
    return s,low
def total(ck,a,b,H,W,B):
    g=grid(H,W,B);X=sum(len(c) for _,c in B);T=(a*b+1)*X-(a+b)*H*W;s1,l1=band(ck,a,Fr(a,b),g);s2,l2=band(ck,b,Fr(b,a),[[TR[x] for x in c] for c in zip(*g)])
    assert b*s1+a*s2==6*ck.D*T and T>=0 and l1==l2==0,(a,b,b*s1+a*s2,6*ck.D*T,l1,l2);return T
if __name__=='__main__':
    rng=random.Random(11)
    for fn,prs in (('../data/certificate_ratio2.txt',[(4,4),(4,5),(5,4),(4,8),(8,4),(5,7),(6,6),(7,11),(9,5)]),('../data/certificate_ratio5.txt',[(5,5),(5,6),(5,12),(12,5),(6,20),(25,5),(7,9),(8,17)])):
        cert=load(fn);ck=Check(cert);n=0;z=[]
        for a,b in prs:
            if a*b<=60: assert total(ck,a,b,*standard(a,b))==0;z.append((a,b))
            for tr_ in (0,300):
                H,W=rng.randint(b+2,3*b),rng.randint(a+2,3*a);total(ck,a,b,H,W,sparse(a,b,H,W,rng,tr_));n+=1
        print(fn,'identity b*sum(f) + a*sum(f of the transposed packing) = 6*D*((ab+1)X-(a+b)*cells) and f>=0 on',n,'maximal packings; both sides 0 for the packing S for',z,flush=True)
        for M in (10,11,13): k,mn,eq,neg=ck.base(M);print(f'  without shrinking, length {M+1}: conditions {k}, minimum {mn}, negative {neg}',flush=True);assert neg==0
        h,P,Q,F,S=cert;M0=5;tight=[(i,e) for e in ck.edges(M0) for i in (0,1) if ck.f(i,*e,M0)==0]
        name=lambda e:''.join(e[0][r]+e[1][r]+e[3][r] for r in range(3));orb=lambda p:{p,lr(p),ud(p),lr(ud(p))};out=[]
        bad=lambda c:Check(c).base(M0)[3]
        p=next(name(e) for i,e in tight if name(e) in P and tr(name(e)) not in orb(name(e)));P2=dict(P)
        for x in orb(p): P2[x]=P[x]-1
        for x in orb(tr(p)): P2[x]=P[x]+1
        out.append(('phi0',bad((h,P2,Q,F,S))))
        Q2=dict(Q)
        for x in orb(p): Q2[x]=Q[x]-1
        out.append(('psi',bad((h,P,Q2,F,S))))
        i,e=next((i,e) for i,e in tight if ck.key(*e[:3])!=ck.key(e[1],e[3],e[4]));k=(i,)+ck.key(*e[:3]);F2=dict(F);F2[k]=(F[k][0]-1,)+F[k][1:];out.append(('F',bad((h,P,Q,F2,S))))
        k,sg=next(((i,e[0][:2],e[1][:2],e[3][:2],None if None in e[2][:2] else ck.cl(e[2][0]-e[2][1])),1) for i,e in tight if (e[0][:2],e[1][:2],e[3][:2])!=(e[0][1:],e[1][1:],e[3][1:]) and (i,e[0][:2],e[1][:2],e[3][:2],None if None in e[2][:2] else ck.cl(e[2][0]-e[2][1])) in S)
        S2=dict(S);S2[k]=(S[k][0]-1,)+S[k][1:];out.append(('S',bad((h,P,Q,F,S2))))
        k=(i,)+ck.key(*e[:3]);F2=dict(F);F2[k]=(F[k][0]+M0,F[k][1]-1)+F[k][2:];out.append(('coefficient of M in F (shrinking)',Check((h,P,Q,F2,S)).step(10)[2]))
        out.append(('larger bound',sum(ck.f(i,*e,M0)-1<0 for e in ck.edges(M0) for i in (0,1))))
        h2=dict(h);h2['r']=h['r']+1;out.append(('r replaced by r+1',bad((h2,P,Q,F,S))))
        print('  controls, number of negative values (each must be positive):',out,flush=True);assert all(v>0 for _,v in out)
