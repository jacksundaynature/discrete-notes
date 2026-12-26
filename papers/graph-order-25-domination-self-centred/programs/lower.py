# Table for the Proposition: numbers of uncovered vertices in the greedy procedure, for all n <= 20 and all degree pairs.
from math import isqrt
def run(n,d,D):
    U=n-1-D; seq=[U]; j=1
    while U: U-=max(min(2,U),-(-U*(d+1)//(n-j))); j+=1; seq.append(U)
    return seq                      # len(seq) = number of vertices used
for n in range(5,25):
    k=isqrt(n-1)+1; P=[(d,D) for d in range(k+1,n-1) for D in range(d,n-1) if n*d%2==0 or D>d]
    bad=[(d,D,run(n,d,D)) for d,D in P if len(run(n,d,D))>k]
    w=max(P,key=lambda p:len(run(n,*p)),default=None)
    print("n",n,"k",k,"pairs",len(P),"first pair",P[0] if P else None,run(n,*P[0]) if P else "","pairs needing more than k:",bad if len(bad)<3 else len(bad))
