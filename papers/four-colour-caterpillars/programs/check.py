"""Exact small checks. Inputs to poly and brute are compositions."""
from collections import Counter
from fractions import Fraction
from itertools import product, permutations


def check(condition):
    if not condition:
        raise ValueError("check failed")


def poly(alpha, h):
    # Base larger than the number of proper colourings. Extract all digits.
    n = sum(alpha)
    q = h * (h - 1)**(n - 1) + 1
    w = [q**i for i in range(h)]
    row = [1]*h
    for entry in alpha:
        row = [x * (sum(w)-x)**(entry-1) * (sum(row)-row[i])
               for i, x in enumerate(w)]
    z = sum(row)//(h-1)
    out = []
    while z:
        z, digit = divmod(z, q)
        out.append(digit)
    check(sum(out) == q-1)
    return out


def brute(alpha, h):
    # Rooted vertex enumeration, with leaves treated as separate vertices.
    parent = [-1]
    last = 0
    for i, a in enumerate(alpha):
        if i:
            parent.append(last)
            last = len(parent)-1
        parent.extend([last]*(a-1))
    out = [0]*((h-1)*len(parent)+1)
    stack = [((),0)]
    while stack:
        seq, t = stack.pop()
        if len(seq)==len(parent):
            out[t]+=1
            continue
        for c in range(h):
            if not seq or seq[parent[len(seq)]]!=c:
                stack.append((seq+(c,), t+c))
    while not out[-1]:
        out.pop()
    return out


def spine(word):
    counts = Counter()
    for colors in product(range(4),repeat=len(word)):
        if all(i!=j for i,j in zip(colors,colors[1:])):
            counts[tuple(sum(w for w,c in zip(word,colors) if c==i)
                         for i in range(2))]+=1
    return counts


def decode(counts, k):
    scale = counts[0,0]
    single = {}
    gaps = {}
    choices = [{}]
    def weight(assignment):
        v = Fraction(1)
        for i,c in assignment.items():
            v *= single[i]
            for j,b in assignment.items():
                if i<j and (i,j) in gaps:
                    t = Fraction(-1,3)**gaps[i,j]
                    v *= (1+t)/(1-t)
                    if b==c:
                        v *= (1+3*t)/(1-t)
        return v
    def residual(u,v):
        return Fraction(counts[u,v],scale)-sum(
            weight(a) for a in choices if len(a)>=3 and
            sum(i for i in a if a[i]==0)==u and sum(a)==u+v)
    for s in range(1,max(i+j for i,j in counts)+1):
        for i in single:
            j=s-i
            if i<j and j in single:
                ratio=residual(i,j)/(single[i]*single[j])
                if ratio!=1:
                    gaps[i,j]=next(g for g in range(1,k)
                                    if Fraction(-1,3)**g==(ratio-1)/(ratio+1))
        val=residual(s,0)-sum(weight(a) for a in choices
                              if len(a)==2 and sum(a)==s and max(a.values())==0)
        if val:
            check(val>0)
            single[s]=val
            choices.extend([a | {s:c}
                            for a in choices for c in (0,1)])
    return sorted(single),gaps


def det(rows):
    if not rows:
        return 1
    return sum((-1)**i * v * det([r[:i]+r[i+1:] for r in rows[1:]])
               for i,v in enumerate(rows[0]))


def contrast_rank():
    # Equal first weights and score (1,-1,0,0), diagonal included.
    p = 65521
    basis = {}
    for b,c in product(range(21), repeat=2):
        y = (1,1,b,c)
        row = list(y)
        path = [1]
        for _ in range(19):
            path.append((sum(row)-row[0])%p)
            row = [v*(sum(row)-a)%p for a,v in zip(row,y)]
        v = [(-1)**i*a for i,a in enumerate(path)]
        r = [v[i]*(v[19-j]-v[j])%p for i in range(10) for j in range(i,10)]
        for i in range(len(r)):
            if r[i]:
                if i not in basis:
                    inv=pow(r[i],-1,p)
                    basis[i]=[x*inv%p for x in r]
                    break
                r=[(x-r[i]*z)%p for x,z in zip(r,basis[i])]
    return len(basis)


def main():
    defect_test=contrast_rank()
    check(defect_test==53)
    print("restricted contrast k=20, grid 0..20, rank",defect_test,"of 55")
    scores=[(-3,-1,1,3),(-3,-1,3,1),(-3,1,-1,3),(-3,1,3,-1),
            (-3,3,-1,1),(-1,-3,1,3)]
    matrix=[[a*a,a*b,a*c,b*b,b*c,c*c] for a,b,c,d in scores]
    check(det(matrix)==184320)
    print("score determinant",det(matrix))
    for n in range(4,10):
        for mask in range(1<<(n-3)):
            cuts=[0]+[2+i for i in range(n-3) if mask>>i&1]+[n]
            alpha=tuple(j-i for i,j in zip(cuts,cuts[1:]))
            check(poly(alpha,4)==brute(alpha,4))
    print("direct colour enumeration vs packed integers: 126 oriented compositions, n=4..9")
    for w in [(1,0,2,0,0,0,3),(1,0,3,0,0,0,2)]:
        z=spine(w)
        values=[z[i] for i in [(0,0),(1,0),(2,0),(1,2)]]
        print("gap example",w,values,Fraction(values[0]*values[3],values[1]*values[2]))
        check(Fraction(values[0]*values[3],values[1]*values[2])!=
              1/(1-Fraction(-1,3)**2))
    runs=0
    for labels in [(1,2,3,4),(1,2,3,5),(1,2,3,6)]:
        for order in permutations(labels):
            for gaps in product((1,2),repeat=3):
                word=[order[0]]
                edges={}
                for i,g in enumerate(gaps):
                    word.extend([0]*(g-1)+[order[i+1]])
                    edges[tuple(sorted(order[i:i+2]))]=g
                check(decode(spine(word),len(word))==(list(labels),edges))
                runs+=1
    print("gap reconstructions",runs)
    x,y=(3,4,2,3),(4,2,3,3)
    check(poly(x,3)==poly(y,3))
    print("three-colour tie from section 6",poly(x,3))
    print("four-colour degree 8",[poly(a,4)[8] for a in (x,y)])
    check([poly(a,4)[8] for a in (x,y)]==[378,374])
    for j in range(1,8):
        a,b=(5,j,j,4,3),(4,j,j,5,3)
        check(poly(a,3)==poly(b,3))
        check(poly(a,2)!=poly(b,2))
        diff=sum(i*(i-1)*(v-u) for i,(v,u) in enumerate(zip(poly(a,4),poly(b,4))))
        check(Fraction(diff,4*3**(sum(a)-1))==Fraction(-70,729))
    print("family j=1..7: unequal at 2, equal at 3, normalized difference at 4 = -70/729")
    a=(3,1,1,2,2,3,4,2,1,1,3,2,1,5)
    b=(4,1,2,1,1,2,1,3,1,1,2,2,1,2,2,5)
    x,y=poly(a,4),poly(b,4)
    check(x[:12]==y[:12] and (x[12],y[12])==(0,4))
    values=[sum(v<<i for i,v in enumerate(z)) for z in (x,y)]
    check(values[0]%(2**64)==values[1]%(2**64))
    print("order 31 tie",hex(values[0]%(2**64)),x[12],y[12],abs(values[0]-values[1]))
    # Compare all 2^m orientations for a common multiset of nonzero differences.
    for k in range(2,21):
        m=k//2
        seen=set()
        for signs in product((-1,1),repeat=m-1):
            left=(1,)+signs
            t=left+(0,)*(k%2)+tuple(-a for a in reversed(left))
            z=sum(t[i]*t[j]*(-3)**(k-1-j+i) for j in range(k) for i in range(j))
            check(z not in seen)
            seen.add(z)
    print("mirror signs modulo reversal, unit magnitudes k=2..20: all distinct")
    values=[]
    for left in [(1,3,7),(1,-3,-7)]:
        t=left+tuple(-a for a in reversed(left))
        values.append(sum(t[i]*t[j]*(-3)**(5-j+i) for j in range(6) for i in range(j)))
    check(values==[485,485])
    print("nonunit control, two orientations tie in scaled distance sum",values)


if __name__=="__main__":
    main()
