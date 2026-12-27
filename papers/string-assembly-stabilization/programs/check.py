"""Read the search transcript, check constructions, and extract the atlas."""
from collections import Counter
from itertools import combinations_with_replacement
import sys

def w(n):
    return bin(n).count("1")

def size(n, q):
    return ((n - 1) // q).bit_length()

def valid(n, q, t, e, chain, ids):
    if len(chain) != size(n,q)+t+e+1 or chain[0] != 1:
        return False
    seen = {1}
    for x, y in zip(chain, chain[1:]):
        if y <= x or not any(y-z in seen for z in seen):
            return False
        seen.add(y)
    return (0 < len(ids) <= q and all(0 <= i < len(chain) for i in ids)
            and sum(chain[i] for i in ids) == n << t)

def lower(n):
    # Subtract the binary length of the multiplier chain from the bound.
    m = n.bit_length()-1
    best = m+3
    for z in [1]+[1+(1<<j) for j in range(1,m+1)]:
        if w(n*z)>=9:
            best = max(best, (n*z).bit_length()-1+4-(0 if z==1 else z.bit_length()))
    return best

def load(src):
    rows = {}
    certs = set()
    limits = {}
    for line in open(src):
        data = line.split()
        if data[0]=='row':
            n,q,e,t,u = map(int,data[1:])
            assert (n,q) not in rows
            rows[n,q] = e,t,u
        elif data[0]=='horizon':
            limits[int(data[1])] = int(data[2])
        elif data[0]=='screened':
            print(line.strip())
        else:
            j = data.index('/')
            n,q,t,e = map(int,data[:4])
            a = list(map(int,data[4:j]))
            ids = list(map(int,data[j+1:]))
            assert valid(n,q,t,e,a,ids)
            certs.add((n,q,t,e))
    expected = {(n,q) for n in range(5,16384,2) for q in range(4,min(n,16)+1)}
    assert rows.keys()==expected
    needed = set()
    for (n,q),(e,t,u) in rows.items():
        assert 0<=e<=3
        if e==2:
            needed.add((n,q,0,2))
        if t<100:
            assert e==2 and u==100 and t>0
            needed.add((n,q,t,1))
        if u<100:
            assert e==3 and 1<=u<=6
            needed.add((n,q,u,2))
    assert certs==needed
    print("checked witnesses",len(certs))
    return rows,limits

def horizons(rows,limits):
    maxima = Counter()
    for (n,q),(e,t,u) in rows.items():
        if e<2:
            continue
        d = size(n,q)
        cap = 2**(d-3)
        G = n//cap+w(n%cap)
        x,y = 2,3
        L = 1
        for f in range(7):
            if n*2**f <= q*2**d*x:
                H = 2*(d+1+L+min(4*q-w(n)-4,8*q-G-1))-f
                maxima[q] = max(maxima[q],H)
            L += min(4,2**f)
            x,y = y,x+y
        assert x==55 and x<2**6
    assert maxima==limits and max(maxima.values())==90
    print("maxima", *(maxima[q] for q in range(4,17)))

def extract(rows):
    table = []
    totals = Counter()
    old1,old2 = [],[]
    for (n,q),(e,t,u) in sorted(rows.items()):
        totals[e]+=1
        if e<2:
            continue
        d = size(n,q)
        m = n.bit_length()-1
        assert q+d-1>=m+2
        if t<100:
            k,b = t,1
            if n*2**k<=16384:
                old1.append((n,q))
                continue
        else:
            k,b = (0 if e==2 else u),2
            if k==100:
                assert n*128>16384
            elif n*2**k<=16384 and lower(n)==q+d+1:
                old2.append((n,q,k))
                continue
        table.append((n,q,d,k,b))
    assert len(old1)==5 and len(old2)==2481
    assert {n for n,q in old1}=={1111,2077,2215,4141,4423}
    print("initial 0 1 2 >=3", *[totals[j] for j in range(4)])
    print("removed",len(old1),Counter(k for n,q,k in old2))
    print("q remaining zero positive-1 positive-2 open")
    for q in range(4,17):
        sub=[(k,b) for n,j,d,k,b in table if q==j]
        print(q,len(sub),sum(k==0 for k,b in sub),sum(0<k<100 and b==1 for k,b in sub),
              sum(0<k<100 and b==2 for k,b in sub),sum(k==100 for k,b in sub))
    print("K",sorted(Counter(k for n,q,d,k,b in table).items()))
    print("positive indices (n q K eventual_excess)")
    with open('grid.tsv','w') as out:
        print('n q d K stable_F_minus_t'.replace(' ','\t'),file=out)
        for n,q,d,k,b in table:
            if 0<k<100:
                print(n,q,k,b)
            value = q+d-1+b
            print(n,q,d,k if k<100 else '?',value if k<100 else '>= '+str(value),sep='\t',file=out)
    assert len(table)==19557 and sum(k<100 for n,q,d,k,b in table)==17937

def independent(n,q,t,b):
    # Plain target search without doubling masks, residue tests or cap charges.
    target = n<<t
    def coins(chain, amount, available):
        if amount==0:
            return True
        if not available or chain[-1]*available<amount:
            return False
        if available==1:
            return amount in chain
        for j in reversed(range(len(chain))):
            if available*chain[j]<amount:
                break
            if amount>=chain[j] and coins(chain[:j+1],amount-chain[j],available-1):
                return True
        return False
    def visit(chain, left):
        if not left:
            return coins(chain,target,q)
        possible = {x+y for x,y in combinations_with_replacement(chain,2)
                    if x+y>chain[-1] and (x+y)*q*2**(left-1)>=target}
        return any(visit(chain+[x],left-1) for x in sorted(possible,reverse=True))
    return visit([1],size(n,q)+t+b)

def controls():
    a=[1,2,4,5,9,14,23,46,92,184,368,736]
    assert valid(1111,4,1,1,a,[5,11,11,11])
    assert not valid(1111,4,1,1,a,[5,11,11])
    assert not valid(1111,4,1,1,a,[4,11,11,11])
    assert not valid(1111,4,1,1,a[:-1]+[735],[5,11,11,11])
    assert not valid(1111,4,1,1,a[:-1],[5,11,11,11])
    assert not independent(1111,4,0,1)
    assert independent(1111,4,1,1)
    assert not independent(15839,7,1,1)
    assert independent(15839,7,2,1)
    assert not independent(10117,5,2,2)
    assert independent(10117,5,3,2)
    print("negative controls and three first-hit boundaries passed")

def family():
    count=0
    for d in range(17,121):
        for q in range((4*d+9)//3,3*d+4):
            for t in range(11):
                P=2**(d+t)
                target=q*P-2**t
                def ladder(cap):
                    return target//cap+w(target%cap)
                assert ladder(P)==q-1+d
                assert ladder(2*P)==q//2+d and ladder(4*P)<=q
                c,rem=divmod(target,3*P//2)
                if q%3:
                    assert (c+(w(rem)+1)//2<=q)==(2*q>=3*d-5)
                if q<2*d-1:
                    assert 8*q-1+5*(d-3)>10*q+4
                count+=1
    print("family arithmetic",count)

if __name__=='__main__':
    assert __debug__
    data,bounds=load(sys.argv[1])
    horizons(data,bounds)
    extract(data)
    controls()
    family()
