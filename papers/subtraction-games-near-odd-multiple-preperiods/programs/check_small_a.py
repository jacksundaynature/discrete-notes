# Section 7: (15) to (17), Lemma 3, the overlaps of Lemma 4, the places of Lemma 5; sigma=-1
from core import *
from collections import Counter
C=Counter()
def ck(k,v): C[k,bool(v)]+=1
for N in range(2,8):
    for D in range(1,9):
        for I in range(N):
            for y in range(D+1):
                E=D-y if I==N-1 else 0;e=y if I==0 else E
                for M in (2,3,N+3):
                    J=M*N+I;Y=M*D+y;n=(min(M,8)+2)*(J+N);x,A=seq(N,D,J,Y,n)
                    ck('(15)',all(A[i]<=x[i-J-2]+Y+D+E for i in range(J+2,n)));ck('(16)',all(A[i]<=x[i-2]+D+e for i in range(2,n)));ck('(17)',all(A[i]+Y<=x[i+J-1]+D+e for i in range(n-J+1)))
                    if I==0 and y: ck('control: (16) without the term y for I=0',all(A[i]<=x[i-2]+D for i in range(2,n)))
def word(a,N,D,I,y,M):
    """blocks by unit, and the places with a value that is not standard"""
    _,b,c=game(a,N,-1,D,I,y,M);J=M*N+I;Y=M*D+y;nK=4*(J+N)+8;x,A=seq(N,D,J,Y,nK);L=2*a*(nK-3);g=grundy(a,b,c,L);ty=['']*L;un=[0]*L;good=True
    for K in range(nK-1):
        z=2*a*K
        for lo,hi,t,v in ((-A[K],-x[K],'B',(3,2)),(-x[K],a-A[K+1],'Z',(0,0)),(a-A[K+1],a-x[K],'S',(2,3)),(a-x[K],2*a-A[K+1],'O',(1,1))):
            for n in range(max(0,z+lo),min(L,z+hi)): ty[n]=t;un[n]=K;good&=g[n] in v
    ck('the blocks of Part II, Lemma 4',good)
    bad={(ty[n],un[n],n-2*a*un[n]) for n in range(L) if (ty[n],g[n]) in (('S',3),('B',2))}
    ov=[{un[n] for n in range(q,L) if ty[n]=='S'==ty[n-q]} for q in (a,b,c)]
    return bad,ov,J,Y
for N in range(2,8):
    for D in range(2,9):
        for I in range(N):
            for y in range(D+1):
                T=len(packets(N,D,I,y))-1;M=max(N,T)+2
                for a in range(D+1,2*D):
                    if not admissible(a,N,-1,D,I,y): continue
                    bad,ov,J,Y=word(a,N,D,I,y,M);z=M*D
                    if I>0 or a>=D+y: ck('Lemma 3: all values are standard',not bad);ck('Lemma 3: no option of B* is in B*',not any(ov));continue
                    ck('no option by b of B* is in B*',not ov[1])
                    if N>=3:
                        want={('S',J+e,m) for e in range(N-1) for m in range(a-Y,D-z)}|{('B',J+e,m) for e in range(1,N-1) for m in range(-Y,D-a-z)}|{('S',J+N,m) for m in range(a-D-Y,-z)}
                        ck('Lemma 4: units of the overlaps by a: J, by c: 2J or none',ov[0]=={J} and ov[2]<={2*J});ck('Lemma 4: there is an overlap by c (information)',bool(ov[2]))
                        ck('Lemma 5: the places that are not standard',bad==want);ck('control: Lemma 5 without the last interval',bad=={q for q in want if q[1]!=J+N})
show(C)
