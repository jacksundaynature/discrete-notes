"""Section 5 of paper.md, obstruction at k = 15 for the weights k/r (written by Codex)."""
from fractions import Fraction as F
from intervals import I, logq

k=15
q=k-1
N=k*k-k+1
gamma=(F(N,q)-logq(F(k*k,q)))/(N*N)
b=F(1,q)+2*q*gamma
a=logq(q)-1-q*q*gamma
C=(logq(k)+F(k*q,2)*logq(q))/N
weights={(2,2):F(1),(2,9):F(6,5),(9,9):F(5),(18,18):F(424,5)}
H={}
L={}
constant=I.of(0)
s_coefficient=F(0)
for (r,c),w in weights.items():
    z=F(k*k,r*c)
    constant += w*((logq(F(r,k))+a/2-C)/r
                   +(logq(F(c,k))+a/2-C)/c+b*z+gamma*z*z)
    s_coefficient += w*(F(k,r)+F(k,c)-2)
    for d in (r,c):
        H[d]=H.get(d,F(0))+w/d
        L[d]=L.get(d,F(0))+w*z
assert s_coefficient==0
lower_bound=constant-gamma*sum(L[d]*L[d]/H[d] for d in H)
assert lower_bound.lo>I.of(F(1,25)).hi
print('Weights:',weights)
print('Sum of weights:',sum(weights.values()))
print('s coefficient:',s_coefficient)
print('H:',H)
print('L:',L)
print('W minimum enclosed in:',I(lower_bound.lo,lower_bound.lo).upper_decimal(),
      lower_bound.upper_decimal())
print('PROVED BY INTEGER INTERVALS: W > 1/25; max G > 1/2300')
