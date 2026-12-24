import subprocess,sys
sys.path.insert(0,'programs')
from pred import pred
n0,n1=int(sys.argv[1]),int(sys.argv[2]);ok=0;fail=[]
f=open('data/codes.txt','a')
for n in range(n0,n1+1):
    for d in range(3,n):
        if n*d%2:continue
        for k in('ID','LD'):
            s=pred(k,d,n)
            if s is None:continue
            for sd,T in((1,.5),(2,2),(3,6)):
                o=subprocess.run(['programs/find',k,str(d),str(n),str(s),str(T),str(sd)],capture_output=True,text=True).stdout
                if o.startswith('OK'):break
            if o.startswith('OK'):ok+=1;f.write(o)
            else:fail.append((k,d,n,s,o.split()[-1]));print('not found',k,'d',d,'n',n,'s',s,'best',o.split()[-1],flush=True)
    print('n',n,'found so far',ok,'not found',len(fail),flush=True)
