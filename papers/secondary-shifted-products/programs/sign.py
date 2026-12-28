"""Integer partition counts and rational inequalities for the sign proof."""
from fractions import Fraction as Q

limit = 4098
sigma = [0]*(limit+1)
for d in range(1, limit+1):
    for k in range(d, limit+1, d):
        sigma[k] += d
p = [1]
for n in range(1, limit+1):
    v, rem = divmod(sum(sigma[j]*p[n-j] for j in range(1,n+1)), n)
    assert rem == 0
    p.append(v)

# Independently count by largest allowed part.
dp = [1]+[0]*limit
for part in range(1,limit+1):
    for t in range(part,limit+1):
        dp[t] += dp[t-part]
assert dp == p
print("p(4098) =",p[-1])
signs = {-1:[], 0:[], 1:[]}
for n in range(1,4097):
    a,b,c,d = p[n-1:n+3]
    value = b*(2*b*b-3*a*c)+a*a*d
    signs[(value>0)-(value<0)].append(n)
assert signs[-1] == list(range(1,114,2)) and not signs[0]
print("negative, zero, positive:",*(len(signs[k]) for k in (-1,0,1)))
assert 113 in signs[-1] and 115 in signs[1]
print("Rejected positivity from 113 and negativity at 115.")

h = Q(2,3)
assert 3*6/(16*(1+h)**2) < Q(1,2)
assert 2*(1+Q(1,6)/(h*(1+h))) < Q(7,3)
assert 2*Q(7,3)**3 < 26 and 6*Q(5,3)**3 < 28
assert Q(64**10,2**64) == Q(1,16)
majorant = 6+Q(156*256,62)+Q(156*28,16)
assert majorant < 1000
lower = lambda c: Q(3,4)-Q(2,64)-Q(c,4096)
assert lower(1000)>0 and lower(5000)<0
print("error majorant",majorant,"lower bound",lower(1000))
print("Rejected the same positivity test with error constant 5000.")
