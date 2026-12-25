#!/usr/bin/env python3
"""From a tree and s orders to s+1 orders: every leaf gets H copies (consecutive in the s orders, a caterpillar subtree in the tree); choose at least N of
the copies and one new order so that no quartet is common to the tree and the s+1 orders.  SAT with a sequential counter.
usage: extend.py BASEFILE H N SECONDS CADICAL [SEEDS]     BASEFILE: lines 'tree (...) orders [[...],...]'; prints found configurations in the same form
All answers are checked from the tree and the orders alone."""
import sys,re,ast,itertools,functools,subprocess,os,tempfile
def leaves(t): return [t] if not isinstance(t,tuple) else sum(map(leaves,t),[])
def splits(t):
    out=[]
    def r(u,top):
        L=frozenset(leaves(u)) if not isinstance(u,tuple) else frozenset().union(*[r(w,False) for w in u])
        if not top and len(L)>1: out.append(L)
        return L
    r(t,True); return out
def quartets(T,O):
    """all 4-sets with the pairing of T that are separated in all orders O: pairs of pairs"""
    n=max(leaves(T))+1; full=sorted(leaves(T)); P=[{x:i for i,x in enumerate(o)} for o in O]; res=set()
    for A in splits(T):
        a=sorted(A); X=[x for x in full if x not in A]
        if len(X)<2: continue
        for x,y in itertools.combinations(a,2):
            iv=[(min(p[x],p[y]),max(p[x],p[y])) for p in P]
            sg={}
            for z in X:
                s=tuple(0 if p[z]<l else 1 if p[z]>h else 2 for p,(l,h) in zip(P,iv))
                if 2 not in s: sg.setdefault(s,[]).append(z)
            for g in sg.values():
                for z,u in itertools.combinations(g,2): res.add(frozenset((frozenset((x,y)),frozenset((z,u)))))
    return res
def restrict(t,keep):
    if not isinstance(t,tuple): return t if t in keep else None
    r=[w for w in (restrict(u,keep) for u in t) if w is not None]
    return None if not r else r[0] if len(r)==1 else tuple(r)
def relabel(t,m): return tuple(relabel(u,m) for u in t) if isinstance(t,tuple) else m[t]
def solve(cl,nv,sec,cad,seed):
    d=tempfile.mkdtemp(dir=os.environ.get('WORK','.')); f=d+'/x.cnf'
    with open(f,'w') as g: g.write(f'p cnf {nv} {len(cl)}\n'); g.writelines(' '.join(map(str,c))+' 0\n' for c in cl)
    r=subprocess.run([cad,'-q','-t',str(sec),f'--seed={seed}',f],capture_output=True,text=True).stdout; os.remove(f); os.rmdir(d)
    if 's SAT' in r: return {int(t) for l in r.split('\n') if l[:1]=='v' for t in l.split()[1:]}
    return False if 's UNSAT' in r else None
def extend(T,O,H,N,sec,cad,seed=0):
    m={x:[x*H+j for j in range(H)] for x in leaves(T)}; full=sorted(sum(m.values(),[])); n=len(full); ix={x:i for i,x in enumerate(full)}
    def sub(t): return tuple(sub(u) for u in t) if isinstance(t,tuple) else functools.reduce(lambda a,b:(a,b),m[t])
    T2=sub(T); O2=[sum((m[x] for x in o),[]) for o in O]; Q=quartets(T2,O2)
    nv=0; var={}
    for x,y in itertools.combinations(full,2): nv+=1; var[x,y]=nv; var[y,x]=-nv
    pr={}
    for x in full: nv+=1; pr[x]=nv
    cl=[]
    for x,y,z in itertools.permutations(full,3):
        if x<y and x<z: cl.append([-var[x,y],-var[y,z],var[x,z]])
    for q in Q:
        a,b=map(tuple,q); g=[-pr[t] for t in a+b]
        cl.append(g+[-var[x,y] for x in a for y in b]); cl.append(g+[var[x,y] for x in a for y in b])
    for x in m:
        for i in range(H-1): cl.append([pr[m[x][i]],-pr[m[x][i+1]]]); cl.append([var[m[x][i],m[x][i+1]]])
    k=n-N; S=[]
    for i,x in enumerate(full):
        l=-pr[x]; R=list(range(nv+1,nv+k+2)); nv+=k+1; cl.append([-l,R[0]])
        if S:
            for j in range(k+1): cl.append([-S[j],R[j]])
            for j in range(k): cl.append([-S[j],-l,R[j+1]])
        S=R; cl.append([-R[k]])
    M=solve(cl,nv,sec,cad,seed)
    if not M: return M,len(Q)
    keep=[x for x in full if pr[x] in M]; new=sorted(keep,key=lambda x:sum(var[y,x] in M for y in keep if y!=x)); lab={x:i for i,x in enumerate(keep)}
    T3=relabel(restrict(T2,set(keep)),lab); O3=[[lab[x] for x in o if x in lab] for o in O2+[new]]; assert not quartets(T3,O3) and len(keep)>=N
    return (T3,O3,[sum(y in lab for y in m[x]) for x in m]),len(Q)
if __name__=='__main__':
    f,H,N,sec,cad=sys.argv[1:6]; seeds=int(sys.argv[6]) if len(sys.argv)>6 else 1
    for l in open(f):
        m=re.search(r'tree (\(.*) orders (.*)$',l)
        if not m: continue
        T,O=ast.literal_eval(m[1]),ast.literal_eval(m[2]); assert not quartets(T,O)
        for s in range(seeds):
            r,nq=extend(T,O,int(H),int(N),int(sec),cad,s)
            if r: print('found',len(r[1][0]),'multiplicities',r[2],'tree',r[0],'orders',r[1],flush=True); break
            print('base',len(O[0]),'separated quartets',nq,'copies',H,'at least',N,'UNSAT' if r is False else 'no answer',flush=True)
            if r is False: break
