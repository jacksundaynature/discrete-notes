"""least |S| compatible with relations (a)-(d) of the proof (exact integers), against ceil(3n/4) and 18n/25"""
def f(n):
    b=None
    for U2 in range(0,n+1,2):
        for U1 in range(n-U2+1):
            for S2 in range(3*U1//2+1):
                S1=3*U1+2*U2-2*S2
                if S1<2*U2:continue
                S0=max(S2,-(-(2*S1+S2)//3));t=n-U1-U2
                if S0+S1+S2<=t and (b is None or t<b):b=t
    return b
for n in range(8,52,2):
    v=f(n);print(n,'least |S|',v,'ceil(3n/4)',-(-3*n//4),'below 3/4' if 4*v<3*n else '');assert 25*v>=18*n and (n>=22 or 4*v>=3*n)
