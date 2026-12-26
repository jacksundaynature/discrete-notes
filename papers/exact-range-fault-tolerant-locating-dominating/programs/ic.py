"""DET:IC and ERR:IC with s=F(d,n)>=2d+C, d>=d0: whole construction from the blocks of cert.py; checked from the definitions on H and the traces (no use of the local data of cert.py)."""
import json,random,sys
from itertools import combinations
from bbg import triples
from setup import F
KIND={'DET:IC':(27,13,78,21,9),'ERR:IC':(15,12,72,19,15)}   # A, D, d0=6D, C=2D-5, unit; first block one unit longer (J=1)   # smallest block A, defect D, d0, C, unit
def graph(k,s,delta):
    """order as in AMR-2026-077; for ERR:IC the kept rungs are 0,...,e-1 (in 077 they were 0,2,4,6)"""
    E=[];SP=[];p=0
    if k=='DET:IC':
        e0=(delta-3*(s%2))//2;e=e0%3;h=(s+e)//3;c=[];m=[]
        for i in range(h):
            c.append(p+1);E.append((p,p+1));p+=2
            if i in(0,2)[:e]:m.append(None)
            else:m.append(p);p+=1
        for i in range(h):
            j=c[(i+1)%h];E+=[(c[i],j)] if m[i] is None else [(c[i],m[i]),(m[i],j)]
        M=[x for x in m if x is not None];single=len(M)%2;M=M[single:];i=0
        if len(M)%4==2:SP=[(M[0],M[2]),(M[1],M[4]),(M[3],M[5])];i=6
        for i in range(i,len(M),4):SP+=[(M[i],M[i+2]),(M[i+1],M[i+3])]
    else:
        single=0;e=((delta-5*(delta%2))//2)%5;w=(s+e)//5;a=[];b=[];q=[]
        for i in range(w):
            a.append(p);b.append(p+1);p+=2
            if i<e:E.append((a[i],b[i]))
            else:E+=[(a[i],p),(b[i],p)];p+=1
            q.append(p);p+=2
        for i in range(w):j=(i+1)%w;E+=[(a[i],q[i]),(q[i],a[j]),(b[i],q[i]+1),(q[i]+1,b[j])]
    assert p==s;return E,SP,e,single
CERT={k:{tuple(T[1:]):(B,W) for T,B,W in json.load(open('blocks_%s.json'%k[:3]))} for k in KIND}
def build(k,d,n,R):
    A,D,d0,C,u=KIND[k];s,delta=F(k,d,n);assert d>=d0 and s>=2*d+C
    E,SP,e,single=graph(k,s,delta);t=(d-3)//3;r=(d-3)%3;assert t>=2*D-1 and s>2*(D+3*t)
    T=[[i,(i+x)%s,(i+z)%s] for x,y,z in triples(D,t) for i in range(s)]
    f=A+u+1+(s-A-u-1)%u;w=(s-f)//u;b=A//u;x=w%b;y=(w-x*(b+1))//b;assert x*(b+1)+y*b==w and y>=0 and x>=0   # first block, x long and y short ones
    p=0;miss=[]
    for L,first in [(f,1)]+[(A+u,0)]*x+[(A,0)]*y:
        B,W=CERT[k][(r,1,L,e,single) if first else (r,0,L,0,0)];T+=[[p+a for a in q] for q in B];miss+=[p+a for a in W];p+=L
    assert p==s;P=len(SP);X=len(miss)+3*(len(T)-(n-s-P))
    assert X>=len(miss) and (X-len(miss))%3==0
    for _ in range((X-len(miss))//3):miss+=T.pop(R.randrange(len(T)))
    nb=[set() for _ in range(s)]
    for a,b_ in E:nb[a].add(b_);nb[b_].add(a)
    fb=[set(nb[v]).union(*[nb[q] for q in nb[v]])|{v} for v in range(s)]
    for a,b_ in SP:fb[a].add(b_);fb[b_].add(a)
    used=set();four=[]
    for v in miss:
        while 1:
            i=R.randrange(len(T));q=T[i]
            if i in used or any(a in fb[v] for a in q) or any(len((set(q)|{v})&z)>2 for z in four):continue
            used.add(i);T[i]=q+[v];four.append(set(T[i]));break
    return s,nb,[list(q) for q in SP]+T,X
def check(k,d,n,s,nb,A):
    err=k=='ERR:IC';lo=3 if err else 2
    if len(A)!=n-s:return 'number'
    deg=[len(q) for q in nb]
    for a in A:
        if len(set(a))!=len(a) or len(a)>d:return 'size'
        for v in a:deg[v]+=1
    if deg!=[d]*s:return 'degree'
    T=[nb[v]|{v} for v in range(s)]+[set(a) for a in A]
    if min(map(len,T))<lo:return 'dominated'
    at={};small={}
    for i,q in enumerate(T):
        for z in combinations(sorted(q),2):at.setdefault(z,[]).append(i)
        if len(q)==2:
            for z in q:small.setdefault(z,[]).append(i)
    for l in list(at.values())+list(small.values()):          # a violation needs two common elements, or one if both sets have two elements
        for i,j in combinations(l,2):
            a,b=T[i],T[j]
            if (len(a^b)<3 if err else len(a-b)<2 and len(b-a)<2):return 'separated'
    c=[d-len(a) for a in A]
    if sum(c)%2 or min(c)<d-4 or max(c)>d-2 or len(c)<d+9:return 'edges'
    root=list(range(s))
    def fnd(x):
        while root[x]!=x:root[x]=root[root[x]];x=root[x]
        return x
    for a in A:
        for v in a:root[fnd(v)]=fnd(a[0])
    return 'ok' if len({fnd(v) for v in range(s)})==1 else 'connected'
if __name__=='__main__':
    fail=0
    k=sys.argv[1];A,D,d0,C,u=KIND[k];step=int(sys.argv[2]);R=random.Random(1);p,q=(18,lambda d:6*d+7) if k=='DET:IC' else (15,lambda d:5*d+3)
    for d in (d0,d0+1,d0+2,d0+12):
        res={};ty=set();smin=9**9;Xs=set();n=(2*d+C-2)*q(d)//p;tot=0
        while tot<step:
            n+=R.randrange(1,12)
            if n*d%2 or F(k,d,n)[0]<2*d+C:continue
            s,nb,T,X=build(k,d,n,R);c=check(k,d,n,s,nb,T);res[c]=res.get(c,0)+1;tot+=1;smin=min(smin,s-2*d);Xs.add(X)
        T2=[list(a) for a in T];i=next(i for i in range(len(T)-1,0,-1) if len(T[i])==3);a=T2[i]    # control: move one membership so that a triple meets another one twice
        j=next(j for j in range(len(T)) if len(T[j])==3 and j!=i and a[0] in T[j]);z=next(v for v in T[j] if v!=a[0]);c0=next(v for v in a[1:] if v not in T[j]);T2[j][T2[j].index(z)]=c0;T2[i][T2[i].index(c0)]=z
        print(k,'d',d,'cases',tot,'s-2d >=',smin,'X',min(Xs),'-',max(Xs),'results',res,'control',check(k,d,n,s,nb,T2),flush=True)
        fail|=set(res)!={'ok'} or check(k,d,n,s,nb,T2)!='separated'
    sys.exit(fail)
