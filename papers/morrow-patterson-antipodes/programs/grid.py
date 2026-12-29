"""Compare a direct triangular sine sum with the four-term formula."""
from math import acos, cos, sin, pi, fsum, sqrt


def require(ok):
    if not ok:
        raise ValueError("grid check failed")


def grid(N):
    return [(m, j) for m in range(1, N) for j in range(1, N+1) if (m+j) % 2]


def direct(N, m, j, p, q):
    A, B = pi/N, pi/(N+1)
    # Prefix sums over the second frequency.
    partial = [0.0]
    for k in range(1, N):
        partial.append(partial[-1] + sin(k*j*B)*sin(k*q*B))
    kernel = fsum(sin(i*m*A)*sin(i*p*A)*partial[N-i] for i in range(1, N))
    return 8*kernel*sin(m*A)*sin(j*B)/(N*(N+1)*sin(p*A)*sin(q*B))


def closed(N, m, j, endpoint=True):
    M = N+1
    A, B = pi/N, pi/M

    def F(h, k):
        if k == M:
            return N if h == N and endpoint else 0
        a, b = h*A, k*B
        return cos(b/2)**2/(sin((a+b)/2)*sin((b-a)/2))

    delta = F(m-1,j-1) - F(m+1,j-1) - F(m-1,j+1) + F(m+1,j+1)
    return (-1)**j * sin(m*A)*sin(j*B)*delta/(N*M*sin(A)*sin(B))


def main():
    for N in range(4, 20, 2):
        nodes = grid(N)
        opposite = {(N-m, N+1-j) for m, j in nodes}
        require(opposite.isdisjoint(nodes))
        for p, q in nodes:
            for m, j in nodes:
                require(abs(direct(N,m,j,p,q) - int((m,j) == (p,q))) < 1e-10)
            value = fsum(abs(direct(N,m,j,N-p,N+1-q)) for m,j in nodes)
            require(value > 1.000001)
        for m, j in nodes:
            require(abs(direct(N,m,j,1,1) - closed(N,m,j)) < 1e-10)
        require(abs(closed(N,N-1,N) - closed(N,N-1,N,False) - 1/(N+1)) < 1e-10)
        print("n=%2d nodes=%3d cardinal, antipodes, signed coefficients OK" % (N-2,len(nodes)))
    require(abs(fsum(abs(direct(4,m,j,1,1)) for m,j in grid(4)) - (2+3/sqrt(5))) < 1e-12)
    for t, expected in [(0.25, 1+sqrt(5)/4), (-0.25, sqrt(5)/2),
                        (cos(pi/5), 1), (-cos(pi/5), 2+sqrt(5)/5)]:
        value = fsum(abs(direct(4,m,j,2,5*acos(t)/pi)) for m,j in grid(4))
        require(abs(value - expected) < 1e-12)
    print("degree two: four axis values OK")
    print("rejected: central equality and deletion of the endpoint term")
    print("n, lambda at (cos A, cos B) divided by (n+2)^2")
    for N in (8, 16, 32, 64, 128, 256, 512, 1024):
        value = fsum(abs(closed(N,m,j)) for m,j in grid(N))
        print("%4d %.8f" % (N-2, value/N**2))
    for steps in (10000, 20000):
        def integrand(t):
            return sin(pi*t)*(1+cos(pi*t))*(4/(1-t*t)-6/(9-t*t))
        est = 2*fsum(integrand((i+0.5)/steps) for i in range(steps))/(pi**3*steps)
        print("midpoint panels=%d %.9f" % (steps, est))


if __name__ == "__main__":
    main()
