"""Going down from N(d): is F(d,n) attained?  Counting bound: ERR 4*delta>=(5r-8)s, r=d+1-floor((s-1)/2); DET 4*(delta-s+6*floor(s/2))>=6*r*s, r=d+1-floor(s/2)."""
import subprocess,sys
from lower import F,N
from window import parse,check
def excluded(k,d,s,e):
    if k=='ERR':r=d+1-(s-1)//2;return r>0 and 4*e<(5*r-8)*s
    r=d+1-s//2;return r>0 and 4*(e-s+6*(s//2))<6*r*s
if __name__=='__main__':
    exe,k=sys.argv[1:3]
    for d in map(int,sys.argv[3].split(',')):
        n=N(k,d);out=[]
        while 1:
            s,e=F(k,d,n)
            if excluded(k,d,s,e):out.append((n,s,e,'EXCLUDED'));break
            r=subprocess.run([exe,k,str(d),str(s),str(e),sys.argv[4],'p'],capture_output=True,text=True,check=True).stdout
            if not r.startswith('found'):out.append((n,s,e,'open'));break
            w=check(k,d,n,s,*parse(r.split('\n',1)[1],s));out.append((n,s,e,'attained' if w is None else 'system, '+w));n-=1+d%2
        print(k,d,out,flush=True)
