# Theorems 1 and 2 (and Theorem 2 of Part II) against l and p from the mex rule, M = max(N,T)+2, 2N, 2N+3
import random,sys
from core import *
from collections import Counter
C=Counter();exe=sys.argv[1]
def run(W,name):
    HH={}
    for w in W:
        k=w[1:2]+w[3:]
        if k not in HH: HH[k]=packets(k[0],*k[1:])
    J=[(w,M) for w in W for M in sorted({max(w[1],len(HH[w[1:2]+w[3:]])-1)+2,2*w[1],2*w[1]+3})]
    for (w,M),(_,b,c,l,p) in zip(J,direct(exe,[game(*w,M) for w,M in J])):
        a,N,s,D,I,y=w;H=HH[w[1:2]+w[3:]];T=len(H)-1;r=row(N,D,I,y);f=ell(*w,c,H);g=table(*w,c,H)
        if r=='A': r+=' late' if T>N-I-2 else ' early'
        z='sigma=+1' if s>0 else 'sigma=-1, a>=2D' if a>=2*D else 'sigma=-1, a<2D'
        C[name,r,z,'l',l==f]+=1;C[name,r,z,'p',p==period(a,N,s,D,I,y,c)]+=1;C['control: l+1',l==f+1]+=1
        if s<0 and a<2*D: C['control: f without the exceptions of Theorem 2','exception N=%d'%N if f!=g else 'no exception',l==g]+=1
        if s<0 and I==0 and N>=3 and D<a<D+y: C['(3): l=max(f,c+h+D-a+y)',l==max(g,c+a+b+D-a+y)]+=1
W=[(a,N,1,D,I,y) for N in range(2,8) for D in range(1,9) for a in sorted({D,D+1,2*D,3*D+2}) for I in range(N) for y in range(D+1)]
W+=[(a,N,-1,D,I,y) for N in range(2,8) for D in range(1,9) for a in sorted({D+1,*range(D+1,2*D),2*D,2*D+1,3*D+2}) for I in range(N) for y in range(D+1) if admissible(a,N,-1,D,I,y)]
run(W,'grid')
random.seed(56);W=[]
while len(W)<4000:
    s=random.choice((1,-1));N=random.randint(2,13);D=random.randint(1,30);a=random.randint(D,2*D if random.random()<.5 else 70);I=random.choice((0,random.randrange(N)));y=random.randint(0,D)
    if admissible(a,N,s,D,I,y): W.append((a,N,s,D,I,y))
run(W,'random');show(C)
# {1,2N,c}, y=1, I<=N-3, e=N-I-2: the preperiod of the outcomes (win or loss), computed directly, against e(b+c+2)-b-1 of Miklos and Post, and l
R=Counter()
for N in range(3,8):
    for I in range(N-2):
        for M in (2*N,2*N+1):
            b=2*N;c=M*(b+1)+2*I+2;e=N-I-2;p=c+1;L=(e+3)*(b+c+2);w=[]
            for n in range(L): w.append(int(any(n>=q and not w[n-q] for q in (1,b,c))))
            u=max(n for n in range(L-p) if w[n]!=w[n+p])+1
            R['{1,2N,c}, outcomes: e(b+c+2)-b-1',u==e*(b+c+2)-b-1]+=1;R['{1,2N,c}, Grundy values: larger by 1',ell(1,N,1,1,I,1,c)==u+1]+=1
show(R)
