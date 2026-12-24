"""python3 formula.py a b c : the parameters, the least period p, T and the least preperiod l"""
import sys
from core import *
def find(a,b,c):
    for s in (1,-1):
        for D in range(1,a+1):
            if (b-s*D)%a or ((b-s*D)//a)%2==0: continue
            N=((b-s*D)//a+1)//2;M,r=divmod(c,a+b)
            for I in range(N):
                y=s*(r-(2*I+1)*a)
                if 0<=y<=D and admissible(a,N,s,D,I,y): yield a,N,s,D,I,y,M
def answer(a,b,c):
    for a,N,s,D,I,y,M in find(a,b,c):
        T=len(packets(N,D,I,y))-1
        return 'N=%d sigma=%+d D=%d I=%d y=%d M=%d row (%s): p=%d, T=%d, l=%d'%(N,s,D,I,y,M,row(N,D,I,y),period(a,N,s,D,I,y,c),T,ell(a,N,s,D,I,y,c))+('' if M>=max(N,T)+2 else ' (M too small for the theorems)')
    return 'not in the odd band'
if __name__=="__main__": print(answer(*map(int,sys.argv[1:4])))
