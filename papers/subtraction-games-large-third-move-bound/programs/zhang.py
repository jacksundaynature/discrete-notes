"""The family a=1, b=2k>=6, c=(k-1)(b+1)=h(w-1)/2 (Zhang, Proposition 2.5(6)): least eventual period from the rule alone.
Expected: b-1 for this c, and c'+1 for c'=c+h, c+2h (Proposition 2.5(5)).  Control: b=4, which the proposition excludes."""
def least(a,b,c):
    N=(a+b+10)*(b+c);z=bytearray(N)
    for n in range(N):
        z[n]=not((n>=a and z[n-a])or(n>=b and z[n-b])or(n>=c and z[n-c]))
    for p in range(1,b+c+1):
        if z[N-c-p:N-p]==z[N-c:]:return p
bad=0
for k in range(3,31):
    b=2*k;h=b+1;c=(k-1)*h
    if least(1,b,c)!=b-1 or any(least(1,b,c+m*h)!=c+m*h+1 for m in(1,2)):bad+=1;print('FAIL',k)
print('k=3..30: failures',bad);print('control b=4, c=5: least period',least(1,4,5),'(b-1=3)')
raise SystemExit(1 if bad else 0)
