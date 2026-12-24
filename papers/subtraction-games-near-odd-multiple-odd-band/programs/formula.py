"""python3 formula.py a b c : the parameters of the paper, the period of Theorem 1 (for large c) and, in rows 3 to 5, T and the preperiod of Theorem 2"""
import sys
from core import *
def find(a,b,c):
    for s in (1,-1):
        for D in range(1,a+1):
            if (b-s*D)%a or ((b-s*D)//a)%2==0: continue
            N=((b-s*D)//a+1)//2;M,r=divmod(c,a+b)
            for I in range(N):
                y=s*(r-(2*I+1)*a)
                if N>=1 and 0<=y<=D and admissible(a,N,s,D,I,y): yield a,N,s,D,I,y,M
def answer(a,b,c):
    for a,N,s,D,I,y,M in find(a,b,c):
        t='N=%d sigma=%+d D=%d I=%d y=%d M=%d: p=%d'%(N,s,D,I,y,M,period(a,N,s,D,I,y,c));H=I*D<=N*y<=(I+1)*D
        if not H: return t+' for large c'
        T=turns(N,D,I,y)[0];t+=', T=%d'%T
        if s<0 and a<2*D: return t+', l=%d (computed, not proved)'%(ell(a,N,s,D,I,y,c)+(a if N==2 and I==0 and T>0 and a<D+y else 0))
        return t+', l=%d'%ell(a,N,s,D,I,y,c)+('' if M>=max(N,T)+2 else ' (M too small for the theorem)')
    return 'not in the odd band'
if __name__=="__main__": print(answer(*map(int,sys.argv[1:4])))
