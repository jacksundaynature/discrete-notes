# Statement (II) for K_m with pendant leaves, by dynamic programming in rational arithmetic (Section 8).
# worst(V,cs)[j] = smallest product of j rates over all admissible orders (starting in the core) and all sets of j stages.
# Run as a program: (a) Proposition 8.1, product >= j!/D^j for j<=M (control: right side times 1.01); (b) (II) for all j, for 304 graphs,
# including graphs with c_2 >= m, where (II) is not proved; for j>M the bound with D in place of N fails, as the third number shows.
import sys
from fractions import Fraction as F
from functools import lru_cache
from math import factorial as f
sys.setrecursionlimit(10**6)
def solver(m,F=F):
    @lru_cache(None)
    def V(act,out):
        b=len(out); A=sum(F(b+r)/F(m-1+c) for c,r in act)
        if A==0: return (F(1),)
        nx=[V(tuple(sorted(act[:i]+((c,r-1),)+act[i+1:])),out) for i,(c,r) in enumerate(act) if r and (i==0 or act[i-1]!=act[i])]
        nx+=[V(tuple(sorted(act+((c,c),))),out[:i]+out[i+1:]) for i,c in enumerate(out) if i==0 or out[i-1]!=c]
        L=len(nx[0]); Q=[min(v[j] for v in nx) for j in range(L)]
        return tuple(min(Q[j:j+1]+([Q[j-1]*A] if j else [])) for j in range(L+1))
    return V
def worst(V,cs):
    cs=tuple(sorted(cs)); vs=[V(((c,c),),cs[:i]+cs[i+1:]) for i,c in enumerate(cs)]
    return [min(v[j] for v in vs) for j in range(len(vs[0]))]
def shapes(t,k,mx):
    if k==0:
        if t==0: yield ()
        return
    for a in range(min(t,mx),-1,-1):
        for r in shapes(t-a,k-1,a): yield (a,)+r
if __name__=='__main__':
    for m,T in ((3,14),(4,9),(5,7),(6,6),(7,5)):
        V=solver(m); M=m-1; n=ba=cb=bb=ca=0; low={}
        for t in range(1,T+1):
            for cs in shapes(t,m,t):
                P=worst(V,cs); N=M+t; D=M+cs[0]; n+=1
                for j in range(1,N+1):
                    if j<=M: ba+=P[j]*D**j<f(j); ca+=P[j]*F(D**j)<f(j)*F(101,100)
                    else: cb+=P[j]*D**j<f(j)
                    q=P[j]*N**j/f(j); bb+=q<1
                    if cs[1]>0 and j>M and (m not in low or q<low[m][0]): low[m]=(q,cs,j)
        print('m',m,'leaves<=',T,'shapes',n,'| (a) viol',ba,'(right side x1.01:',ca,') | j>M with D instead of N fails',cb,'| (b) viol',bb,'| c2>=1, j>M: smallest ratio %.4f'%float(low[m][0]),low[m][1:],flush=True)
