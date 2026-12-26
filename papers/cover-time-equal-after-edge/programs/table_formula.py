# the formula of Section 3 for all starts of the path with 2R+1 vertices and the edge a_1 b_1, against exact values
from fractions import Fraction as F
from visited_sets import cover_all
for R in range(2,11):
    n=2*R+1; t=cover_all(n,[(i,i+1) for i in range(n-1)]+[(R-1,R+1)])[0]
    assert t[R]==5*R*R+F(R-7,3)
    for j in range(1,R+1):
        f=(R-j)*(R+j+1)+(2*R+1)*(2*R-F(4,3))+F(j*(R*R+1),R*(3*R-1)); assert t[R-j]==t[R+j]==f
        if R==7: assert f==246-j*j-F(9*j,14)
print('formula for every start confirmed for R=2..10')
