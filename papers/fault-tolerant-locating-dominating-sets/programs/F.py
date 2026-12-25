def F(k,d,n):
    a,q={'RED':(2,d+1),'DET':(3,d+2),'ERR':(3,d+1)}[k];s=-(-a*n//q);e=q*s-a*n
    return s+(s%2==1 and (k=='RED' and e==0 or k=='DET' and e<=1))
