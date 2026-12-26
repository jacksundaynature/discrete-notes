import subprocess,os,sys,hashlib
D=os.path.dirname(os.path.abspath(__file__))
def gf(N,x,y): return list(map(int,subprocess.run([D+'/fast',str(N),str(x),str(y),'p'],capture_output=True,text=True).stdout.split()))
def per(N,x,y):
    r=subprocess.run([D+'/fast',str(N),str(x),str(y)],capture_output=True,text=True).stdout.split()
    return (int(r[2]),int(r[3])) if r[2]!='none' else None
def windows(x,d,Nf=140):
    y=3*x-d;P=per(Nf*x,x,y)
    if not P: return None
    p,s=P;g=gf(p,x,y);last={};runs=[]
    for e,v in enumerate(g):
        k=(v,e&1)
        if k in last and last[k][2]==e-2: last[k][2]=e
        else:
            r=[k,e,e];last[k]=r;runs.append(r)
    return p,s,runs
def sig(w):
    return hashlib.md5(repr([r[0] for r in w[2]]).encode()).hexdigest()[:6]
if __name__=='__main__':
    for x in map(int,sys.argv[1:]):
        prev=None
        for d in range(1,x,2):
            w=windows(x,d)
            s=(w[0]/x,w[1],len(w[2]),sig(w)) if w else None
            print(x,d,'%.3f'%(d/x),s,flush=True)
