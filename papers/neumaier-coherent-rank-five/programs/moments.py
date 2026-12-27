"""Cross-check via rooted triangle counts and two trace forms."""


def parameters():
    for s in range(2,70):
        for e in range(1,s):
            for a in range(1,71-s):
                n = s+a
                if a*e % s:
                    continue
                k = s-1+a*e//s
                if (k-s+1)*(e-1) % (s-1):
                    continue
                lam = s-2+(k-s+1)*(e-1)//(s-1)
                if n*k%2 or n*k*lam%6:
                    continue
                h = k-1-lam
                for p in range(e,k):
                    for m in range(p+1,k+1):
                        if (k*h-(a+s-1-k)*p)%(m-p):
                            continue
                        b = (k*h-(n-1-k)*p)//(m-p)
                        c = n-1-k-b
                        if min(b,c)<1 or b*s%a:
                            continue
                        for x in range(h+1):
                            for y in range(h+1):
                                if x==y or (b*m-k*y)%(x-y) or (b*e-(s-1)*y)%(x-y):
                                    continue
                                d = (b*m-k*y)//(x-y)
                                g = (b*e-(s-1)*y)//(x-y)
                                f = k-d
                                if min(d,f)<=0 or g<0 or 2*g>s-1 or (d-g)*s%a:
                                    continue
                                i = (d-g)*s//a
                                if not 0<=i<=e or d*x%b or d*(h-x)%c:
                                    continue
                                G,H = d*x//b,d*(h-x)//c
                                if G>m or H>p:
                                    continue
                                for t in range(lam+1):
                                    if d*(lam-t)%f:
                                        continue
                                    u = d*(lam-t)//f
                                    if u>lam or t>=d or lam-u>=f or u>d:
                                        continue
                                    for z in range(min(b,k-m+1)):
                                        if b*(k-m-z)%c:
                                            continue
                                        w = b*(k-m-z)//c
                                        if w>min(b,k-p) or k-p-w>=c or k-m-z>c:
                                            continue
                                        yield (n,k,lam,e,s,d,f,b,c,m,p,x,y,z,w,g,i,t,u), [
                                            (0,1,1,0,0), (d,t,u,G,H), (f,lam-t,lam-u,m-G,p-H),
                                            (0,x,y,z,w), (0,h-x,h-y,k-m-z,k-p-w)]


def act(cols,v):
    return tuple(sum(a*b for a,b in zip(v,row)) for row in zip(*cols))


def integral(data,A):
    n,k,lam,e,s,d,f,b,c,m,p,x,y,z,w = data[:15]
    r = (1,d,f,b,c)
    # Extract all the rooted triple counts, one column at a time.
    for j in range(1,5):
        col = A[j]
        N = []
        for t,q in enumerate(act(A,col)):
            a,rem = divmod(q-(k-p)*(j==t)-(lam-p)*col[t]-p*r[j],m-p)
            if rem or not 0<=a<=r[j]-(j==t):
                return False
            N.append(a)
        for t,q in enumerate(act(A,N)):
            M = r[j]-(j==t)-col[t]-N[t]
            E,rem = divmod(q-y*col[t]-z*N[t]-w*M,x-y)
            F = col[t]-E
            for h,value in enumerate((0,E,F,N[t],M)):
                if rem or not 0<=value<=r[j]-(j==t):
                    return False
                if j==t and r[j]*value%2:
                    return False
                if h==j==t and n*r[j]*value%6:
                    return False
    return True


def ranks(A,n):
    power = [tuple(int(i==j) for i in range(5)) for j in range(5)]
    orig,reg = [],[]
    for j in range(9):
        orig.append(n*power[0][0])
        reg.append(sum(col[i] for i,col in enumerate(power)))
        power = [act(A,col) for col in power]
    # Pencil of Hankel matrices, singular at each multiplicity.
    roots = []
    for a in range(1,n):
        mat = [[orig[i+j]-a*reg[i+j] for j in range(5)] for i in range(5)]
        basis = []
        for col in zip(*mat):
            row = list(col)
            for pivot in basis:
                p = next(t for t in range(5) if pivot[t])
                row = [x*pivot[p]-y*row[p] for x,y in zip(row,pivot)]
            if any(row):
                basis.append(row)
        roots.extend([a]*(5-len(basis)))
    return roots


if __name__ == '__main__':
    total = ok = 0
    for data,A in parameters():
        if not integral(data,A):
            continue
        total += 1
        n = data[0]
        dims = ranks(A,n)
        if len(dims)==5 and sum(dims)==n:
            print(data,dims)
            ok += 1
            if n==70:
                for i in (1,2,3,4):
                    B = list(A)
                    B[i] = tuple(x+(j==1)-(j==2) for j,x in enumerate(A[i]))
                    if integral(data,B):
                        raise ValueError("control survived")
                    print("rejected: perturb column",i)
    print("integral, spectral",total,ok)
