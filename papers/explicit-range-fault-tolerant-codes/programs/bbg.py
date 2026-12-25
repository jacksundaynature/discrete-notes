"""Perfect Langford sequences of Bermond, Brouwer and Germa (Theorem 2 of the report ZN 67/76): order m, defect D, m = 2D-1 mod 4, m>=2D-1.
Returned as pairs of positions (a,b); b-a runs through D..D+m-1.  In the text the order is called t."""
import sys
def rows(D,m):
    """(a0,b0,number): pairs (a0-j,b0+j), 0<=j<number"""
    assert m>=2*D-1 and (m-2*D+1)%4==0
    if D%2==0:
        t=(m-3)//4;d=D;h=d//2
        return [(2*t+1,2*t+d+2,t-h+1),(t+h-1,3*t+h+3,t-h+1),(d-2,4*t+4,h-1),(2*t+h+1,4*t+h+3,1),(h-1,4*t+h+4,h-1),(t+h,5*t+h+4,1),
                (2*t+d+1,6*t+6,h),(2*t+h,6*t+h+6,h-1),(6*t+5,6*t+d+5,t-h+1),(5*t+h+3,7*t+h+6,t-h+1)]
    t=(m-1)//4;e=D+1;h=e//2
    return [(2*t,2*t+e,t-h+1),(t+h-2,3*t+h+1,t-h+1),(e-3,4*t+2,h-1),(2*t+h,4*t+h+1,1),(h-2,4*t+h+2,h-2),(t+h-1,5*t+h+1,1),
            (2*t+e-1,6*t+3,h-1),(2*t+h-1,6*t+h+2,h-1),(6*t+2,6*t+e+1,t-h+1),(5*t+h,7*t+h+2,t-h+1)]
def pairs(D,m):return [(a-j,b+j) for a,b,k in rows(D,m) for j in range(k)]
def ok(D,m,P):return sorted(x for p in P for x in p)==list(range(1,2*m+1)) and sorted(b-a for a,b in P)==list(range(D,D+m))
def triples(D,m):return [(b-a,a+D+m-1,b+D+m-1) for a,b in pairs(D,m)]
if __name__=='__main__':
    bad=c=0
    for D in range(2,121):
        for m in range(2*D-1,2*D+200,4):
            P=pairs(D,m);c+=1;bad+=not ok(D,m,P);T=triples(D,m);bad+=sorted(sum(T,()))!=list(range(D,D+3*m)) or any(a+b!=z for a,b,z in T)
    print('sequences checked, 2<=D<=120, 2D-1<=m<2D+200:',c,'failures',bad)
    P=pairs(10,31);P[3]=(P[3][0]+1,P[3][1]);print('control, one wrong entry accepted:',ok(10,31,P));bad+=ok(10,31,P)
    c=0
    for D in(191,192,269,270,323,324):
        for m in range(2*D-1,6*D,4):c+=1;bad+=not ok(D,m,pairs(D,m))
    print('sizes of the proof, D in 191,192,269,270,323,324, m<6D:',c,'failures so far',bad)
    # parity: a perfect sequence needs m(2m+1)+(sum of the differences) even.  This decides between the two forms of the condition in the literature.
    for D in range(1,9):
        res=sorted({m%4 for m in range(1,41) if (m*(2*m+1)+sum(range(D,D+m)))%2==0});w=[0,1] if D%2 else [0,3];bad+=res!=w
    print('parity condition: m mod 4 in {0,1} for D odd, {0,3} for D even; failures',bad)
    sys.exit(bool(bad))
