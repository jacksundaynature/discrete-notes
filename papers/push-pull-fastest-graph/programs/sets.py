"""Test of the bound b >= (D-5)x for the boundary of small sets, in the proof of Theorem 1.3, on random graphs with D = ceil(log N).
The sets are connected sets grown greedily to make the boundary small.  Not part of the proofs.  Exit status 3 on a failure or an undetected control."""
import math,random,sys
random.seed(23)
bad=ctl=n=0;lostmax=0;low=9
for N,R in ((1000,40),(10000,20),(100000,3)):
    D=math.ceil(math.log(N));m=int(N/(20*D*D))
    for _ in range(R):
        nb=[set() for _ in range(N)]
        for _ in range(D):
            p=list(range(N));random.shuffle(p)
            for i in range(0,N,2):
                a,b=p[i],p[i+1];nb[a].add(b);nb[b].add(a)
        lostmax=max(lostmax,max(D-len(x) for x in nb))
        for _ in range(60):
            s=random.randrange(N);U={s};b=len(nb[s]);inn={v:1 for v in nb[s]}
            for x in range(1,max(m,2)+1):
                n+=1;bad+=b<(D-5)*x;ctl+=b<(D-1)*x;low=min(low,(b-D*x)/x)
                g=max(inn.values());v=random.choice([w for w,c in inn.items() if c==g]);U.add(v);b+=len(nb[v])-2*inn.pop(v)
                for w in nb[v]:
                    if w not in U:inn[w]=inn.get(w,0)+1
print('greedy sets, D = ceil(log N): tested',n,'failures of b >= (D-5)x:',bad,' control b >= (D-1)x fails',ctl,' smallest b/x-D %.3f'%low,' largest number of lost edges at a vertex',lostmax)
sys.exit(3 if bad or not ctl else 0)
