# Mean cover time on the cycle (floating point): covered arc of L vertices, position x in it.
# full=True: the clock stops only at the end of the trip that completes the cover.
import numpy as np, sys
from fractions import Fraction as F
def ring(N,full=False):
    nxt={}  # v[L][x], uniform: after covering, 0
    v=[None]*(N+1)
    for L in range(N-1,0,-1):
        A=np.eye(L); b=np.zeros(L); w=1.0/(N-1)
        for x in range(L):
            for t in range(1,N//2+1):
                p=w if 2*t<N else w/2
                y=x+t                      # clockwise
                if y>=N-1: b[x]+=p*(t if full else N-1-x)
                elif y>=L: b[x]+=p*(t+v[y+1][y])
                else: b[x]+=p*t; A[x,y]-=p
                y=x-t                      # anticlockwise
                if -y>=N-L: b[x]+=p*(t if full else x+N-L)
                elif y<0: b[x]+=p*(t+v[L-y][0])
                else: b[x]+=p*t; A[x,y]-=p
        v[L]=np.linalg.solve(A,b)
    return v[1][0]
if __name__=="__main__":
    print('N  E T  E T/N  E T_full')
    for N in (3,4,5,6,8,10,20,40,80,120,160):
        e=ring(N); print(N,round(e,6),round(e/N,5),round(ring(N,True),6),flush=True)
