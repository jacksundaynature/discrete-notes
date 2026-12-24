"""Check a certificate that every maximal packing with horizontal bars of a cells and vertical bars of b cells has density >= P/Q = (a+b)/(ab+1).
Standard library only, integers only.  Usage: python3 check_pair.py ../data/certificate_4_5.txt
Strips of h rows are read from left to right (kind 1). Strips of columns are read as strips of rows of the transposed packing (kind 2).
State = h types of the previous column + h labels of the present column (digit k: k-th empty cell of a run; letter: position in a horizontal bar; ^ | v).
For every step the program checks
 kind 1: D(Q cov(present column) - hP) + F1(present) - F1(next) - sum phi(3x3) + S(lower h-1 rows) - S(upper h-1 rows) >= 0
 kind 2: F2(present) - F2(next) + sum phi(transposed 3x3) >= 0        (sums over the h-2 positions; phi is extended by reflections)
A state that can be continued to the left without end and is missing in the table is a failure. Every state of a real packing is of this kind."""
import sys,itertools
from fractions import Fraction
LR=dict(zip('.<=>^|v','.>=<^|v'));UD=dict(zip('.<=>^|v','.<=>v|^'));TR=dict(zip('.<=>^|v','.^|v<=>'))
lr=lambda p:''.join(LR[p[3*r+2-c]] for r in range(3) for c in range(3))
ud=lambda p:''.join(UD[p[3*(2-r)+c]] for r in range(3) for c in range(3))
tr=lambda p:''.join(TR[p[3*c+r]] for r in range(3) for c in range(3))
def load(fn):
    H={};F=({},{});S={};phi={}
    for l in open(fn):
        t=l.split()
        if t[0]=='#': H={k:int(v) for k,v in (x.split('=') for x in t[1:])};continue
        if t[0]=='P':
            for x in {t[1],lr(t[1]),ud(t[1]),lr(ud(t[1]))}:
                if phi.setdefault(x,int(t[2]))!=int(t[2]): raise SystemExit('contradictory values of phi')
            continue
        D,k=(S,tuple(t[1:4])) if t[0]=='S' else (F[int(t[0][1])-1],tuple(t[1:3]))
        if k in D: raise SystemExit('given twice '+l)
        D[k]=int(t[-1])
    return H,F,S,phi
def column_ok(c,K):
    n=len(c);i=0
    while i<n:
        x=c[i];j=i
        if x=='.':
            while j<n and c[j]=='.': j+=1
            if j-i>=K: return False
        elif x in '<=>': j=i+1
        else:
            if c[j]=='^': j+=1
            while j<n and c[j]=='|': j+=1
            end=j<n and c[j]=='v'
            if end: j+=1
            s=c[i:j];top=s[0]=='^'
            if not top and i>0: return False
            if not end and j<n: return False
            if top and end:
                if len(s)!=K: return False
            elif top or end:
                if len(s)>=K: return False
            elif len(s)>K-2: return False
        i=j
    return True
class Strip:
    def __init__(s,L,K,h):
        s.L,s.K,s.h=L,K,h;s.cols=[c for c in map(''.join,itertools.product('.<=>^|v',repeat=h)) if column_ok(c,K)];s.good=set(s.cols)
        s.lab='abcdefghij'[:L]
        s.after={}
        for x in [str(k) for k in range(1,L)]+list(s.lab)+list('^|v'):
            if x in s.lab[:-1]: s.after[x]=[s.lab[s.lab.index(x)+1]]
            else: s.after[x]=[s.lab[0],'^','|','v']+([str(int(x)+1)] if x.isdigit() and int(x)<L-1 else [] if x.isdigit() else ['1'])
    def typ(s,x): return '.' if x.isdigit() else x if x in '^|v' else '<' if x==s.lab[0] else '>' if x==s.lab[-1] else '='
    def left(s,x):
        if x in s.lab[1:]: return '<' if x==s.lab[1] else '='
        if x.isdigit() and x!='1': return '.'
        return '>^|v' if x=='1' else '.>^|v'
    def states(s):
        chars=list(s.after);by={}
        for x in chars: by.setdefault(s.typ(x),[]).append(x)
        for c in s.cols:
            for cur in itertools.product(*(by[t] for t in c)):
                for p in itertools.product(*(s.left(x) for x in cur)):
                    if ''.join(p) in s.good: yield ''.join(p),''.join(cur),c
    def next(s,cur):
        for n in itertools.product(*(s.after[x] for x in cur)):
            t=''.join(map(s.typ,n))
            if t in s.good: yield ''.join(n),t
def check(H,F,S,phi,show=True):
    a,b,h,D,P,Q=(H[k] for k in ('a','b','h','D','P','Q'));good=True
    for w,(L,K) in enumerate(((a,b),(b,a))):
        st=Strip(L,K,h);A={(p,cur):c for p,cur,c in st.states()};N={cur:list(st.next(cur)) for cur in {k[1] for k in A}}
        total=len(A)

        ind={k:0 for k in A}
        for (p,cur),c in A.items():
            for n,t in N[cur]: ind[c,n]+=1
        dead=[k for k in A if ind[k]==0];alive=set(A)-set(dead)
        while dead:
            p,cur=dead.pop();c=A[p,cur]
            for n,t in N[cur]:
                k=(c,n);ind[k]-=1
                if ind[k]==0 and k in alive: alive.discard(k);dead.append(k)
        miss=[k for k in alive if k not in F[w]];pat={}
        edges=neg=eq=0;mn=None;f=F[w]
        for (p,cur) in alive:
            if (p,cur) not in f: continue
            c=A[p,cur];base=f[p,cur]+(D*(Q*sum(x!='.' for x in c)-h*P) if w==0 else 0)
            for n,t in N[cur]:
                v=base-f.get((c,n),0)
                for i in range(h-2):
                    z=''.join(p[r]+c[r]+t[r] for r in range(i,i+3))
                    if z not in pat: pat[z]=phi.get(z if w==0 else tr(z),0)
                    v+=pat[z] if w else -pat[z]
                if w==0 and S: v+=S.get((p[1:],cur[1:],t[1:]),0)-S.get((p[:-1],cur[:-1],t[:-1]),0)
                edges+=1;neg+=v<0;eq+=v==0;mn=v if mn is None or v<mn else mn
        good&=not miss and neg==0
        if show: print(f'kind {w+1}: states allowed by the rules {total}, continued to the left {len(alive)}, missing {len(miss)}, steps {edges}, minimum {mn}, zero {eq}, negative {neg}',flush=True)
        if miss and show: print('  missing, examples',miss[:5])
        yield neg,miss
def main(fn):
    H,F,S,phi=load(fn);print(H,'F1',len(F[0]),'F2',len(F[1]),'S',len(S),'phi',len(phi));assert Fraction(H['P'],H['Q'])==Fraction(H['a']+H['b'],H['a']*H['b']+1)
    ok=all(neg==0 and not miss for neg,miss in list(check(H,F,S,phi)));print('PASSED' if ok else 'FAILED');return ok
if __name__=='__main__': sys.exit(not main(sys.argv[1]))
