# Section 11: (23), Lemma 13 and the bound for T; the rounds are followed by their numbers P,Q,j,o,y',D' only; T from the packets themselves
from core import turns,show
from collections import Counter
C=Counter();mx={}
def ck(k,v): C[k,bool(v)]+=1
def stop(N,D,I,y):
    tau=0;P=N-I-1;Q=I;j=o=1;yy,DD=y,D
    while 1:
        ck('(23)',N==j*Q+o*P+j*o and tau==N-1-P-Q)
        if P==0: return 'J',P,Q,j,o,yy,DD
        if Q==0: return 'O',P,Q,j,o,yy,DD
        if 2*yy<=DD:
            if P<Q+o: return 'J',P,Q,j,o,yy,DD
            if 2*yy==DD: return 'O',P,Q,j,o,yy,DD
            tau+=Q+o;P-=Q+o;j+=o;DD-=yy
        else:
            if Q<P+j: return 'O',P,Q,j,o,yy,DD
            tau+=P+j;Q-=P+j;o+=j;yy,DD=2*yy-DD,yy
def way(P,Q,j,o,y,D):
    """the largest (n-1)o+mj-S over the letters O that are not 0 at t1"""
    s=0
    for v0 in range(y+1,D+1):
        m,n,v=0,1,v0
        if P>=Q and (v0+y-1)%D+1<=y: continue
        while 1:
            v=(v+y-1)%D+1
            if v<=y:
                m+=1;S=m*(j+P)-n*Q
                if S>=0: break
            else: n+=1
        ck('m<=Q and n<=j+P',m<=Q and n<=j+P);s=max(s,(n-1)*o+m*j-S)
    return s
for N in range(2,19):
    for D in range(1,31):
        for I in range(N):
            for y in range(1,D):
                if not I*D<=N*y<=(I+1)*D: continue
                T=turns(N,D,I,y)[0];ty,P,Q,j,o,yy,DD=stop(N,D,I,y)
                if ty=='O': P,Q,j,o,yy=Q,P,o,j,DD-yy
                w=way(P,Q,j,o,yy,DD) if Q else 0
                C['type '+ty]+=1;ck('(24) and (26): T',T==N-1-Q+w);ck('time after t1 <= N-o',w<=N-o or not Q);ck('Theorem 3: T<=2N-3',T<=2*N-3)
                ck('control: T<=2N-4',T<=2*N-4);ck('control: (26) larger by 1',T==N-Q+w)
                if T>mx.get(N,(-1,))[0]: mx[N]=(T,(D,I,y))
show(C);print('largest T and the first example (D,I,y), N=2..18:',mx)
