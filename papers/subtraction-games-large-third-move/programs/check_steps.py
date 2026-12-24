"""Steps of Sections 2 to 4: every 1<=a<b with hmin<=a+b<=hmax and EVERY residue r of c mod h=a+b.
Rows Y_t and times are read from the rule for wins and losses itself. x+ja is x moved by j steps.
usage: check_steps.py direct hmin hmax"""
import sys,subprocess
from collections import Counter
from math import gcd
C=Counter(); ex={}
def rec(k,ok,x):
    C[k,bool(ok)]+=1
    if not ok: ex.setdefault(k,[]).append(x)
def seq(a,b,c,n):
    z=bytearray(n)
    for i in range(n):
        if not((i>=a and z[i-a]) or (i>=b and z[i-b]) or (i>=c and z[i-c])): z[i]=1
    return z
def rows(z,c,h,T): return [frozenset(m%h for m in range((t+1)*c-h,(t+1)*c) if z[m]) for t in range(T+1)]
def kinks(Y,a,h): return {x for x in range(h) if x not in Y and (x+a)%h not in Y}
def target(v,k,s,a,h):
    "nearest kink from v in direction s, with its distance"
    for d in range(1,h+1):
        if (v+s*d*a)%h in k: return (v+s*d*a)%h,d
    return None,None
def lap(a,b,h,r,t,Y,k,al,q):
    "checks one lap t -> t+1; returns the signs of the kinks of Y[t]"
    Yn=Y[t+1]; s={}
    for x in k[t]:
        v=(x+r)%h; i,j=v in Yn,(v+a)%h in Yn
        rec('L3.2a exactly one of v,v+a in Y_{t+1}',i!=j,q); s[x]=1 if i else -1
    adj={x for x in k[t] if (x+a)%h in k[t] or (x-a)%h in k[t]}
    rec('L3.1b no three adjacent kinks',not any((x+a)%h in k[t] and (x+2*a)%h in k[t] for x in k[t]),q)
    img={x:(x+r+s[x]*a)%h for x in k[t] if x not in adj}
    rec('P3.5 K_{t+1} = images of the kinks without a neighbour, one to one',set(img.values())==k[t+1] and len(set(img.values()))==len(img),q)
    for x in adj:
        if (x+a)%h in k[t]: rec('L3.4a adjacent kinks have the signs +,-',(s[x],s[(x+a)%h])==(1,-1),q)
    tie={x for x in k[t] if (x+r)%h in k[t]}; inv={w:x for x,w in img.items()}
    for w in k[t+1]:
        if (w+r)%h in k[t+1]: x=inv[w]; rec('L3.3 an overlap comes from an overlap with equal signs',x in tie and s[x]==s[(x+r)%h],q)
    for x in k[t]:
        v=(x+r)%h
        if x in tie:
            C['control: every overlap has the sign +',s[x]==1]+=1
            if x not in adj and v not in adj:
                l,g=(x-a)%h,(x+2*a)%h; ok=l in al and g in al
                rec('L3.4b both neighbours switched on in lap t',ok,q)
                if ok: D=al[l]-al[g]; rec('L3.4b D<=b-2a',D<=b-2*a,q); C['control: D<b-2a',D<b-2*a]+=1
                rec('L3.4b sign +',s[x]==1,q)
        else:
            rec('L3.2b sign read from Y_t if no overlap',(s[x]==1)==(v in Y[t]) and (s[x]==-1)==((v+a)%h in Y[t]),q)
    if t+2<len(Y):
        for x in img:
            v=(x+r)%h
            if x in tie: continue
            z,d=target(v,k[t],s[x],a,h)
            if z is None or z not in img: continue
            if s[x]*s[z]==1: want=(d,s[x])
            elif d>=3: want=(d-2,s[x])
            else: want=(1,-s[x])
            w=img[x]; vv=(w+r)%h; sg=1 if vv in Y[t+2] else -1; zz,dd=target(vv,k[t+1],sg,a,h)
            rec('L4.3 target rule',d%2==1 and zz==img[z] and (dd,sg)==want,q)
    return s
def main():
    exe=sys.argv[1]; h0,h1=map(int,sys.argv[2:4]); J=[]
    for h in range(h0,h1+1):
      for a in range(1,(h+1)//2):
        b=h-a; dl=abs(b%(2*a)-a)
        for r in range(h):
            T=min(h+8,40); c=(T+4)*h+r; z=seq(a,b,c,(T+1)*c); Y=rows(z,c,h,T); k=[kinks(y,a,h) for y in Y]
            t2=min(T,6); c2=c+h; rec('L2.4 rows do not depend on c',rows(seq(a,b,c2,(t2+1)*c2),c2,h,t2)==Y[:t2+1],(a,b,r))
            rec('L3.1a K_0 has no adjacent kinks',not any((x+a)%h in k[0] for x in k[0]),(a,b,r))
            for t in range(T):
                al={}
                for m in range(t*c,t*c+(t+2)*h):
                    if z[m] and m%h not in al and (t==0 or m%h not in Y[t-1]): al[m%h]=m-t*c
                s=lap(a,b,h,r,t,Y,k,al,(a,b,r,t))
            if gcd(gcd(a,b),r)!=1: continue
            K=k[T-1]; u=set(s.values()); ti=any((x+r)%h in K for x in K); allc=len({x%gcd(a,b) for x in K})==gcd(a,b)
            e='B' if not K or u=={-1} else 'A' if u=={1} else 'H' if Y[T]==Y[T-1] else 'none'
            where='inner' if dl<=r<=h-dl else 'edge'
            if e=='none': C['last lap not settled yet',where]+=1; ex.setdefault('last lap not settled yet',[]).append((a,b,r)); continue
            if K: rec('L4.2 every class has a kink (last lap)',allc,(a,b,r))
            if ti: rec('T4.4 surviving overlaps => all signs +',e=='A',(a,b,r))
            J.append((a,b,60*h+r,e,where+(' with overlaps' if ti else '')))
    o=subprocess.run([exe],input='\n'.join('%d %d %d'%j[:3] for j in J),capture_output=True,text=True,check=True).stdout.splitlines()
    assert len(o)==len(J)
    for (a,b,c,e,w),l in zip(J,o):
        p=int(l.split()[4]); val={'H':a+b,'A':a+c,'B':b+c}
        rec('TA predicted sum, %s, %s'%(w,e),val[e]%p==0,(a,b,c)); C['control: always a+c, '+w.split()[0],val['A']%p==0]+=1
    for k in sorted(C,key=str): print(*k,C[k])
    print('exceptions:'); [print(' ',k,len(ex[k]),ex[k][:4]) for k in ex]
if __name__=='__main__': main()
