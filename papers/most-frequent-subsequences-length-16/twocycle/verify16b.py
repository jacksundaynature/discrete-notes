# Period 16, the cyclic shifts for which the conjecture holds. Standard library only; interval arithmetic of verify16.py.
#  case 1: hypotheses of Theorem D(2) for one dominant cycle J.   case 2: the shifted word is fixed by a symmetry that exchanges the cycles, and the strict inequalities hold for both cycles.
#  case 3: the six shifts of verify16.py where the chain value s is exceeded by a finite word: A_i=S, G_ij=f y_i, A_i G_ij=s_A<A_j, G_ij B_j=s_B<B_i.
import json,os,sys,copy
from fractions import Fraction as F
from verify16 import *
from verify16 import root,eig,mats,symmetric,rot,side,O,one,Z,Q,dot,sc,I
co=lambda u:u.translate(str.maketrans('01','10')); SYM=(co,lambda u:u[::-1],lambda u:co(u)[::-1])
def bounds(M,w,vs,L,Y,C,T):
    p=len(w); up={}; put=lambda key,x:up.__setitem__(key,min(up.get(key,x),x)); th=0
    E=lambda k:[one if r==(k-1)%p else Z for r in range(p)]; B=lambda k:[T if k and r+1>k else one for r in range(p)]
    for c in C['certs']:
        lf=c['side']=='L'; g=Q(c['g'],10**12); act=M.row if lf else M.col; X=L if lf else Y; V=[];ex=set()
        for j,v in enumerate(vs):
            z=sc(g,X[j]) if j else X[j]
            for ch in (v[::-1] if lf else v): ex.add((len(V),int(ch))); V.append(z); z=act(int(ch),z)
        V+=[[Q(x,2**50) for x in u] for u in c['extra']]; assert all(x.l>=0 for v in V for x in v) and all(any(v[r].l>0 for v in V) for r in range(p)),'sign'
        need={(i,a) for i in range(len(V)) for a in (0,1)}-ex
        for i,a,cc in c['comb']:
            assert (i,a) in need,'edge'; need.discard((i,a)); assert all(x>=0 for _,x in cc); tot=sum(x for _,x in cc); assert tot<2**50,'coefficient sum'; th=max(th,tot); lhs=act(a,V[i])
            for r in range(p): assert lhs[r].h<=sum((Q(x,2**50)*V[j][r]).l for j,x in cc),'domination'
        assert not need,'missing edge'; mx=lambda f:max(dot(f,v).h for v in V); dv=lambda x:(I(x)*g.inv()).h; n='A' if lf else 'B'
        for k in range(p): x=mx((E if lf else B)(k)); put((n,0,k),x); put((n,1,k),dv(x))
        if lf: put('G10',mx(Y[1])); put('G01',dv(mx(Y[0])))      # sup l_0 A_u y_1 ; sup l_1 A_u y_0
        else: put('G01',mx(L[1])); put('G10',dv(mx(L[0])))
    return up,th,E,B
def excess(M,z0,ua,vi,c,li,yi,lj,R=30):                          # lower and upper bound of max_r (a_r-s)/s
    f=M.rword(c,lj); z=M.word(ua,z0); S=dot(li,z); s=dot(f,yi)*S; lo=None; hi=F(0)
    for r in range(R): x=dot(f,z)-s; lo=F(x.l,s.h) if x.l>0 and (lo is None or F(x.l,s.h)>lo) else lo; hi=max(hi,F(x.h,s.l)); z=M.word(vi,z)
    assert lo is not None; m=max(F(a.h,(S*b).l) for a,b in zip(z,yi) if a.h)-1; return lo,max(hi,m)
def main(CB,C16,say=print,only=None):
    chain={(c['w'],s['k']):(c,d,s) for c in C16['classes'] for d in c['dirs'] for s in d['shifts']}; res={}
    for ci,C in enumerate(CB):
        if only is not None and ci not in only: continue
        w,vs=C['w'],C['vs']; p=len(w); assert symmetric(w,vs) and not rot(vs[0],vs[1]) and all(v[-1]=='1' for v in vs); T=root(w,vs[0],C['T']); M=mats(w,T); L=[];Y=[]
        for v in vs: y=eig(M,w,v,False); y=sc(sum(y,Z).inv(),y); l=eig(M,w,v,True); Y.append(y); L.append(sc(dot(l,y).inv(),l))
        up,th,E,B=bounds(M,w,vs,L,Y,C,T); U=lambda key:I(up[key]); lt=lambda a,b:a.h<b.l; say(w,vs,'theta %.7f G01<=%.6f G10<=%.6f product<=%.6f'%(th/2**50,up['G01']/O,up['G10']/O,(U('G01')*U('G10')).h/O))
        for k in range(p):
            sh=w[k:]+w[:k]; selfsym=any(g(sh)==sh and rot(g(vs[0]),vs[1]) for g in SYM)
            if (w,k) in chain:
                cl,d,s=chain[w,k]; i,j=vs.index(d['i']),vs.index(d['j']); g=Q(d['g'],10**12); a=side(M,E(k),s['ua'],d['i'],d['c'],d['j'],L[i],Y[i],L[j],Y[j],None if cl['modes'][d['i']] is None else [tuple(x) for x in cl['modes'][d['i']]],d['start'],g)
                b=side(M.T(),B(k),s['ub'][::-1],d['j'][::-1],d['c'][::-1],d['i'][::-1],Y[j],L[j],Y[i],L[i],None if cl['modes'][d['j']] is None else [(y,x,m) for x,y,m in cl['modes'][d['j']]],d['end'],g)
                if a[3][0]=='below': assert b[3][0]=='below'; res[sh]='fails'; continue
                assert a[3][0]==b[3][0]=='above'; la,ha=excess(M,E(k),s['ua'],d['i'],d['c'],L[i],Y[i],L[j]); lb,hb=excess(M.T(),B(k),s['ub'][::-1],d['j'][::-1],d['c'][::-1],Y[j],L[j],Y[i]); pr=F((U('G01')*U('G10')).h,O)
                assert pr*(1+ha)<1 and pr*(1+hb)<1; J=i if lb>ha else j if la>hb else None; assert J is not None or selfsym,'tie'
                res[sh]='holds (3)'; say('  k=%2d %s holds, case 3, %s; excess start [%.3e,%.3e], end [%.3e,%.3e]'%(k,sh,'both cycles, word fixed by a symmetry' if J is None else 'dominant '+vs[J],la,ha,lb,hb)); continue
            W=C['words'][k]; A=[dot(L[j],M.word(W[j],E(k))) for j in (0,1)]; Bv=[dot(B(k),M.word(W[2+j],Y[j])) for j in (0,1)]
            def strict(J): i=1-J; return [(U(('A',i,k))*U('G%d%d'%(i,J)),A[J]),(U('G%d%d'%(J,i))*U(('B',i,k)),Bv[J])]
            J=None
            for q in (0,1):
                if lt(U(('A',1-q,k))*U(('B',1-q,k)),A[q]*Bv[q]): J=q
            r=strict(J) if J is not None else strict(0)+strict(1); assert J is not None or selfsym,('undecided',k,[ (U(('A',1-q,k))*U(('B',1-q,k))).h/(A[q]*Bv[q]).l-1 for q in (0,1)])
            if J is not None: r.append((U(('A',1-J,k))*U(('B',1-J,k)),A[J]*Bv[J]))
            assert all(lt(x,y) for x,y in r),('not strict',k,[x.h/y.l for x,y in r]); res[sh]='holds (1)' if J is not None else 'holds (2)'
            say('  k=%2d %s holds, case %d, %s; largest ratio %.7f'%(k,sh,1 if J is not None else 2,'dominant '+vs[J] if J is not None else 'both cycles, word fixed by a symmetry',max(x.h/y.l for x,y in r)))
    return res
if __name__=='__main__':
    H=os.path.dirname(os.path.abspath(__file__)); R=main(json.load(open(H+'/cert16b.json')),json.load(open(H+'/cert16.json')))
    from collections import Counter
    print(len(R),'shifts:',dict(Counter(R.values()))); print('fails:',[s for s,k in R.items() if k=='fails'])
