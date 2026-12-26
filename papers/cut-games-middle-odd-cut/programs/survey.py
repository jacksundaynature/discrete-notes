import subprocess,os,sys
D=os.path.dirname(os.path.abspath(__file__))
def G(N,*C): return list(map(int,subprocess.run([D+'/cut',str(N)]+[str(c) for c in C],capture_output=True,text=True,check=True).stdout.split()))
def ap(g):
    N=len(g)
    for p in range(1,N//3):
        s=g[p]-g[0]
        for pre in (0,):
            if all(g[i+p]-g[i]==s for i in range(N-p)): return p,s
    return None
def rle(g):
    # group (a,b) alternations
    out=[];i=0
    while i<len(g):
        if i+1<len(g):
            a,b=g[i],g[i+1];k=1
            while i+2*k+1<len(g) and g[i+2*k]==a and g[i+2*k+1]==b:k+=1
            out.append(f"({a},{b})^{k}" if k>1 else f"{a},{b}");i+=2*k
        else: out.append(str(g[i]));i+=1
    return ' '.join(out)
if __name__=='__main__':
    for x in (4,6,8,10):
        base=G(24*x,1,x)
        for y in range(3,4*x+2,2):
            g=G(24*x,1,x,y);r=ap(g)
            print(x,y,'period',r,'same as {1,x}' if g==base else '', '' if g==base or r is None or r[1]==2 else rle(g[:r[0]]),flush=True)
