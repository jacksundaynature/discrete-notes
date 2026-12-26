# Upper bound U for W on all trees; dumbbells attain it; ratio of the best dumbbell to n^2/3 (ln n - .5 ln ln n)
from trees import *; from bounds_fn import *; import math
bad=0;c=0
def db(n,l):
    p=n-l; a=l//2; adj=[[] for _ in range(n)]
    def e(u,v): adj[u].append(v); adj[v].append(u)
    for i in range(p-1): e(i,i+1)
    for x in range(l): e(0 if x<a else p-1,p+x)
    return adj
for n in range(4,15):
    for a in trees(n):
        l=sum(len(x)==1 for x in a); c+=1; bad+= sum(map(sum,dist(a)))>2*U(n,l)
for n in range(4,41):
    for l in range(2,n-1): bad+= sum(map(sum,dist(db(n,l))))!=2*U(n,l)
print('trees',c,'bad',bad)
for n in (10**2,10**3,10**4,10**5,10**6):
    h=0;best=(0,0); 
    beta=lambda l:l/n
    H=[0.0]
    for i in range(1,n+1): H.append(H[-1]+1/i)
    for l in range(2,n,max(1,n//5000)):
        x=l/n; best=max(best,((1/3-x*x/2+x**3/6)*H[l],l))
    print(n,'best l',best[1],'max/(n^2) ~',round(best[0],4),'minus (ln n - .5 ln ln n)/3 =',round(best[0]-(math.log(n)-.5*math.log(math.log(n)))/3,4))
raise SystemExit(bad>0)
