"""Builds g only from the state machine of Section 5 of the paper and compares all letters with the direct computation; also runs the controls.
Event t of column x: (anchor A, state X). Anchor = first place of row 1 of the state. sg[x] is the sign."""
import sys,random
from math import gcd
from rowcheck import T,state,nxt,init_state
from closure2 import *
from verify import direct
def build(k,a,c,turns,bad=0):
    K=k+1;m=k//2;s=c%a
    e=[(c+((x-s)%a)-x)//a for x in range(a)]
    ev=[[] for _ in range(a)]; sg=[0]*a; cur=[None]*a
    for x in range(a):
        P=(k-e[x])%K; X=init_state(P,m); sg[x]=1 if P%2==0 else -1
        A=None if X[0]=='0' else e[x]+P-(K if X[0]=='S' else 0); cur[x]=(A,X)
        if A is not None: ev[x].append((A,X))
    hist=[list(cur)]; signs=[list(sg)]
    for t in range(1,turns):
        new=[None]*a
        for x in range(a):
            A,X=cur[(x-s)%a]
            if X[0]=='0': new[x]=(None,X); continue
            Y=nxt(X,sg[x],m); d=(K+1 if X[0]=='O' else 1) if sg[x]==1 else k
            if bad==1: d+= X[0]=='O'
            new[x]=(None,Y) if Y[0]=='0' else (A+e[x]+d,Y)
            sg[x]=1 if X[0]=='S' else -1
            if bad==2 and X[0]=='S': sg[x]=-1
            if Y[0]=='0':                                  # the particle dies: the type of the column does not change
                pass
            else: ev[x].append(new[x])
        cur=new; hist.append(list(cur)); signs.append(list(sg))
    return ev,hist,signs
def letters(k,a,ev,x,Y):
    K=k+1;m=k//2; base=T(k,m); out=[]; i=-1; E=ev[x]; tab={}
    for y in range(Y):
        while i+1<len(E) and E[i+1][0]<=y: i+=1
        if i<0: out.append(base[y%K]); continue
        A,X=E[i]
        if X not in tab: tab[X]=state(X,m,m+4)
        r,z=divmod(y-A,K); R=tab[X]; out.append(R[min(r+1,m+3)][z])
    return ''.join(out)
def compare(k,a,c,turns,bad=0):
    ev,h,_=build(k,a,c,turns,bad); N=turns*c; g=direct(a,k*a,c,N); Y=N//a-2*(k+1)
    return all(letters(k,a,ev,x,Y)==''.join(str(g[y*a+x]) for y in range(Y)) for x in range(a)),h,g
def classify(h):
    c={X[0] for _,X in h[-1]}-{'0'}; return ''.join(sorted(c)) or '0'
if __name__=='__main__':
    tot=bad=0; per=0; perbad=0; cnt={}; mt=0; ctl=[0,0,0]
    for k,am in ((4,7),(6,6),(8,5),(10,4)):
        K=k+1;m=k//2
        for a in range(1,am+1):
            for r in range(K*a):
                N=a//gcd(a,r%a) if r%a else 1; Ts=N*(N+m); turns=min(Ts+3,14)
                q=turns+m+6; c=K*a*q+r; ok,h,g=compare(k,a,c,turns); tot+=1; bad+=not ok
                last=max([t for t in range(1,turns) if [X for _,X in h[t]]!=[h[t-1][(x-r)%a][1] for x in range(a)]],default=0); mt=max(mt,last)
                cl=classify(h); cnt[cl]=cnt.get(cl,0)+1
                if last<=turns-4 and cl!='OS':
                    p={'S':c+a,'O':c+k*a,'0':K*a}[cl]; n0=(last+3)*c; per+=1
                    perbad+= any(g[n]!=g[n-p] for n in range(n0+p,len(g))) if n0+p<len(g) else 0
                if (r+a)%7==0:
                    ctl[0]+=1; ctl[1]+=not compare(k,a,c,turns,1)[0]; ctl[2]+=not compare(k,a,c,turns,2)[0]
        print('k',k,'a<=',am,'residues so far',tot,'sequences that differ',bad,'period checks',per,'failures',perbad,'surviving class',cnt,'last turn with a change',mt,flush=True)
    print('controls',ctl[0],'residues: anchor shift changed -> differ',ctl[1],' sign rule changed -> differ',ctl[2])
