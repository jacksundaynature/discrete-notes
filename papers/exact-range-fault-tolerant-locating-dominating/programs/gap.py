"""d >= d0: every admissible n with N(d) < n and F(d,n) < 2d+C has a system of size F(d,n) (C, d0 from ic.KIND).  With Theorem 3 (ic.py) this gives n0(d)=L(d).
Each system is checked again from the definitions (window.check).  usage: gap.py SYS KIND d0 d1"""
import subprocess,sys,time
from lower import F,N
from window import parse,check
from ic import KIND
exe,k,d0,d1=sys.argv[1],sys.argv[2],int(sys.argv[3]),int(sys.argv[4]);t0=time.time();fail=0
A,D,dmin,C,u=KIND[k+':IC']
for d in range(d0,d1):
    assert d>=dmin
    n=N(k,d)+1;c=0;miss=[]
    while F(k,d,n)[0]<2*d+C:
        if n*d%2==0:
            s,e=F(k,d,n);c+=1
            r=subprocess.run([exe,k,str(d),str(s),str(e),'200','p'],capture_output=True,text=True,check=True).stdout
            if not r.startswith('found'):miss.append((n,s,e))
            else:
                w=check(k,d,n,s,*parse(r.split('\n',1)[1],s));assert w is None,(d,n,w)
        n+=1
    print(k,'d',d,'N',N(k,d),'n with F<2d+%d'%C,'up to',n-1,'systems',c,'missing',miss,round(time.time()-t0),flush=True);fail|=miss!=[]
sys.exit(fail)
