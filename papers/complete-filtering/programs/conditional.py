"""Check the game with a disclosed count, by backward induction."""
from fractions import Fraction as F
from games import classical


def value(i,n,m):
    # At a record choose between no future record and optimal future play.
    future, none = F(0), F(1)
    for k in list(range(m+n,m,-1)) + list(range(i,0,-1)):
        future += max(F(0),none-future)/k
        none *= F(k-1,k)
    return future


def threshold(i,n,m):
    if m == 0:
        return classical(n)[0]
    d = m+n
    scores = [F(1,d)]
    tail = F(0)
    for k in range(d-1,m-1,-1):
        tail += F(1,k)
        scores.append(k*tail/d)
    for k in range(i-1,0,-1):
        tail += F(1,k)
        scores.append(k*m*tail/(i*d))
    return max(scores)


def check():
    assert value(3,2,1) == F(1,2)
    assert value(2,1,2) == F(1,2)
    assert value(3,1,2) < classical(3)[0]
    count = 0
    for N in range(2,41):
        for i in range(1,N):
            n = N-i
            for m in range(i+1):
                u = value(i,n,m)
                assert u == threshold(i,n,m)
                assert u <= classical(n+m)[0] <= classical(n)[0]
                assert (u == classical(n)[0]) == (m == 0 or (n,m) == (2,1))
                count += 1
    print("Count disclosed: 2 <= N <= 40, all I and m:", count)
    print("Control rejected equality with the disclosed positions at I=3, n=1, m=2")
    print("PASS")


if __name__ == "__main__":
    check()
