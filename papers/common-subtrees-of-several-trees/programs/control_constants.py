#!/usr/bin/env python3
"""Controls for check_scales.py and for the sum in Proposition 7.  In each control one constant of the proof is
replaced in the program text (nothing else is changed), and the check must fail.  The same input is first run
with the unchanged program, where it must pass.
 1. number of groups: 4|X|/tau -> 2|X|/tau, on a tree with many chains that have classes on both sides;
 2. weights of the levels: 2^-(i-a) -> 1, on a comb whose tiny classes have two different levels;
 3. Proposition 7: the costs a(ceil(m/2^(l-1))) -> a(m) for every l (ratio 1 instead of 1/2)."""
import os,random,math
from check_mast import lcomb,rnd
SRC=open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'check_scales.py')).read()
def load(*edits):
    s=SRC
    for a,b in edits: assert s.count(a)==1,a; s=s.replace(a,b)
    g={'__name__':'edited'}; exec(compile(s,'check_scales(edited)','exec'),g); return g
def attempt(g,ds,N,B):
    try: return 'passes '+str(g['run'](ds,N,B))
    except AssertionError: return 'FAILS (assertion)'
    except StopIteration: return 'FAILS (no level with the claimed share)'
def join(a,b): return [x+1 for x in a]+[0]+[x+1 for x in b]
def sides(t): return join([],join(t,[]))                     # one single leaf on the left, one on the right
def blob(n): return join(lcomb(n//2),lcomb(n-n//2))
def many(sizes):
    ts=[sides(sides(blob(s))) for s in sizes]
    while len(ts)>1: ts=[sides(join(ts[i],ts[i+1])) if i+1<len(ts) else ts[i] for i in range(0,len(ts),2)]
    return ts[0]
def lev(ds,N): assert all(len(d)==N-1 for d in ds)
rg=random.Random(2)
t=many([570]*7); N=len(t)+1; ds=[t,rnd(N,rg)]; lev(ds,N); B=[1,N//64+1]
P,ch=load()['classes'](t,list(range(N)),N,8); g=len({c[1:] for c in P})
print('CONTROL 1: k=2, N =',N,'| groups',g,'| proof: fewer than',16*2,'| weakened: fewer than',8*2)
a=attempt(load(),ds,N,B); b=attempt(load(('B,k,16*k,1,X)','B,k,8*k,1,X)')),ds,N,B); print('  unchanged',a,'| edited',b)
assert a.startswith('passes') and b.startswith('FAILS')
def blocks(szs):
    d=lcomb(szs[-1])
    for s in reversed(szs[:-1]): d=[x+1 for x in lcomb(s)]+[0]+[x+1 for x in d]
    return d
t=blocks([8]*8*7+[64]*7*8+[8,64]*1); N=len(t)+1; ds=[t,rnd(N,rg)]; lev(ds,N); B=[1,4,16]
a=attempt(load(),ds,N,B); b=attempt(load(('mass[a]*2**(i-a)>=T','mass[a]>=T')),ds,N,B)
print('CONTROL 2: k=2, N =',N,'\n  unchanged',a,'| edited',b); assert a.startswith('passes') and b.startswith('FAILS')
def a_(r,m): return math.log2(m) if r==0 else 2*m if r==1 else 2*m*((r-1)*(a_(r-2,m)+2)+math.log2(r+1))
def s(k,m,half):
    J=next(j for j in range(99) if 2**j>=m)
    return 2+math.log2(k)+sum(a_(k-1,-(-m//2**(l-1)) if half else m)+11+4*math.log2(k) for l in range(1,J)), 3*a_(k-1,m)+(11+4*math.log2(k))*J+2+math.log2(k)
ks=range(2,9); ms=list(range(2,3000))+[2**e+d for e in range(12,25) for d in (-1,0,1)]
q=max(x/y for k in ks for m in ms for x,y in [s(k,m,True)]); bad=sum(x>y for k in ks for m in ms for x,y in [s(k,m,False)])
print('CONTROL 3 (floating point): k=2..8,',len(ms),'values of m | largest ratio sum/bound',round(q,4),'| with ratio 1 the bound fails for',bad,'of',len(ms)*len(ks),'pairs')
assert q<1 and bad>0
