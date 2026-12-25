"""The 28 kinds of pairs of Lemma 2.5 and the two inequalities that use them (Theorems 2(1) and 3).  An event of the lap s is (sigma-s,|delta|)."""
on=[('own',0,0),('own, c-point',-2,0),('neighbour',0,1),('neighbour, c-point',-2,1),('c',-1,0),('c, c-point',-3,0)]
off=[('own',-1,0),('neighbour',-1,1),('c',-2,0)]
kinds=[('i',e,f) for e in on for f in off]+[('ii',off[0],f) for f in on]+[('iii',e,f) for e in off[1:] for f in on[:2]]
def kt(e,f,g):
    n=g+f[1]-e[1];return e[2]-f[2]-n,e[2]+f[2]+abs(n)
for k,e,f in kinds:print(k,e[0],'->',f[0],'(k,tau)=(%d,%d)'%kt(e,f,1))
print('kinds',len(kinds),'; k+tau<=2 or (2,2):',all(sum(kt(e,f,1))<=2 or kt(e,f,1)==(2,2) for _,e,f in kinds),'; (2,2) occurs',sum(kt(e,f,1)==(2,2) for _,e,f in kinds))
def fails(less1=0,less2=0):
    """twice the two inequalities, for 3<=h<=300, for each h the smallest and the largest w of the parity of h, laps g=1..8; less: twice the amount by which the bound is lowered"""
    x=y=0
    for _,e,f in kinds:
        for g in range(1,9):
            k,t=kt(e,f,g)
            for h in range(3,301):
                for w in {2-h%2,h-2}:
                    if w<1:continue
                    b=(h+w)//2
                    x+=w*(h-1+t)+k*h>g*(w*(h+1)+2*h-less1)
                    y+=2*(b-1)+(2*h-3+t)*w+k*h>g*(2*h*(w+2)-less2)
    return x,y
print('coprime case, bound N1: failures',fails()[0],'; general case, bound h(w+2): failures',fails()[1])
print('control, N1-1/2: failures',fails(1,0)[0])
print('control, 3h(w+2)/4 in place of h(w+2): fails for some h, w:',any(2*((h+w)//2-1)+(2*h-1)*w+2*h>3*h*(w+2)/2 for h in range(3,301) for w in {2-h%2,h-2} if w>0))
raise SystemExit(0 if fails()==(0,0) and len(kinds)==28 and all(sum(kt(e,f,1))<=2 or kt(e,f,1)==(2,2) for _,e,f in kinds) else 1)
