# makes the words that are to be checked and verifies the bookkeeping of the lengths.  args: data folder, and "small", "base", "short" (print words), "sha256" (number and SHA-256 of these three streams) or "cover"
import sys
d=sys.argv[1];what=sys.argv[2]
rd=lambda f:open(d+'/'+f).read().split()
ref,X2,*X=rd('t85h.txt');s=rd('phi0.txt')[0];im=[''.join(str((int(c)+a)%4) for c in s) for a in range(4)]
small=rd('small.txt');base=rd('base.txt');t=rd('short.txt');short=[(int(t[i]),t[i+1]) for i in range(0,len(t),2)]
lift=lambda v,r:X2+''.join(im[int(c)] for c in v)+X[r]
stream={'small':lambda:small,'base':lambda:base,'short':lambda:[lift(v,r) for r,v in short]}
if what in stream:print('\n'.join(stream[what]()))
if what=='sha256':
    import hashlib
    for k in stream:
        l=stream[k]();print(k,len(l),'words',hashlib.sha256(('\n'.join(l)+'\n').encode()).hexdigest())
if what=='cover':
    assert len(s)==85 and len(X)==85
    ell=[len(X2)+len(x) for x in X];assert sorted(l%85 for l in ell)==list(range(85))
    lo,hi=min(ell),max(ell);print('marker words: 85, lengths',lo,'to',hi,', every residue modulo 85 once')
    assert [len(w) for w in small]==list(range(1,150));B={len(w) for w in base};N0=2780;assert min(B)>=105 and max(B)==N0
    miss=[m for m in range(105,N0+1) if m not in B];print('base: words in G for all lengths 105 to',N0,'except',miss)
    assert all(m<150 for m in miss)
    S={(len(v),r) for r,v in short};assert len(S)==len(short)
    assert all((m,r) in S for m in miss for r in range(85))
    res={l%85:r for r,l in enumerate(ell)}
    # lengths above N0: n=85m+ell_r with r determined by n; m must be in B, or a length above N0, or (m,r) in the list of short lifts
    top=85*(N0+1)+hi
    for n in range(N0+1,top+1):
        r=res[n%85];m=(n-ell[r])//85;assert m>=1 and m<n and ((m,r) in S or m in B or m>N0),n
    print('every length',N0+1,'to',top,'is covered; for larger n the length m =(n-ell_r)/85 is larger than',N0)
    print('cover: ok')
