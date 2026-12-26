# pure-Python check of data/base.txt, independent of cyc.cpp: lengths 1..1997 all present, W and W0 good.
import sys
def good(w):
    n=len(w);S=[0]
    for c in w*2:S.append(S[-1]+(c=='1'))
    for m in range(1,n//2+1):
        A=[S[i+m]-S[i] for i in range(n)]
        seen=bytearray(n)
        for s in range(n):
            if seen[s]:continue
            orb=[];p=s
            while not seen[p]:seen[p]=1;orb.append(A[p]);p=(p+m)%n
            L=len(orb)
            if L<5:
                if len(set(orb))==1:return False
                continue
            run=0;prev=None
            for v in orb+orb[:4]:
                run=run+1 if v==prev else 1;prev=v
                if run>=5:return False
    return True
if __name__=='__main__':
    assert not good('00') and not good('0'*9) and not good('1100') and good('10') # hand controls
    lo,hi=int(sys.argv[1]),int(sys.argv[2]);D={int(l.split()[0]):l.split()[1] for l in open(sys.argv[3])}
    bad=[n for n in range(lo,hi+1) if n not in D or len(D[n])!=n or set(D[n])-set('01') or not good(D[n]) or not good(D[n]+'0')]
    print('range',lo,hi,'failures',bad)
