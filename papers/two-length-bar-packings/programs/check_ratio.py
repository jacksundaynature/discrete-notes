"""Check a certificate for: for all a,b >= L with 1/r <= a/b <= r, every maximal packing has density >= (a+b)/(ab+1).
Standard library only, integers only. Horizontal bars have a cells, vertical bars have b cells, M = a-1.
The program checks the inequality for strips of three rows. Strips of three columns are strips of rows of the transposed packing, with a and b exchanged.
Types: . empty  < = > left, inner, right cell of a horizontal bar  ^ | v top, inner, bottom cell of a vertical bar.
State of a row: (previous type, present type, clock x).
Certificate: P phi0 (extended by reflections; sign change under transposition)   Q psi (extended by reflections)
  F i previous present differences c0 cM c1 c2 c3      S i previous present next (two rows) difference c0 cM c1 c2
i=0 stands for a/b=1/r and i=1 for a/b=r. With w = r*(a/b), that is 1 or r^2, the program checks for every step
  f_i = D*cost + a*phi0(p) + r*psi(p) - w*psi(transpose of p) + S_i(upper two rows) - S_i(lower two rows) + F_i(present) - F_i(next) >= 0.
S may be any function, so a value of S that is not in the certificate is read as 0.
cost = sum over the rows of [2M(contacts - left ends) - M(top ends + bottom ends) + 2(clock of an empty run that ends)]"""
import sys,itertools
LR=dict(zip('.<=>^|v','.>=<^|v'));UD=dict(zip('.<=>^|v','.<=>v|^'));TR=dict(zip('.<=>^|v','.^|v<=>'))
def lr(p): return ''.join(LR[p[3*r+2-c]] for r in range(3) for c in range(3))
def ud(p): return ''.join(UD[p[3*(2-r)+c]] for r in range(3) for c in range(3))
def tr(p): return ''.join(TR[p[3*c+r]] for r in range(3) for c in range(3))
def put(d,k,v):
    if d.setdefault(k,v)!=v: raise SystemExit('contradictory values '+str(k))
def load(fn):
    P={};Q={};F={};S={};h={}
    for l in open(fn):
        t=l.split()
        if t[0]=='#': h={a.split('=')[0]:int(a.split('=')[1]) for a in t[1:]}
        elif t[0]=='P':
            for q,s in ((t[1],1),(tr(t[1]),-1)):
                for x in (q,lr(q),ud(q),lr(ud(q))): put(P,x,s*int(t[2]))
        elif t[0]=='Q':
            q=t[1]
            for x in (q,lr(q),ud(q),lr(ud(q))): put(Q,x,int(t[2]))
        elif t[0]=='F':
            g=() if t[4]=='-' else tuple(sorted(((int(a[0]),int(a[1])),int(a[3:])) for a in t[4].split(',')));k=(int(t[1]),t[2],t[3],g)
            if k in F: raise SystemExit('F given twice')
            F[k]=tuple(map(int,t[5:]))
        elif t[0]=='S':
            k=(int(t[1]),t[2],t[3],t[4],None if t[5]=='-' else int(t[5]))
            if k in S: raise SystemExit('S given twice')
            S[k]=tuple(map(int,t[6:]))
        else: raise SystemExit('unknown line')
    return h,P,Q,F,S
def column_ok(c): return all((a in '^|')==(b in '|v') for a,b in zip(c,c[1:])) and c!='^|v'
COL=[c for c in map(''.join,itertools.product('.<=>^|v',repeat=3)) if column_ok(c)]
def row_states(M):
    m=M+1;o=[]
    for p in '.<=>^|v':
        for c in '.<=>^|v':
            if c=='.' and p=='.': o+=[(p,c,M-k) for k in range(2,M+1)]
            elif c=='.' and p in '>^|v': o.append((p,c,M-1))
            elif c=='<' and p in '.>^|v': o.append((p,c,m-1))
            elif c=='=' and p=='<': o.append((p,c,m-2))
            elif c=='=' and p=='=': o+=[(p,c,m-j) for j in range(3,m)]
            elif c=='>' and p=='=': o.append((p,c,0))
            elif c in '^|v' and p in '.>^|v': o.append((p,c,None))
    return o
def row_next(s,M):
    p,c,x=s;o=[]
    if c in '<=': return [('=' if x>=2 else '>',x-1,0)]
    if c=='.':
        if x>=1:o.append(('.',x-1,0))
        pay=2*x
    else:o.append(('.',M-1,0));pay=2*M
    return o+[('<',M,pay-2*M),('^',None,pay-M),('|',None,pay),('v',None,pay-M)]
def free(p,c): return (p=='.' and c=='.') or (p=='=' and c=='=')
class Check:
    def __init__(s,cert): s.h,s.P,s.Q,s.F,s.S=cert;s.D,s.r,s.L,s.K=(s.h[k] for k in ('D','r','min','K'))
    def cl(s,d): return max(-s.K,min(s.K,d))
    def key(s,p,c,x):
        L=[r for r in range(3) if x[r] is not None];return p,c,tuple(((i,j),s.cl(x[i]-x[j])) for i,j in itertools.combinations(L,2))
    def pot(s,i,p,c,x,M):
        v=s.F[(i,)+s.key(p,c,x)];return v[0]+v[1]*M+sum(v[2+r]*x[r] for r in range(3) if free(p[r],c[r]))
    def edge2(s,i,p,c,x,n,M):
        v=s.S.get((i,p,c,n,None if None in x else s.cl(x[0]-x[1])),(0,0,0,0));return v[0]+v[1]*M+sum(v[2+r]*x[r] for r in (0,1) if free(p[r],c[r]))
    def f(s,i,p,c,x,n,y,cost,M,w=None):
        q=''.join(p[r]+c[r]+n[r] for r in range(3));w=(1,s.r**2)[i] if w is None else w
        return s.D*cost+(M+1)*s.P.get(q,0)+s.r*s.Q[q]-w*s.Q[tr(q)]+s.edge2(i,p[:2],c[:2],x[:2],n[:2],M)-s.edge2(i,p[1:],c[1:],x[1:],n[1:],M)+s.pot(i,p,c,x,M)-s.pot(i,c,n,y,M)
    def edges(s,M):
        R={}
        for t in row_states(M): R.setdefault((t[0],t[1]),[]).append(t)
        N={t:row_next(t,M) for v in R.values() for t in v};ok=set(COL)
        for p in COL:
            for c in COL:
                for st in itertools.product(*(R.get((p[r],c[r]),[]) for r in range(3))):
                    x=tuple(t[2] for t in st)
                    for nx in itertools.product(*(N[t] for t in st)):
                        n=nx[0][0]+nx[1][0]+nx[2][0]
                        if n in ok: yield p,c,x,n,(nx[0][1],nx[1][1],nx[2][1]),nx[0][2]+nx[1][2]+nx[2][2]
    def base(s,M):
        k=eq=neg=0;mn=None
        for e in s.edges(M):
            for i in (0,1): v=s.f(i,*e,M);k+=1;eq+=v==0;neg+=v<0;mn=v if mn is None or v<mn else mn
        return k,mn,eq,neg
    def step(s,M):
        k=neg=nogap=0;mn=None;rs=set(row_states(M-1))
        for p,c,x,n,y,cost in s.edges(M):
            fr=[r for r in range(3) if x[r] is not None and free(p[r],c[r])];pts=sorted({0,M-1}|{x[r] for r in fr});cuts=[b for a,b in zip(pts,pts[1:]) if b-a>=3];nogap+=not cuts
            for b in cuts:
                x2=tuple(None if v is None else v-(v>=b) for v in x);nx=[[t for t in row_next((p[r],c[r],x2[r]),M-1) if t[0]==n[r]] for r in range(3)]
                if not(all(len(t)==1 for t in nx) and all((p[r],c[r],x2[r]) in rs for r in range(3))): raise SystemExit('the shrunk step violates the rules')
                y2=tuple(t[0][1] for t in nx);c2=sum(t[0][2] for t in nx)
                if s.key(p,c,x)!=s.key(p,c,x2) or s.key(c,n,y)!=s.key(c,n,y2): raise SystemExit('the class of differences changes')
                for i in (0,1): d=s.f(i,p,c,x,n,y,cost,M)-s.f(i,p,c,x2,n,y2,c2,M-1);k+=1;neg+=d<0;mn=d if mn is None or d<mn else mn
        return k,mn,neg,nogap
def main(fn,top=9):
    ck=Check(load(fn));good=ck.D>0 and ck.r>=1 and ck.L>=4 and 1<=ck.K<=2;print(fn,ck.h,'phi0',len(ck.P),'psi',len(ck.Q),'F',len(ck.F),'S',len(ck.S))
    for M in range(ck.L-1,top+1): k,mn,eq,neg=ck.base(M);good&=neg==0;print(f'length {M+1}: conditions {k}, minimum {mn}, zero {eq}, negative {neg}',flush=True)
    M=top+1;k,mn,neg,ng=ck.step(M);good&=neg==0 and ng==0;print(f'shrinking M={M} to {M-1}: comparisons {k}, smallest difference {mn}, negative {neg}, steps without a gap {ng}')
    print(f'PASSED: density >= (a+b)/(ab+1) for all a,b>={ck.L} with 1/{ck.r}<=a/b<={ck.r}' if good else 'FAILED');return good
if __name__=='__main__': sys.exit(0 if all([main(f) for f in sys.argv[1:]]) else 1)
