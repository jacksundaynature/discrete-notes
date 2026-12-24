"""Times of the switches inside a lap, once Y_t = Y_{t-1}+r+e*a (e=+1 or -1) for all laps >= s.
 alpha_t(x) = (first n = x mod h in lap t with z(n)=1) - t c for x in Y_t \\ Y_{t-1};
 e=+1: alpha_{t+1}(y+a+r) = max( alpha_t(y)+a [if y+r in Y_t], alpha_t(y+2a)+b [if y+2a+r in Y_t] )
 e=-1: alpha_{t+1}(y-a+r) = max( alpha_t(y)+b [if y+r in Y_t], alpha_t(y-2a)+a [if y-2a+r in Y_t] )
Also Proposition 2.2 (settled from tc+th, single switching, Y_t minus F_t inside Y_{t+1}) for ALL residues and all b>a (not only near odd multiples).
usage: check_times.py"""
import random
from collections import Counter
C=Counter(); ex={}
def rec(k,ok,x):
    C[k,ok]+=1
    if not ok: ex.setdefault(k,[]).append(x)
def seq(a,b,c,n):
    z=bytearray(n)
    for i in range(n):
        if not((i>=a and z[i-a]) or (i>=b and z[i-b]) or (i>=c and z[i-c])): z[i]=1
    return z
random.seed(22); L=14
G=[]
while len(G)<700:
    a=random.randint(1,16); b=random.randint(a+1,60); h=a+b
    r=random.randrange(h); G.append((a,b,r))
for a,b,r in G:
    h=a+b; c=(L+5)*h+r; z=seq(a,b,c,(L+1)*c)
    Y=[{n%h for n in range((t+1)*c-h,(t+1)*c) if z[n]} for t in range(L+1)]
    al=[None]; 
    for t in range(L+1):
        rec('P2.2(ii) settled from tc+th',all(z[n]==z[n+h] for n in range(t*c+t*h,(t+1)*c-h)),(a,b,r,t))
        if t:
            ch={}; cnt=Counter()
            for n in range(t*c,(t+1)*c):
                if z[n]!=z[n-h]: cnt[n%h]+=1; ch[n%h]=n-t*c
            rec('P2.2(i) single switching',max(cnt.values(),default=0)<=1,(a,b,r,t))
            al.append({x:ch[x] for x in Y[t]-Y[t-1]})
            F={(y+r)%h for y in Y[t-1]}
            rec('P2.2(iv) inertia: Y minus F stays',Y[t-1]-F<=Y[t],(a,b,r,t))
            rec('P2.2(iii) maximal independent',all((x in Y[t])==(x not in F and (x-a)%h not in Y[t] and (x+a)%h not in Y[t]) for x in range(h)),(a,b,r,t))
            rec('control: settled from tc+(t-1)h',all(z[n]==z[n+h] for n in range(t*c+(t-1)*h,(t+1)*c-h)),(a,b,r,t))
    for e in (1,-1):
        ok=[Y[t]=={(y+r+e*a)%h for y in Y[t-1]} for t in range(1,L+1)]
        s=L
        while s>0 and ok[s-1]: s-=1
        for t in range(s+2,L):              # Y_{t}, Y_{t-1}, Y_{t-2} are translates
            A,B=al[t],al[t+1]
            if e==1: p=lambda y:[A[y]+a]*((y+r)%h in Y[t])+([A[(y+2*a)%h]+b] if (y+2*a+r)%h in Y[t] else [])
            else: p=lambda y:[A[y]+b]*((y+r)%h in Y[t])+([A[(y-2*a)%h]+a] if (y-2*a+r)%h in Y[t] else [])
            rec('timing e=%+d'%e,set(B)=={(y+r+e*a)%h for y in A} and all(B[(y+r+e*a)%h]==max(p(y)) for y in A),(a,b,r,t))
            if A: rec('control: timing with a and b exchanged e=%+d'%e,all(B[(y+r+e*a)%h]==A[y]+(b if e==1 else a) for y in A),(a,b,r,t))
for k in sorted(C): print(k,C[k])
for k in ex: print(k,ex[k][:4])
