"""Section 5: the arithmetic of Proposition 4 and tests on random elections. Exact arithmetic."""
from fractions import Fraction as F
from itertools import product
import random
def rows(n,tmax,strict=True):
    for t in range(1,tmax+1):
        for b in range(1,n+1):
            for k in range(2,t+1):
                if not (t*b<=n*k<(t+1)*b): continue
                for d in range(0,n-b+1):
                    gap=(k-1)*(n*k-t*b-d)-max(0,(k-1)*(b+d)-(t-1)*d)
                    if gap>0 or (gap==0 and not strict): yield t,k,b,d
# n<=9: finite reduction for all t: k*D < (d+1)b-d^2 with D=(2d+1)b-dn, 1<=d<=b-2
kmax=0
for n in range(1,10):
    for b in range(3,n+1):
        for d in range(1,min(n-b,b-2)+1):
            D=(2*d+1)*b-d*n
            if D<=0: assert (n,b,d)==(9,3,1); continue   # then 9k lies strictly between 3t and 3t+3: impossible
            kmax=max(kmax,((d+1)*b-d*d-1)//D)
print('n<=9: k <=',kmax,', so t <= n k/b <=',9*kmax//3)
assert not any(True for n in range(1,10) for _ in rows(n,9*kmax//3+5))
print('n<=9: no admissible row for any number of rounds')
print('n: smallest number of rounds with an admissible row (t,k,b,d), searched up to t=60')
print(' '.join(f'{n}:{next(rows(n,60),None)}' for n in range(10,33)))
# random elections: inequality at violations of one-round optima; no violation at stable outcomes in the proved range
H=[F(0)]
for j in range(1,20):H.append(H[-1]+F(1,j))
def viol(A,o,n,l,strong):
    u=[sum(i in A[r][o[r]] for r in range(l)) for i in range(n)]; out=[]
    for k in range(1,l+1):
        for r in range(l):
            for c in range(len(A[r])):
                S={i for i in A[r][c] if u[i]<k}
                if c==o[r] or not S or (not strong and S<=A[r][o[r]]): continue
                h=sorted((max(len(S&x) for x in A[q]) for q in range(l)),reverse=True)
                for t in range(1,l+1):
                    if h[t-1]*(t+1)>k*n: out.append((k,t,h[t-1],len(S)-h[t-1]))
    return u,out
def classify(A,o,n,l):
    u=[sum(i in A[r][o[r]] for r in range(l)) for i in range(n)]; base=sum(H[x] for x in u); m=min(u); st=True
    for r in range(l):
        for c in range(len(A[r])):
            w=[x-(i in A[r][o[r]])+(i in A[r][c]) for i,x in enumerate(u)]; g=sum(H[x] for x in w)-base
            if g>0: return 0
            if g==0 and min(w)<m: st=False
    return 2 if st else 1
rng=random.Random(113); cnt=[0,0,0]; vl=0
def check(A,n,l):
    global vl
    for o in product(*[range(len(x)) for x in A]):
        z=classify(A,o,n,l); cnt[z]+=1
        if z:
            _,v=viol(A,o,n,l,True); vl+=bool(v)
            for k,t,b,d in v:
                gap=(k-1)*(n*k-t*b-d)-max(0,(k-1)*(b+d)-(t-1)*d)
                assert k>=2 and t>=2*k and gap>=0 and (z==1 or gap>0),(k,t,b,d,gap)
            if z==2 and (n<=9 or l<=3): assert not v
for _ in range(2500):
    n=rng.randint(2,9);l=rng.randint(2,5);C=rng.randint(2,3) if l<5 else 2;p=rng.choice([.3,.5,.7])
    check([[{i for i in range(n) if rng.random()<p} for _ in range(C)] for _ in range(l)],n,l)
print('random elections: 2500; outcomes not optimal / optimal but not stable / stable:',cnt,'; violations:',vl)
# planted elections with ties: S in k=2 position, cyclic alternatives; here violations at one-round optima do occur
cnt=[0,0,0];vl=0
for n,l,s,b,extra in ((12,5,5,4,0),(11,5,5,4,0),(7,4,4,3,0),(32,5,15,11,0),(8,5,4,3,0),(10,6,4,3,0)):
    for _ in range(12):
        S=list(range(s)); rng.shuffle(S); rest=list(range(s,n)); A=[]
        for r in range(l):
            miss={S[(r*(s-b)+x)%s] for x in range(s-b)} if r else set()
            A.append([miss|{i for i in rest if rng.random()<1.0/l*1.3} if r else {i for i in rest if rng.random()<.4},set(S)-miss])
        check(A,n,l)
print('planted elections: 72; outcomes',cnt,'; violations at one-round optima:',vl)
# control: one-round optimum with a violation (32 voters, 5 rounds; from ANS-845, Section 4)
S=set(range(15)); A=[[set(range(15,23)),S]]
for lo,hi,p,q in ((0,3,23,24),(4,7,25,26),(8,11,27,28),(12,14,29,31)):
    P=set(range(lo,hi+1)); A.append([P|set(range(p,q+1)),S-P-({0} if lo==12 else set())])
cnt=[0,0,0];vl=0;check(A,32,5); print('control: violations at one-round optima:',vl); assert vl>=1
print('ALL OK')
