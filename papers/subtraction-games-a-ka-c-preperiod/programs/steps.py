"""Section 4 of the paper: the intermediate statements, checked for all (W,l_O,a,s) in a range, with T=2W-3.
The word: particle n has class X if (-n s mod a)<s, and the other class otherwise (X=O for even j, X=S for odd j).
(w) L consecutive particles contain floor or ceil of L*sigma particles of class S
(a) W*sigma>=l_O: B_{n-1}(T)>=l_O for all n of class O       (a') the dual statement (b)
(c) W*sigma<l_O: B_n(t)=beta_n for t>=T, beta_n is attained on an interval of length <=W-1, all sums are <W     (c') the dual statement (d)
control: with T-1 in place of T some statement fails for every W"""
from fractions import Fraction as F
from math import floor,ceil
def go(W,lO,a,s,Xis,T,full=True):
    lS=W-1-lO; X=[Xis if (-n*s)%a<s else ('S' if Xis=='O' else 'O') for n in range(a)]
    sig=F(X.count('S'),a); d=[-lO if x=='O' else lS+1 for x in X]; res=[]
    H=T+2*W+3; B=[[0]*a]
    for t in range(H): B.append([max(0,B[t][n-1]-lO) if X[n]=='O' else min(t+1,B[t][n-1]+lS+1) for n in range(a)])
    if full:
        for L in range(1,2*W+2):
            for n in range(a):
                q=sum(X[(n-i)%a]=='S' for i in range(L))
                if q not in(floor(L*sig),ceil(L*sig)): res.append('w')
    if W*sig>=lO and any(X[n]=='O' and B[T][n-1]<lO for n in range(a)): res.append('a')
    if W*sig<=lO+1 and any(X[n]=='S' and T-B[T][n-1]<lS for n in range(a)): res.append("a'")
    for dual in (0,1):
        if (W*sig<lO) if not dual else (W*sig>lO+1):
            e=d if not dual else [1-z for z in d]        # dual: O:+lO+1, S:-lS
            for n in range(a):
                S=0;be=0;arg=0;mx=0
                for L in range(1,3*W+a+1):
                    S+=e[(n-L+1)%a]
                    if S>be: be=S;arg=L
                    if L<=2*W and S>=W: res.append('sum')
                if arg>W-1: res.append('len')
                if any((B[t][n] if not dual else t-B[t][n])!=be for t in range(T,H)): res.append("c'" if dual else 'c')
    return set(res)
n=bad=0; sharp={}; ex=[]
for W in range(2,11):
    for lO in range(W):
        for a in range(2,41 if W<=6 else 27):
            for s in range(1,a):
                for X in 'OS':
                    r=go(W,lO,a,s,X,2*W-3); n+=1; bad+=bool(r)
                    if r and len(ex)<5: ex.append((W,lO,a,s,X,r))
                    if go(W,lO,a,s,X,2*W-4,False)&{'a',"a'",'c',"c'"}: sharp[W]=sharp.get(W,0)+1
print('cases',n,'failures',bad,ex); print('control: cases that fail with T-1, for each W',sharp)
