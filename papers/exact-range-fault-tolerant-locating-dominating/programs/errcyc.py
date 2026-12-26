"""ERR:LD, s=F(d,n)>=2d+11, d>=41: t full orbits from a Langford sequence of defect 7 (found by search: triples x+y=z), r=d-2-3t partial parallel classes from short differences, then the delta missing incidences.
3 does not divide s: H = difference 2, forbidden difference 4; classes {i,i+1,i+2} and {i,i+3,i+6}.  3 divides s: H = difference 1, forbidden difference 2; classes {i,i+1,i+5}, i = c mod 3."""
import random,sys
from det import eg
def F(d,n):return -(-3*n//(d+1))
def exact(t,D):                               # triples (x,y,z), x+y=z, partition of D..D+3t-1 or D..D+3t without D+3t-1; backtracking from the last free position, restarts
    per=t%4 in((0,1) if D%2 else (0,3));top=2*t if per else 2*t+1;R=random.Random(t)
    for seed in range(10**5):
        free=(1<<(top+1))-2
        if not per:free&=~(1<<(2*t))
        left=set(range(D,D+t));P=[];cnt=[0]
        def rec(free):
            if not free:return True
            cnt[0]+=1
            if cnt[0]>3000:return False
            b=free.bit_length()-1;c=[j for j in left if b-j>0 and free>>(b-j)&1];R.shuffle(c);c.sort(key=lambda j:-j+R.random()*3)
            for j in c:
                left.remove(j);P.append((j,b-j+D+t-1,b+D+t-1))
                if rec(free&~(1<<b)&~(1<<(b-j))):return True
                left.add(j);P.pop()
            return False
        if rec(free):return P
def build(d,n,L,R):
    s=F(d,n);e=(d+1)*s-3*n;t=(d-2)//3;r=(d-2)%3;V=range(s);assert s>2*(7+3*t),(d,n,s)
    C=[(i,(i+x)%s,(i+z)%s) for x,y,z in L for i in V];h=1 if s%3==0 else 2
    m=(r*s-e)//3;assert (r*s-e)%3==0
    if s%3==0:
        cl=[(i,(i+1)%s,(i+5)%s) for c in range(r) for i in range(c,s,3)]
        if m>=0:cl=cl[:m]
    elif r==1:cl=[(3*i,3*i+1,3*i+2) for i in range(max(m,0))]
    elif r==2 and s%3==2 and e==1:             # first class misses s-2,s-1; the second one covers s-1 twice
        cl=[(3*i,3*i+1,3*i+2) for i in range(s//3)]+[tuple((s-1+3*(3*i+j))%s for j in range(3)) for i in range((s+1)//3)]
    elif r==2:
        a=min(max(m,0),s//3);cl=[(3*i,3*i+1,3*i+2) for i in range(a)]+[tuple(3*(3*i+j)%s for j in range(3)) for i in range(max(m,0)-a)]
    else:cl=[]
    if m<0:R.shuffle(C);C=C[:m]                # remove -m triples
    C=[set(c) for c in C+cl];assert len(C)==n-s,(len(C),n-s)
    need=[d-2]*s
    for c in C:
        for v in c:need[v]-=1
    assert min(need)>=0 and sum(need)==e
    B=[{(v+h)%s,(v-h)%s} for v in V];used=set();four=[]
    for w in [v for v in V for _ in range(need[v])]:
        while 1:
            i=R.randrange(len(C));A=C[i]|{w}
            if i in used or len(A)<4 or any(len(A&a)>2 for a in four) or any(B[u]|{u}<=A for u in A):continue
            used.add(i);C[i]=A;four.append(A);break
    return s,h,C
def verify(d,n,s,h,C):                         # the conditions of ERR:LD, from pairs
    if len(C)!=n-s or {len(c) for c in C}-{3,4}:return 'size'
    deg=[2]*s;pair={}
    for i,c in enumerate(C):
        for a in c:
            deg[a]+=1
            for b in c:
                if a<b:pair.setdefault((a,b),[]).append(i)
    if deg!=[d]*s:return 'degree'
    for l in pair.values():                    # |A^A'|>=3 can fail only for sets with two common elements
        for i in l:
            for j in l:
                if i<j and len(C[i]^C[j])<3:return 'traces'
    for u in range(s):
        a,b=sorted(((u+h)%s,(u-h)%s))
        for i in pair.get((a,b),[]):
            if len((C[i]^{a,b})-{u})<2:return 'detector'
    if s//(2 if h==2 and s%2==0 else 1)<5 or not eg([d-len(c) for c in C]):return 'H or edges'
    p=list(range(s))
    def f(x):
        while p[x]!=x:p[x]=p[p[x]];x=p[x]
        return x
    for c in C:
        c=list(c)
        for x in c:p[f(x)]=f(c[0])
    return 'ok' if len({f(x) for x in range(s)})==1 else 'connected'
if __name__=='__main__':
    fail=0
    for d in map(int,sys.argv[1:]):
        L=exact((d-2)//3,7);assert sorted(x for q in L for x in q)[0]==7 and all(x+y==z for x,y,z in L);R=random.Random(d);n=((d+1)*(2*d+8))//3;res={};ds=set()
        while F(d,n)<=2*d+17:
            if n*d%2==0 and F(d,n)>=2*d+11:
                b=build(d,n,L,R);k=verify(d,n,*b);res[k]=res.get(k,0)+1;ds.add((d+1)*b[0]-3*n)
            n+=1
        n+=n%2;s,h,C=build(d,n,L,R);c=[set(x) for x in C];tr=[i for i in range(len(c)) if len(c[i])==3];i=tr[0]   # control: exchange two memberships, one pair repeated
        x,y,q=sorted(c[i]);j=next(k for k in tr if x in c[k] and k!=i and y not in c[k] and q not in c[k]);z=next(v for v in c[j] if v!=x and not any({v,x}<=c[k] for k in (i,)));c[j].remove(z);c[j].add(y);c[i].remove(y);c[i].add(z)
        k=verify(d,n,s,h,c);fail|=set(res)!={'ok'} or k!='traces'
        print('ERR:LD d',d,'s >=',2*d+11,'results',res,'delta',min(ds),'-',max(ds),'control:',k,flush=True)
    sys.exit(fail)
