"""(A) the table for each k: it is closed, the sign rule holds, the right end is stable (P'-Q=+-1), J is not 0 (except pure),
      in the states fixed by + the output is the input moved by 1, in those fixed by - it is moved by k, and the transitions agree with the general form (i,u), O_i
   (B) real columns (direct computation): the garbage of each column and turn agrees with the table  (C) control"""
import sys,random
from closure import *
from closure2 import table
def fixed_shift(k,s,e):
    """with the stream s as input and own type e: is the output the input moved by sh, at all places?"""
    K=k+1; l,w,R=s; n=len(w); src=lambda y: pat(0,y,K) if y<l else (int(w[y-l]) if y<l+n else pat(R,y,K))
    sh=1 if e==1 else k; ye=l+n+14*K; G=drive(k,lambda y:pat(e,y,K),src,l-2*K,ye)
    return all(G[y]==src(y-sh) for y in range(l-K,ye))
def names(k,init,st,tr):
    """general form: O_i (1<=i<=m-1) and S(i,u) (1<=i<=m, 0<=u<=m-i); the first states are read from the table"""
    m=k//2; nm={('pure',):'0'}
    for i in range(1,m): nm[(1,'3'+'23'*(i-1),2*i)]=('O',i)
    for i in range(1,m+1):
        s=next(x for x in init if x!=('pure',) and x[2]==2*i-1)
        for u in range(m-i+1): nm[s]=('S',i,u); s=tr[s,1]
    if set(nm)!=set(st) or len(nm)!=len(st): return False
    for s,x in nm.items():
        p,q=nm[tr[s,1]],nm[tr[s,-1]]
        if x=='0': w=('0','0')
        elif x[0]=='O': w=(('O',x[1]-1) if x[1]>1 else '0',x)
        else: _,i,u=x; w=(('S',i,min(u+1,m-i)),('S',i+1,min(u,m-i-1)) if i<m else '0')
        if (p,q)!=w: return False
    return True
def partA(k):
    init,st,tr=table(k); m=k//2; ok=len(st)==m*(m+3)//2 and all(s==('pure',) or s[2]!=0 for s in st)
    for s in st:
        for e in (1,-1):
            if s!=('pure',) and tr[s,e]==s: ok&=fixed_shift(k,s,e)
    return ok and names(k,init,st,tr)
def direct(a,b,c,N):
    g=bytearray(N)
    for n in range(N):
        o={g[n-d] for d in (a,b,c) if d<=n}; v=0
        while v in o: v+=1
        g[n]=v
    return g
def partB(k,a,j,s,T,mutate=False):
    """large c=hq+ja+s; compares, letter by letter, the garbage of the first T turns in each column with the words composed from the table"""
    K=k+1; q=6*K+3*T; c=K*a*q+j*a+s; N=c*(T+1); g=direct(a,k*a,c,N+a*K*4); Y=N//a
    # prediction: the stream of each column is built from the parts (type P_T, garbage)
    P=[[k] for _ in range(a)]; cl=[[] for _ in range(a)]         # cl[x][t]=(start, word, right type)
    e=lambda x:K*q+j+(x<s)
    for t in range(T):
        new=[]
        for x in range(a):
            sx=(x-s)%a; own=P[x][-1]
            if t==0: src=lambda y,sx=sx: pat(k,y,K) if y>=0 else None; y0=0; ln=0
            else:
                y0,w,R=cl[sx][t-1]; L=P[sx][t-1]; ln=len(w)
                src=lambda y,y0=y0,w=w,R=R,L=L: pat(L,y,K) if y<y0 else (int(w[y-y0]) if y<y0+len(w) else pat(R,y,K))
            E=e(x); G=drive(k,lambda y:pat(own,y+E,K),src,y0,y0+ln+14*K); o=(own-E)%K
            r=normalize(k,G,o,y0,y0+ln+14*K)
            if r==('pure',): z=(y0+E,'',own)
            else:
                l=next(y for y in range(y0,y0+ln+14*K) if G[y]!=pat(o,y,K)); z=(l+E,r[1],(own+r[2])%K)
            new.append(z)
        for x in range(a): cl[x].append(new[x]); P[x].append(new[x][2])
    if mutate: y0,w,R=cl[0][T-1]; cl[0][T-1]=(y0,w,(R+1)%K)
    for x in range(a):
        t=0; seq=cl[x]
        for y in range(Y-2*K):
            while t<T and y>=seq[t][0]+len(seq[t][1]): t+=1
            v=pat(P[x][t] if not(mutate and x==0 and t==T) else seq[T-1][2],y,K) if t==T or y<seq[t][0] else int(seq[t][1][y-seq[t][0]])
            if t==T and T and y>seq[T-1][0]+3*K*k+len(seq[T-1][1]): break
            if g[y*a+x]!=v: return False
    return True
if __name__=='__main__':
    ks=range(2,int(sys.argv[1])+1,2); r=[partA(k) for k in ks]; print('(A) even k = 2..%s'%sys.argv[1],len(r),'failures',r.count(False),flush=True)
    random.seed(8); n=b=0
    for k,am,T in ((2,9,5),(4,9,6),(6,7,7),(8,5,8),(10,4,8)):
        for _ in range(12):
            a=random.randint(2,am); s=random.randint(0,a-1); j=random.randint(0,k); n+=1; b+=not partB(k,a,j,s,T)
        print('(B)',k,'total',n,'differences',b,flush=True)
    print('(C) control: last right type moved by 1, detected',sum(not partB(4,a,j,s,4,True) for a,j,s in ((3,0,1),(4,2,3),(5,4,2),(3,1,0))),'/ 4')
