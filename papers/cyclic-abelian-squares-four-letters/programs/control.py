# control: compare naive with a slow test (slices and sorting) on all words of length <=7 over 4 letters, and on longer ones
import itertools,random,subprocess,sys
def slow(w):
    n=len(w);u=w*2
    return not any(sorted(u[s:s+m])==sorted(u[s+m:s+2*m]) for m in range(1,n//2+1) for s in range(n))
W=[''.join(p) for n in range(1,8) for p in itertools.product('0123',repeat=n)]
random.seed(5)
for t in [l.strip() for l in open(sys.argv[1])][:80]:
    W.append(t);i=random.randrange(len(t));W.append(t[:i]+random.choice('0123')+t[i+1:]);W.append(t[:-1] or '0')
o=subprocess.run([sys.argv[2]],input='\n'.join(W)+'\n',capture_output=True,text=True).stdout.split('\n')[:-1]
assert len(o)==len(W)
a=[x.endswith('ok') for x in o];b=[slow(w) for w in W]
print('control words',len(W),'agree',a==b,'square-free',sum(b),'with square',len(b)-sum(b));assert a==b
