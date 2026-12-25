"""(1) the words of Lemma 10 against codes.valid, n<=13; (2) the formulas for m(n), 3<=n<=60; (3) every pair of codes on C_a, C_b (a<=b<=LIM): is there
ONE exchange of two edges giving a code on C_(a+b)?  (4) the minimum over unions of cycles; (5) the words that attain the minima for LD and ID."""
import sys
from codes import *
from cycles import table,brute
cyc=lambda n:[1<<((v+1)%n)|1<<((v-1)%n) for v in range(n)]
def runs(n,S):
    """cyclic runs [(symbol,length)], starting with a 1-run; None if constant"""
    x=[S>>i&1 for i in range(n)]
    if len(set(x))==1:return None
    s=next(i for i in range(n) if x[i] and not x[i-1]);x=x[s:]+x[:s];r=[]
    for c in x:
        if r and r[-1][0]==c:r[-1][1]+=1
        else:r.append([c,1])
    return r
def word(k,n,S):
    full=S==(1<<n)-1
    if S==0 or k in('DET:IC','ERR:IC'):return False
    if k=='RED:IC':return full and n>=4
    if k=='ERR:LD':return full and n>=5
    if full:return k!='DET:LD' or n!=4
    r=runs(n,S);o=[l for c,l in r if c];z=[l for c,l in r if not c];m=len(o)
    if k=='LD':   # o[i] stands between z[i-1] and z[i]
        return max(z)<=2 and not any(o[i]==1 and z[i-1]==2 and z[i]==2 for i in range(m)) and not(n==4 and S in(5,10))
    if n<5:return False
    return max(z)==1 and min(o)>=(2 if k=='RED:LD' else 4)
def one(k,a,S,b,R):
    N=cyc(a+b)
    x=[S>>i&1 for i in range(a)];y=[R>>i&1 for i in range(b)]
    for i in range(a):
        for ref in(0,1):
            w=x[i:]+x[:i]
            if ref:w=w[::-1]
            for j in range(b):
                q=w+y[j:]+y[:j]
                if valid(k,N,sum(c<<t for t,c in enumerate(q))):return True
    return False
def canon(n,S):
    x=[S>>i&1 for i in range(n)];return min(tuple(z[i:]+z[:i]) for z in(x,x[::-1]) for i in range(n))
cl=lambda a,b:-(-a//b)
F={'LD':lambda n:cl(2*n,5),'RED:IC':lambda n:n if n>3 else None,'DET:IC':lambda n:None,'ERR:IC':lambda n:None,
 'RED:LD':lambda n:n if n<5 else cl(2*n,3),'DET:LD':lambda n:None if n==4 else cl(4*n,5),'ERR:LD':lambda n:n if n>4 else None,
 'ID':lambda n:{3:None,4:3,5:3}.get(n,n//2 if n%2==0 else (n+3)//2)}
LIM=9
for k in KINDS:
    if k!='ID':
        c=0
        for n in range(3,14):
            N=cyc(n)
            for S in range(1<<n):
                c+=1
                if valid(k,N,S)!=word(k,n,S):sys.exit('characterisation fails %s %d %s'%(k,n,bin(S)))
        print(k,'word characterisation agrees on',c,'pairs (n,S), n<=13')
    m,per=table(k,60);m.update({n:brute(k,n) for n in range(3,7)})
    if any(m[n]!=F[k](n) for n in range(3,61)):sys.exit('formula '+k)
    n0,p,q=per
    print('   formula agrees for 3<=n<=60; matrix period (n0,p,q)=',per)
    # smallest total over unions, by dynamic programming
    best={0:0}
    for n in range(3,61):
        t=[m[a]+best[n-a] for a in range(3,n+1) if m[a] is not None and best.get(n-a) is not None];best[n]=min(t) if t else None
    diff=[n for n in range(3,61) if best[n]!=m[n]];print('   n<=60 where a union is smaller than C_n:',diff)
    if (k!='ID' and diff) or (k=='ID' and diff!=list(range(11,61,2))):sys.exit('unions '+k)
    if k=='ID' and any(best[n]!=(n+1)//2 for n in diff):sys.exit('ID value')
    C={n:sorted({canon(n,S) for S in range(1,1<<n) if valid(k,cyc(n),S)}) for n in range(3,LIM+1)}
    tot=bad=0;ex=None
    for a in C:
        for b in C:
            if a<=b:
                for x in C[a]:
                    for y in C[b]:
                        tot+=1
                        if not one(k,a,sum(c<<t for t,c in enumerate(x)),b,sum(c<<t for t,c in enumerate(y))):
                            bad+=1;ex=ex or (''.join(map(str,x)),''.join(map(str,y)))
    print('   pairs of codes on C_a,C_b (3<=a<=b<=%d, up to symmetry): %d, not joinable by one exchange: %d'%(LIM,tot,bad),ex or '')
    if (k=='ID')!=(bad>0):sys.exit('merge '+k)
for n in range(5,81):                         # the words of Section 7 that attain the minima for LD and ID
    w='00101'*(n//5)+['','1','01','011','0101'][n%5]
    if not valid('LD',cyc(n),sum(1<<i for i,c in enumerate(w) if c=='1')) or w.count('1')!=F['LD'](n):sys.exit('word LD')
    if n>=6:
        w='01'*(n//2) if n%2==0 else '1'+'01'*((n-3)//2)+'11'
        if len(w)!=n or not valid('ID',cyc(n),sum(1<<i for i,c in enumerate(w) if c=='1')) or w.count('1')!=F['ID'](n):sys.exit('word ID')
print('words for LD and ID, n<=80: ok')
print('cycles: failures 0')
