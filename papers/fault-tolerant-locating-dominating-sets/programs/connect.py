"""Make the graph of the construction (n >= 6(d+2)^2) connected by exchanging cross edges between components; all conditions are checked again."""
import sys,random
sys.path.insert(0,'programs')
from construct import build,valid
def comps(n,E):
    p=list(range(n))
    def f(x):
        while p[x]!=x:p[x]=p[p[x]];x=p[x]
        return x
    for a,b in E:p[f(a)]=f(b)
    return [f(x) for x in range(n)]
def connect(n,s,E,rng):
    E=[tuple(sorted(e)) for e in E];deg2=0;sw=0
    size=[0]*n
    for a,b in E:
        if a<s<=b:size[b]+=1
    while True:
        c=comps(n,E)
        if len(set(c))==1:return E,sw
        r=c[0];o=next(x for x in c if x!=r)
        sp=(lambda v:size[v]==2)
        A=[e for e in E if e[0]<s<=e[1] and c[e[0]]==r];B=[e for e in E if e[0]<s<=e[1] and c[e[0]]==o]
        k0=len(set(c));done=False
        for _ in range(4000):
            e=rng.choice(A);f=rng.choice(B)
            if (KIND!='RED') and (sp(e[1]) or sp(f[1])):continue
            G=[x for x in E if x!=e and x!=f]+[(e[0],f[1]),(f[0],e[1])]
            if len(set(comps(n,G)))==k0-1:E=G;sw+=1;done=True;break
        assert done
def union(L):
    """disjoint union; detectors first"""
    S=sum(s for _,s,_ in L);n=sum(m for m,_,_ in L);a=0;b=S;E=[]
    for m,s,e in L:
        f=lambda x:a+x if x<s else b+x-s
        E+=[(f(x),f(y)) for x,y in e];a+=s;b+=m-s
    return n,S,E
rng=random.Random(5);t=bad=was=ms=special=0
for d in range(3,7):
    for n in range(2*(d+2)**2,2*(d+2)**2+d+3):
        if n*d%2:continue
        for KIND in('RED','DET','ERR'):
            L=[]
            for j in range(3):
                m=n+2*j;s,E,_=build(KIND,d,m,rng);L.append((m,s,[tuple(e) for e in E]))
            nn,S,E=union(L);assert valid(KIND,d,nn,S,E)
            was+=len(set(comps(nn,E)))>1;t+=1;E,sw=connect(nn,S,E,rng);ms+=sw
            bad+=not(valid(KIND,d,nn,S,E) and len(set(comps(nn,E)))==1)
print('connect: unions of 3 constructions',t,'disconnected before',was,'exchanges',ms,'bad',bad)
sys.exit(bool(bad or was<t))
