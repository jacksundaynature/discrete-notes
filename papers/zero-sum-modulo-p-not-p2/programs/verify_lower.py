# Brute force in integers: in the given sequence, no subsequence has sum = 0 mod n but != 0 mod n^2.
import itertools
def bad(a,n):
    for k in range(1,len(a)+1):
        for I in itertools.combinations(range(len(a)),k):
            s=[sum(a[i][j] for i in I) for j in range(len(a[0]))]
            if all(x%n==0 for x in s) and any(x%(n*n) for x in s): return False
    return True
e=[(1,0,0),(0,1,0),(0,0,1)]
a=[tuple(s*x for x in v) for v in e for s in (1,-1) for _ in range(2)]
print("length",len(a),"bad:",bad(a,3))
# controls: the checker must reject these
print("control (one extra e1):",bad(a+[e[0]],3))
print("control (one term changed to 4e1):",bad([(4,0,0)]+a[1:],3))
