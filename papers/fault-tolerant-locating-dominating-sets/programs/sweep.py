import subprocess,sys
sys.path.insert(0,'programs')
from F import F
d,n0,n1,T=int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]),float(sys.argv[4])
f=open('data/found.txt','a')
def run(k,n,s,T,sd):return subprocess.run(['programs/find',k,str(d),str(n),str(s),str(T),str(sd)],capture_output=True,text=True).stdout
for k in('RED','DET','ERR'):
    ok=0;bad=[];exc=[];viol=[]
    for n in range(max(n0,d+1),n1+1):
        if n*d%2:continue
        s=F(k,d,n);o=''
        if s<=n:
            for sd in(1,2,3):
                o=run(k,n,s,T,sd)
                if o.startswith('OK'):break
        if o.startswith('OK'):ok+=1;f.write(o)
        else:bad.append((n,s,o.split()[-1] if o else '-'))
        a,q={'RED':(2,d+1),'DET':(3,d+2),'ERR':(3,d+1)}[k]
        if s!=-(-a*n//q):
            exc.append(n)
            if run(k,n,s-1,T,1).startswith('OK'):viol.append(n)
    print(k,'d',d,'n',n0,'-',n1,'found',ok,'not found (n,s,best)',bad,'exceptional',exc,'exceptional but s0 found',viol,flush=True)
