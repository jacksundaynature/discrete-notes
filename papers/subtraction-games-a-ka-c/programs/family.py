"""The family {a, k a, c}, c = ((k+1)q + j) a + s, with s in a band. Guesses the template of the words from samples; param.verify proves it uniformly."""
import sys,math
from fractions import Fraction as Fr
from param import *
from prover import exact, gseq, decompose
def rle(w):
    out=[];i=0
    while i<len(w):
        j=i
        while j<len(w) and w[j]==w[i]: j+=1
        out.append((int(w[i]),j-i)); i=j
    return out
def segs_of(X,h):
    """X  as [('L',runs) | ('P',blockruns,count)]."""
    out=[]
    for piece in decompose(X,h,2*h):
        if piece[1]=='L':
            R=rle(piece[0])
            if out and out[-1][0]=='L': out[-1]=('L',out[-1][1]+R)
            else: out.append(('L',R))
        else: out.append(('P',rle(piece[0]),piece[2]))
    # join equal letters of neighbouring words
    for i,s in enumerate(out):
        if s[0]=='L':
            R=[]
            for l,n in s[1]:
                if R and R[-1][0]==l: R[-1]=(l,R[-1][1]+n)
                else: R.append((l,n))
            out[i]=('L',R)
    return out
def fit(pts):
    """pts: [((a,s),n)] -> integers (B,C,D) with n=B a + C s + D at all points"""
    import itertools
    for (p1,n1),(p2,n2),(p3,n3) in itertools.combinations(pts,3):
        M=[[p1[0],p1[1],1],[p2[0],p2[1],1],[p3[0],p3[1],1]]
        det=lambda m: m[0][0]*(m[1][1]*m[2][2]-m[1][2]*m[2][1])-m[0][1]*(m[1][0]*m[2][2]-m[1][2]*m[2][0])+m[0][2]*(m[1][0]*m[2][1]-m[1][1]*m[2][0])
        d=det(M)
        if d==0: continue
        sol=[]
        for col in range(3):
            Mc=[row[:] for row in M]
            for r,nn in zip(Mc,(n1,n2,n3)): r[col]=nn
            sol.append(Fr(det(Mc),d))
        if all(x.denominator==1 for x in sol):
            F=tuple(int(x) for x in sol)
            if all(F[0]*a+F[1]*s+F[2]==n for (a,s),n in pts): return F
        return None
    # all points on one line (a line family): try small C first and solve n - C s = B a + D in integers
    for C in (0,1,-1,2,-2,3,-3,4,-4):
        q=[(a,n-C*s) for (a,s),n in pts]
        (a1,v1)=q[0]; others=[x for x in q if x[0]!=a1]
        if not others: continue
        a2,v2=others[0]; B=Fr(v2-v1,a2-a1); D=v1-B*a1
        if B.denominator==1 and D.denominator==1 and all(B*a+D==v for a,v in q): return (int(B),C,int(D))
    return None
def infer(samples,qs):
    """samples: {(a,s): {q: segs}} -> template [('L',[(letter,F)]) | ('P',[(letter,F)],(x,y))]"""
    keys=list(samples)
    ref=samples[keys[0]][qs[0]]
    T=[]
    for i,sg in enumerate(ref):
        kind=sg[0]
        for key in keys:
            for q in qs:
                S=samples[key][q]
                if len(S)!=len(ref) or S[i][0]!=kind: return None,f'shape {key} {q} seg{i}'
                if [l for l,n in S[i][1]]!=[l for l,n in sg[1]]: return None,f'letters {key} {q} seg{i}'
        runs=[]
        for t,(l,_) in enumerate(sg[1]):
            pts=[(key,samples[key][q][i][1][t][1]) for key in keys for q in qs]
            # the length must not depend on q
            for key in keys:
                if len({samples[key][q][i][1][t][1] for q in qs})!=1: return None,f'run depends on q seg{i}'
            F=fit([(key,samples[key][qs[0]][i][1][t][1]) for key in keys])
            if F is None: return None,f'fit seg{i} run{t}'
            runs.append((l,F))
        if kind=='L': T.append(('L',runs))
        else:
            xs=set();cnts=[]
            for key in keys:
                c=[samples[key][q][i][2] for q in qs]
                x=c[1]-c[0]
                if any(c[t+1]-c[t]!=x for t in range(len(c)-1)): return None,'count not affine'
                xs.add((x,c[0]-x*qs[0]))
            if len(xs)!=1: return None,f'count differs {xs}'
            T.append(('P',runs,xs.pop()))
    return T,None
def expand(T,q,k):
    h=(k+1,0,0); runs=[]
    for sg in T:
        if sg[0]=='L': runs+=sg[1]
        else:
            x,y=sg[2]; runs+=sg[1]*(x*q+y)
    # equal neighbouring letters are not joined (runs of length 0 are allowed)
    return runs
def length(T,k):
    """the length as (coefficient of q in units of h, form)"""
    al=0; F=(0,0,0)
    for sg in T:
        L=(0,0,0)
        for l,G in sg[1]: L=fadd(L,G)
        if sg[0]=='L': F=fadd(F,L)
        else:
            x,y=sg[2]; al+=x; F=fadd(F,fmul(y,L))
            # the block must have length h
    return al,F
