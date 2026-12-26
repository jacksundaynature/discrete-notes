"""Theorem 3: the greedy construction for k>=n(n-1)^2, carried out and checked from the definition."""
import random
random.seed(3);N=0;short=0
for n,T in((2,40),(3,60),(4,40),(5,15)):
    for t in range(T):
        r=random.randint(1,n-1);k=n*(n-1)**2+random.randint(0,3);m=random.choice([k+1,k+2,k+n,2*k,n*k])
        while True:
            base=random.sample(range(m),k);D=[]
            for i in range(n):
                s=set(base)if random.random()<.6 else set(random.sample(range(m),k))
                for _ in range(random.randint(0,3)):
                    o=sorted(set(range(m))-s)
                    if o:s.remove(random.choice(sorted(s)));s.add(random.choice(o))
                D.append(s)
            com=set.intersection(*D)
            if len(com)==0:break
            # a chore disliked by all is not allowed among the k: swap it away for one agent
            for e in com:
                i=random.randrange(n);o=sorted(set(range(m))-D[i]-com)
                if o:D[i].remove(e);D[i].add(random.choice(o))
            if not set.intersection(*D):break
            m+=1
        L=n*(n-1);U=set(range(r));used=set();B=[set() for _ in range(n)];near={}
        for j in range(r,n):
            near[j]=[i for i in range(n) if i!=j and len(D[i]-D[j])<L];X=set(D[j]).intersection(*[D[i] for i in near[j]])-used
            e=min(X);used.add(e);B[j].add(e)
        for j in range(r,n):
            for i in range(n):
                if i!=j and i not in near[j]:e=min(D[i]-D[j]-used);used.add(e);B[j].add(e)
        for e in range(m):
            if e not in used:B[random.choice([j for j in range(n) if e not in D[j]])].add(e)
        cost=lambda i,j:len(D[i]&B[j])+(j<r)
        assert all(cost(i,i)==1 for i in range(n)) and all(cost(i,j)>=1 for i in range(n) for j in range(n)) and sum(map(len,B))==m;N+=1
print('instances',N,'all with own cost 1 and every bundle >=1 for everybody')
