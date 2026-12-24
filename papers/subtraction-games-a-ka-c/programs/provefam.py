import sys,math,json
from fractions import Fraction as Fr
from param import *
from family import infer,expand,length
from runfam import build
def endpoints(T,k):
    """end points of the parts: (coefficient of q in units of h, form)"""
    al=0;F=(0,0,0);pts=[(0,F)]
    for sg in T:
        if sg[0]=='L':
            for l,G in sg[1]: F=fadd(F,G); pts.append((al,F))
        else:
            L=(0,0,0)
            for l,G in sg[1]: L=fadd(L,G)
            x,y=sg[2]; al+=x; F=fadd(F,fmul(y,L)); pts.append((al,F))
    return pts
def shiftT(pts,al0,F0): return [(al+al0,fadd(F,F0)) for al,F in pts]
def Qbound(T_all,k,j,R,qmin):
    h=(k+1,0,0); E=set(endpoints(T_all,k)); cuts=set()
    for al,F in E:
        for d in ((0,(0,0,0)),(0,(1,0,0)),(0,(k,0,0)),(1,(j,1,0))): cuts.add((al+d[0],fadd(F,d[1])))
    best=Fr(qmin)
    cl=list(cuts)
    for al1,K1 in cl:
        for al2,K2 in cl:
            if al1<al2:
                N=fsub(fadd(h,K1),K2)   # q >= N/((al2-al1) h)
                B,C,D=N; vals=[(B*a+C*x+D)/((k+1)*a) for a,x in R.verts()]+[(B+C*l)/(k+1) for u,l in R.rec()]
                best=max(best,max(vals)/(al2-al1))
    return math.ceil(best)
def merged_cyclic(runs,R):
    out=[]
    for l,F in runs:
        if out and out[-1][0]==l: out[-1]=(l,fadd(out[-1][1],F))
        else: out.append((l,F))
    if len(out)>1 and out[0][0]==out[-1][0]: out[0]=(out[0][0],fadd(out[0][1],out[-1][1])); out.pop()
    return out
def unique_run(runs,R):
    M=merged_cyclic(runs,R)
    for i,(l,F) in enumerate(M):
        ok=True
        for t,(l2,F2) in enumerate(M):
            if t==i or l2!=l: continue
            try:
                if R.sign(fsub(F,F2))==0: ok=False;break
            except Split: ok=False;break
        if ok: return (l,F)
    return None
def prove_region(k,j,U,V,R,qmin):
    moves=lambda q:[(1,0,0),(k,0,0),((k+1)*q+j,1,0)]
    T_all=U+V+V
    for sg in T_all:
        for l,G in sg[1]:
            if not R.nonneg(fsub(G,(0,0,1))): raise Fail(f'run length <1 {G}')
        if sg[0]=='P':
            x,y=sg[2]
            if x*qmin+y<0: raise Fail('neg count')
            L=(0,0,0)
            for l,G in sg[1]: L=fadd(L,G)
            try: z=R.sign(fsub(L,(k+1,0,0)))
            except Split: z=None
            if z!=0: raise Fail('block length != h')
    Q0=Qbound(T_all,k,j,R,qmin)
    pieces=[]
    for q in range(qmin,Q0+1):
        pieces.append((q,verify(expand(T_all,q,k),moves(q),R)))
    # Lemma 1: |V|>=c
    alV,FV=length(V,k)
    if alV<1: raise Fail('|V| slope')
    G=fsub(fadd(fmul((alV-1)*qmin,(k+1,0,0)),FV),(j,1,0))
    if not R.nonneg(G): raise Fail('|V|<c')
    return Q0,pieces
def minimality(k,j,U,V,R,qmin,Q0,const):
    res={}
    if const:
        assert len(V)==1 and V[0][0]=='P'
        blk=V[0][1]; n=len(blk)
        per=None
        for t in range(1,n+1):
            if n%t: continue
            if all(blk[i][0]==blk[(i+t)%n][0] and R.sign(fsub(blk[i][1],blk[(i+t)%n][1]))==0 for i in range(n)):
                per=t;break
        L=(0,0,0)
        for l,G in blk[:per]: L=fadd(L,G)
        res['p']=('const',L); last_tail=None
        # letter at l-1+p = last letter of the first per letters of the block
        tail_letter=blk[per-1][0]
    else:
        for q in range(qmin,Q0+3):
            u=unique_run(expand(V,q,k),R)
            if u is None: raise Fail(f'no unique run q={q}')
            if q==Q0+2:
                if any(sg[0]=='P' and sg[2][0]*q+sg[2][1]<2 for sg in V): raise Fail('counts<2')
        res['marker']=u
        tail_letter=V[-1][1][-1][0]
        alV,FV=length(V,k); res['p']=('lin',alV,fsub(FV,fmul(alV,(j,1,0))))
    alU,FU=length(U,k); res['l']=(alU,fsub(FU,fmul(alU,(j,1,0))))
    if U:
        if U[-1][1][-1][0]==tail_letter: raise Fail('preperiod mismatch letter equal')
    return res
if __name__=='__main__':
    k,j=int(sys.argv[1]),int(sys.argv[2]); band=tuple(map(Fr,sys.argv[3].split(',')))
    asamp=list(map(int,sys.argv[4].split(','))); qs=list(map(int,sys.argv[5].split(','))); a0=int(sys.argv[6])
    S=build(k,j,band,asamp,qs)
    U,e1=infer({key:{q:S[key][q][0] for q in qs} for key in S},qs)
    V,e2=infer({key:{q:S[key][q][1] for q in qs} for key in S},qs)
    if not U and U!=[] or V is None: print('infer fail',e1,e2); sys.exit()
    const=S[list(S)[0]][qs[0]][2]
    R=Region(a0,None,*band)
    for qmin in range(1,max(qs)+1):
        try:
            Q0,pieces=prove_region(k,j,U,V,R,qmin); break
        except Fail as e: last=e
    else: print('prove fail',last); sys.exit()
    m=minimality(k,j,U,V,R,qmin,Q0,const)
    print('PROVED',R,'qmin',qmin,'Q0',Q0,'pieces',sum(len(p) for q,p in pieces),'checks',sum(n for q,p in pieces for _,n in p))
    print(' ℓ =',m['l'][0],'c +',m['l'][1],' p =',m['p'],' marker',m.get('marker'))

def runs_equal(x,y,R):
    """True/False; Split if it cannot be decided"""
    if x[0]!=y[0]: return False
    sg=R.sign(fsub(x[1],y[1]))
    return sg==0
def unique_window(V,k,R,qmin,qmax,wmax=24):
    """Looks for a window (w runs) that occurs exactly once in the cyclic sequence of maximal runs of V.
    For each q in [qmin,qmax] there must be a unique window (it may depend on q). Returns the window for q=qmax.
    Also at qmax every block must be repeated >= w+2 times (then only windows inside the blocks are added later)."""
    for w in range(1,wmax+1):
        cand=None
        for q in range(qmin,qmax+1):
            M=merged_cyclic(expand(V,q,k),R); n=len(M)
            if n<w: break
            wins=[tuple(M[(i+t)%n] for t in range(w)) for i in range(n)]
            found=None
            for i,W in enumerate(wins):
                ok=True
                for t,W2 in enumerate(wins):
                    if t==i: continue
                    if all(runs_equal(x,y,R) for x,y in zip(W,W2)): ok=False;break
                if ok: found=W;break
            if found is None: cand=None;break
            cand=found   # keep the window of the last q=qmax; it is the one used beyond qmax (corrected after ANS-474)
        else:
            if all(not(sg[0]=='P') or sg[2][0]*qmax+sg[2][1]>=w+2 for sg in V): return cand
    return None
def minimality2(k,j,U,V,R,qmin,Q0,const):
    res={}
    if const:
        assert len(V)==1 and V[0][0]=='P'
        blk0=V[0][1]
        # rotation symmetries of the cyclic run sequence in normal form (equal neighbours joined, also at the ends)
        blk=merged_cyclic(blk0,R); n=len(blk); per=None
        for t in range(1,n+1):
            if n%t: continue
            if all(runs_equal(blk[i],blk[(i+t)%n],R) for i in range(n)): per=t;break
        L=(0,0,0)
        for l,G in blk[:per]: L=fadd(L,G)
        # the cyclic word has period L, so the letter at L-1 is the last letter of the block
        res['p']=('const',L); tail_letter=blk0[-1][0]
    else:
        u=unique_window(V,k,R,qmin,Q0+2+8)
        if u is None: raise Fail('no unique window')
        res['marker']=u; tail_letter=V[-1][1][-1][0]
        alV,FV=length(V,k); res['p']=('lin',alV,fsub(FV,fmul(alV,(j,1,0))))
    for T in (U,V):
        if T and T[-1][0]=='P' and T[-1][2][0]*qmin+T[-1][2][1]<1: raise Fail('last segment empty at qmin')
    alU,FU=length(U,k); res['l']=(alU,fsub(FU,fmul(alU,(j,1,0))))
    if U and U[-1][1][-1][0]==tail_letter: raise Fail('preperiod letters equal')
    return res
def prove_all(k,j,U,V,R,const,qmaxtry=12,depth=0):
    """Proof on the region R. Splits and recurses on Split. Returns the list of proved parts"""
    last=None
    for qmin in range(1,qmaxtry+1):
        try:
            Q0,pieces=prove_region(k,j,U,V,R,qmin)
            m=minimality2(k,j,U,V,R,qmin,Q0,const)
            return [dict(region=str(R),qmin=qmin,Q0=Q0,checks=sum(n for q,p in pieces for _,n in p),l=m['l'],p=m['p'],marker=str(m.get('marker')))]
        except Split as e:
            if depth>8: raise Fail('deep')
            out=[]
            for R2 in R.split(e.F): out+=prove_all(k,j,U,V,R2,const,qmaxtry,depth+1)
            return out
        except Fail as e: last=e
    raise Fail(f'{R}: {last}')
