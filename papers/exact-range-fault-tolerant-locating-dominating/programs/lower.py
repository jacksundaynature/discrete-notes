"""N(d): the largest admissible n with F(d,n)<=2d (ERR:IC) or <=2d-1 (DET:IC), its slack, and whether the lower-bound lemma applies"""
def F(k,d,n):
    p,q=(15,5*d+3) if k=='ERR' else (18,6*d+7);a=-(-p*n//q);e=q*a-p*n
    a+=(e in(1,3)) if k=='ERR' else e==1
    return a,q*a-p*n
def N(k,d):
    c=2*d if k=='ERR' else 2*d-1;n=((5*d+3) if k=="ERR" else 6*d+7)*c//(15 if k=="ERR" else 18)+1
    while F(k,d,n)[0]>c or n*d%2:n-=1
    return n
if __name__=='__main__':
    for k in('ERR','DET'):
        bad=[]
        for d in range(3,3000):
            n=N(k,d);s,e=F(k,d,n);ok=2*e<s if k=='ERR' else e<s
            if not ok:bad.append((d,n,s,e))
        print(k,'lemma does not apply:',bad)
