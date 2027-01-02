import sys
def fall(n,A):
    nb=[[] for _ in range(2*n)]
    for i in range(n):
        for y in A[i]: nb[i].append(n+y); nb[n+y].append(i)
    N=2*n; order=[0]; 
    for v in order:
        for w in nb[v]:
            if w not in order: order.append(w)
    col=[-1]*N
    def go(k):
        if k==N: return 1
        v=order[k]; c0=0
        for c in range(3):
            if k==0 and c: break
            if any(col[w]==c for w in nb[v]): continue
            col[v]=c
            if all(-1 in (s:=[col[x] for x in nb[w]]) or len(set(s))==2 for w in nb[v]+[v]): c0+=go(k+1)
            col[v]=-1
            if c0: return 1
        return c0
    return go(0)
for n in range(7,12):
    t=g=0;bad=[]
    for l in open(f'g{n}.txt'):
        z=list(map(int,l.split()))[1:]; A=[z[3*i:3*i+3] for i in range(n)]
        if any(len(set(A[i])&set(A[j]))>1 for i in range(n) for j in range(i)): continue
        g+=1
        if not fall(n,A): bad.append(A)
    print(n,g,len(bad),bad)
A=[[i,(i+1)%8,(i+3)%8] for i in range(8)]; print('MK (8 points, lines i,i+1,i+3) fall:',fall(8,A))
