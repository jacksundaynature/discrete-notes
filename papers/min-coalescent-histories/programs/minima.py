"""Least numbers of matching coalescent histories (paper, Section 5). Exact integers.
usage: python3 minima.py EXHAUSTIVE_LEAVES PRUNED_LEAVES      (saved output: 20 46)"""
import sys
def combine(x,y,L):                      # values B(1..L) of a root with child profiles x,y (index i = argument i+1)
    s=0;o=[]
    for j in range(1,L+1): s+=x[j]*y[j];o.append(s)
    return tuple(o)
def exhaustive(K):                       # all shapes with <=K internal vertices
    T={0:[(1,)*(K+3)]}
    for n in range(1,K+1):
        L=K-n+1;T[n]=[]
        for a in range((n-1)//2+1):
            for i,x in enumerate(T[a]):
                for j,y in enumerate(T[n-1-a]):
                    if 2*a==n-1 and j<i: continue
                    T[n].append(combine(x,y,L))
        v=[w[0] for w in T[n]];m=min(v);yield n+1,len(v),m,v.count(m)
def pruned(K,scalar=False):              # keep undominated profiles; scalar=True is a deliberately wrong rule
    T={0:[(1,)*(K+3)]}
    for n in range(1,K+1):
        L=K-n+1
        c=sorted({combine(x,y,L) for a in range((n-1)//2+1) for x in T[a] for y in T[n-1-a]})
        yield n+1,c[0][0]
        keep=[]
        for w in c:
            if not any(all(p<=q for p,q in zip(k,w)) for k in keep): keep.append(w)
        T[n]=c[:1] if scalar else keep
if __name__=="__main__":
    E,P=int(sys.argv[1]),int(sys.argv[2]);ex={}
    print("complete enumeration: leaves, shapes, minimum, number of minimising shapes")
    for m,s,v,k in exhaustive(E-1): ex[m]=v;print(m,s,v,k)
    pr=dict(pruned(P-1));print("pruned computation: leaves, minimum")
    for m in pr:
        if m>E: print(m,pr[m])
    print("both agree for 2 <= leaves <= %d:"%E,all(ex[m]==pr[m] for m in ex))
    wr=dict(pruned(19,True));bad=[m for m in wr if wr[m]!=pr[m]]
    print("control, one profile kept per size: first wrong at",bad[0],"leaves:",wr[bad[0]],"instead of",pr[bad[0]])
