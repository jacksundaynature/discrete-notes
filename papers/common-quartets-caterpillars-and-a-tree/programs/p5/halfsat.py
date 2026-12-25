#!/usr/bin/env python3
"""Three classes of sizes A>=B>=C, S orders, no two leaves of a class separated in all orders from two leaves outside it, together with consequences
of the halving lemma: for r of the orders, a cut in each and a side in each, not (more than 2^(S-r) leaves of a class Z on the chosen sides
and more than 2^(S-r) leaves outside Z on the opposite sides).  Cuts are given by the rank (the number of leaves before the cut).
usage: halfsat.py S A B C CUTS2 CUTS3 CUTS4 OUT.cnf      CUTSr: comma separated ranks for r orders at once, or 0 for none (r=1: all ranks)
       halfsat.py --check S A B C SOLVER_OUTPUT"""
import sys,itertools
chk=sys.argv[1]=='--check'; s,a,b,c=map(int,sys.argv[1+chk:5+chk]); n=a+b+c; col=[0]*a+[1]*b+[2]*c; var={};k=0
for i in range(s):
    for x in range(n):
        for y in range(x+1,n): k+=1; var[i,x,y]=k; var[i,y,x]=-k
if chk:
    M=set()
    for l in open(sys.argv[6]):
        if l[0]=='v': M|={int(t) for t in l.split()[1:]}
    P=[[sum(var[i,y,x] in M for y in range(n) if y!=x) for x in range(n)] for i in range(s)]; assert all(sorted(p)==list(range(n)) for p in P)
    sep=lambda p,x,y,z,u: max(p[x],p[y])<min(p[z],p[u]) or max(p[z],p[u])<min(p[x],p[y])
    bad=sum(all(sep(p,x,y,z,u) for p in P) for x,y in itertools.combinations(range(n),2) if col[x]==col[y] for z,u in itertools.combinations([z for z in range(n) if col[z]!=col[x]],2))
    print('checked, separated quartets',bad,'leaves',n,'orders',[sorted(range(n),key=p.__getitem__) for p in P]); sys.exit(bad>0)
cuts={1:list(range(1,n))}
for r in(2,3,4): t=[int(x) for x in sys.argv[3+r].split(',')]; cuts[r]=[] if t==[0] else t
out=open(sys.argv[8],'w'); out.write(' '*40+'\n'); m=0
def add(c):
    global m; m+=1; out.write(' '.join(map(str,c))+' 0\n')
def new():
    global k; k+=1; return k
for i in range(s):
    for x,y,z in itertools.permutations(range(n),3):
        if x<y and x<z: add([-var[i,x,y],-var[i,y,z],var[i,x,z]])
for x in range(n-1):
    if col[x]==col[x+1]: add([var[0,x,x+1]])
import os
if not os.environ.get('FREE'):                      # FREE=1: the directions of orders 2..S are not normalized (they are chosen by the types in alltypes.py)
    for i in range(1,s): add([var[i,0,n-1]])
sv={}
def before(i,p,r):
    if (i,p,r) not in sv: sv[i,p,r]=new(); add([sv[i,p,r]]+[-var[i,x,y] for x in p for y in r])
    return sv[i,p,r]
for x,y in itertools.combinations(range(n),2):
    if col[x]!=col[y]: continue
    for r in itertools.combinations([z for z in range(n) if col[z]!=col[x]],2):
        if col[r[0]]==col[r[1]] and x>r[0]: continue
        L=[(before(i,(x,y),r),before(i,r,(x,y))) for i in range(s)]
        for e in itertools.product((0,1),repeat=s): add([-L[i][e[i]] for i in range(s)])
sv.clear()
def atleast(L,t):
    """variable implied if at least t of the literals are true (None if there are fewer literals)"""
    if len(L)<t: return None
    S=None
    for l in L:
        R=[new() for _ in range(t)]; add([-l,R[0]])
        if S:
            for j in range(t): add([-S[j],R[j]])
            for j in range(t-1): add([-S[j],-l,R[j+1]])
        S=R
    return S[-1]
low={}
for i in range(s):
    for t in range(1,n):
        low[i,t]=[new() for x in range(n)]
        if t>1:
            for x in range(n): add([-low[i,t-1][x],low[i,t][x]])
        add([-atleast(low[i,t],t+1)]) if t+1<=n else None
        add([-atleast([-l for l in low[i,t]],n-t+1)])
        for x in range(n):
            for y in range(n):
                if x!=y: add([-low[i,t][x],low[i,t][y],var[i,x,y]])
reg={};cnt={}
def region(key):
    """key: tuple of (order, rank of the cut, side 0 before / 1 after)"""
    if key not in reg:
        L=[]
        for x in range(n):
            t=[low[i,cu][x] if sd==0 else -low[i,cu][x] for i,cu,sd in key]
            if len(t)==1: L.append(t[0]); continue
            v=new(); L.append(v); add([v]+[-y for y in t])
            for y in t: add([-v,y])
        reg[key]=L
    return reg[key]
def many(key,z,inside,h):
    q=(key,z,inside)
    if q not in cnt: R=region(key); cnt[q]=atleast([R[x] for x in range(n) if (col[x]==z)==inside],h+1)
    return cnt[q]
for r in range(1,s+1):
    h=2**(s-r)
    for I in itertools.combinations(range(s),r):
        for cu in itertools.product(cuts[r],repeat=r):
            for sd in itertools.product((0,1),repeat=r):
                P=tuple(zip(I,cu,sd)); Q=tuple((i,c_,1-d) for i,c_,d in P)
                for z in range(3):
                    u,w=many(P,z,True,h),many(Q,z,False,h)
                    if u and w: add([-u,-w])
# exact counts for the cases (environment RANKS): ge[i,t,z][j] is equivalent to "at least j leaves of class z are before rank t in order i"; numbers go to OUT.json
import os,json
if os.environ.get('RANKS'):
    J={}
    for i in range(s):
        for t in map(int,os.environ['RANKS'].split(',')):
            for z in range(3):
                X=[low[i,t][x] for x in range(n) if col[x]==z]; S=[]
                for q_,l in enumerate(X):
                    N=[new() for _ in range(q_+1)]                     # N[j]: at least j+1 among the first q_+1
                    for j in range(q_+1):
                        up_=S[j] if j<len(S) else None; dn=S[j-1] if j>0 else None      # N[j] <-> S[j] or (S[j-1] and l)
                        if up_: add([-up_,N[j]])
                        add([-l,N[j]]+([-dn] if dn else []))
                        add([-N[j],l]+([up_] if up_ else []))
                        if dn: add([-N[j],dn]+([up_] if up_ else []))
                    S=N
                J[f'{i},{t},{z}']=S
    json.dump(J,open(sys.argv[8]+'.json','w'))
out.seek(0); out.write(f'p cnf {k} {m}'.ljust(40)); out.close(); print('vars',k,'clauses',m)
