"""Section 7: exactly one pair of runs is lost. (C1) = Theorem 7.1: this happens iff there is i with x_i>=x_{i+1}<x_{i+2} such that the reduced cyclic sequence (delete x_i,x_{i+1}; x_{i+2} -> x_i-x_{i+1}+x_{i+2}) increases strictly; i is unique; the final boundaries are the reduced sequence.
(C2) = Lemma 7.2: number = sum over runs k of w, a>=0, c>=1, E>=0 of the products of binomials.
(C3) = Theorem 7.3, (C4) = Corollary 7.5, (C5) = Corollary 7.4.
controls: (C1) without x_{i+1}<x_{i+2} (uniqueness); x_{i+2} as the new value; (C3) with rho in place of rho+1; (C4) for longer words. usage: check_one.py l M"""
import itertools,sys
from collections import Counter,defaultdict
from math import comb
from words import run,comps
l,B=int(sys.argv[1]),int(sys.argv[2]); C=Counter(); F=defaultdict(Counter); A=defaultdict(Counter); W=set()
def bd(s): return [n for n in range(l) if s[n]!=s[(n+1)%l]]
def reduced(x,s,i,bad=False):
    k=len(x); g=lambda j:x[j%k]+l*(j//k); new=g(i)-g(i+1)+g(i+2)
    if bad: new=g(i+2)
    y=[(g(j),s[j%k]) for j in range(i+3,i+k)]     # the others, in order, k-3 of them
    y=[(new,s[(i+2)%k])]+y; return y, all(y[t][0]<y[t+1][0] for t in range(len(y)-1)) and y[-1][0]<y[0][0]+l
for s in itertools.product((-1,1),repeat=l):
    P=[n for n in range(l) if s[n]>0]; Q=[n for n in range(l) if s[n]<0]
    if not P or not Q: continue
    b=bd(s); K=len(b); sb=[s[n] for n in b]
    for jp in range(B+1):
        for jm in range(B+1):
            if abs(sum(s)+2*(jp-jm))>=l: continue
            for xx in comps(jp,len(P)):
                for yy in comps(jm,len(Q)):
                    e=[0]*l
                    for n,z in zip(P,xx): e[n]=z
                    for n,z in zip(Q,yy): e[n]=z
                    w,_=run([a*(1+2*c) for a,c in zip(s,e)]); W.add(w); A[w][jp,jm]+=1; bw=bd(w); one=len(bw)==K-2
                    if K<4: continue
                    E=[sum(e[(n-k)%l] for k in range((n-b[i-1])%l or l)) for i,n in enumerate(b)]; x=[n+z for n,z in zip(b,E)]; g=lambda j:x[j%K]+l*(j//K)
                    I=[i for i in range(K) if g(i)>=g(i+1)<g(i+2) and reduced(x,sb,i)[1]]; I2=[i for i in range(K) if g(i)>=g(i+1) and reduced(x,sb,i)[1]]
                    C['(C1) iff, unique',(len(I)==1)==one and len(I)<=1]+=1; C['control (C1): unique without the second inequality',len(I2)<=1]+=1
                    if one:
                        F[w][jp,jm]+=1; fin={(n,w[n]) for n in bw}
                        C['(C1) final boundaries',{(y%l,t) for y,t in reduced(x,sb,I[0])[0]}==fin]+=1; C['control (C1): wrong new value',{(y%l,t) for y,t in reduced(x,sb,I[0],True)[0]}==fin]+=1
def dist(E,L): return comb(E+L-1,E) if L>=1 and E>=0 else 0
def data(w):
    b=bd(w); K=len(b); kap=[(n-b[i-1])%l or l for i,n in enumerate(b)]; sg=[w[n] for n in b]; out=Counter()
    for k in range(K):
        # runs in order: k+1,...,k-1 (ordinary), then A,B,C. states: excess of the previous run
        o=[(k+t)%K for t in range(1,K)]
        for EC,a in itertools.product(range(B+1),repeat=2):
            st={(EC+a,)+((EC,0) if sg[k]>0 else (0,EC)):1}
            for i in o:
                n2=Counter()
                for (e,jp,jm),c in st.items():
                    for f in range(0,min(B,kap[i]-1+e)+1):
                        q=(f,jp+f*(sg[i]>0),jm+f*(sg[i]<0))
                        if q[1]<=B and q[2]<=B: n2[q]+=c*dist(f,kap[i]-f+e)
                st=n2
            for (e,jp,jm),c in st.items():
                for cc in range(1,kap[k]+e):
                    for EA in range(0,kap[k]-cc+e):
                        d1=dist(EA,kap[k]-cc-EA+e)
                        for EB in range(0,EA-a):
                                d=c*d1*dist(EB,EA-a-EB)*dist(EC,cc-EC+EB)
                                q=(jp+(EA if sg[k]>0 else EB),jm+(EB if sg[k]>0 else EA))
                                if d and q[0]<=B and q[1]<=B: out[q]+=d
    return out
def smul(f,g):
    r=Counter()
    for (a,b),x in f.items():
        for (c,d),y in g.items():
            if a+c<=B and b+d<=B: r[a+c,b+d]+=x*y
    return r
def sinv(n): return Counter({(j,j):1 for j in range(0,B+1,n)})           # 1/(1-(pq)^n)
def sadd(*fs):
    r=Counter()
    for f in fs:
        for k,x in f.items(): r[k]+=x
    return r
def closed(w,wrong=False):
    "sum over k of w_k [eps^2] H_k(v*+eps) / ((1-t^rho)^2 (1-t^(rho+1)))"
    b=bd(w); K=len(b); rho=K//2; kap=[(n-b[i-1])%l or l for i,n in enumerate(b)]; one=Counter({(0,0):1}); wt=[Counter({(1,0) if w[n]>0 else (0,1):1}) for n in b]; tot=Counter()
    for k in range(K):
        H=[one,Counter(),Counter()]; d=one
        for m in range(K):
            i=(k-m)%K; y=smul(sadd(one,wt[i]),sinv(1))          # y_m^* = (1+w_i)/(1-pq), slope d
            for _ in range(kap[i]-1): H=[smul(H[0],y),sadd(smul(H[1],y),smul(H[0],d)),sadd(smul(H[2],y),smul(H[1],d))]
            d=smul(d,wt[(i-1)%K])
        tot=sadd(tot,smul(wt[k],H[2]))
    if wrong: return smul(smul(smul(tot,sinv(rho)),sinv(rho)),sinv(rho))
    return smul(smul(smul(tot,sinv(rho)),sinv(rho)),sinv(rho+1))
def zero(w):
    "Theorem 6.1"
    P=w.count(1); M=l-P; rho=len(bd(w))//2; f=Counter({(i,j):comb(P-rho,i)*comb(M-rho,j) for i in range(B+1) for j in range(B+1)})
    for _ in range(l-2*rho): f=smul(f,sinv(1))
    return smul(f,sinv(rho))
def rho1(w):
    "explicit form for rho=1, multiplied out"
    P=w.count(1); M=l-P; t=Counter({(1,1):1}); f=Counter()
    pw=lambda i,j,c:Counter({(x,y):c*comb(i,x)*comb(j,y) for x in range(i+1) for y in range(j+1) if x<=B and y<=B})
    if P>=3: f=sadd(f,smul(pw(P-3,M-1,comb(P-1,2)),Counter({(1,0):1,(2,1):1})))
    if P>=2 and M>=2: f=sadd(f,smul(pw(P-2,M-2,2*(P-1)*(M-1)),t))
    if M>=3: f=sadd(f,smul(pw(P-1,M-3,comb(M-1,2)),Counter({(0,1):1,(1,2):1})))
    for _ in range(l-2): f=smul(f,sinv(1))
    return smul(f,sinv(2))
rg=[(p,q) for p in range(B+1) for q in range(B+1)]
for w in W:
    rho=len(bd(w))//2; c0=zero(w); c1=closed(w)
    if l<=2*rho+3: C['(C4) all start words = no loss + one loss, l<=2rho+3',all(A[w][k]==c0[k]+c1[k] for k in rg)]+=1
    else: C['control (C4): the same for l>2rho+3',all(A[w][k]==c0[k]+c1[k] for k in rg)]+=1
    if rho==1: r1=rho1(w); C['(C5) explicit form for rho=1',all(r1[k]==F[w][k] for k in rg)]+=1
    c=closed(w); c2=closed(w,True); C['(C3) closed form',all(c[p,q]==F[w][p,q] for p in range(B+1) for q in range(B+1))]+=1; C['control (C3): rho in place of rho+1',all(c2[p,q]==F[w][p,q] for p in range(B+1) for q in range(B+1))]+=1
    d=data(w); C['(C2)',all(d[p,q]==F[w][p,q] for p in range(B+1) for q in range(B+1))]+=1
print('l',l,'J <=',B)
for k in sorted(C): print(' ',k,C[k])
