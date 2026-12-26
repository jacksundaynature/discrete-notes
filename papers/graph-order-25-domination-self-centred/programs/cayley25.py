# all Cayley graphs of the two groups of order 25: count diameter 2, and find those without a dominating 5-set (translation-invariant search)
def run(add,neg,name):
    full=(1<<25)-1; pairs=[]; seen=set()
    for g in range(1,25):
        if g not in seen: seen|={g,neg(g)}; pairs.append((g,neg(g)))
    d2=bad=0; mx4=0
    for M in range(1<<len(pairs)):
        S={0}
        for i,p in enumerate(pairs):
            if M>>i&1: S|=set(p)
        N=[sum(1<<add(g,s) for s in S) for g in range(25)]
        if len(S)==25 or not all(N[0]&N[g] for g in range(25)): continue
        d2+=1
        def dom(m,k):
            r=full&~m
            if not r: return True
            if not k: return False
            u=(r&-r).bit_length()-1
            return any(N[u]>>s&1 and dom(m|N[s],k-1) for s in range(25))
        if not dom(N[0],4): bad+=1
        elif not dom(N[0],3): mx4+=1
    print(name,"connection sets",1<<len(pairs),"diameter 2:",d2,"gamma>5:",bad,"gamma=5:",mx4)
run(lambda a,b:(a+b)%25,lambda a:-a%25,"C25")
run(lambda a,b:((a//5+b//5)%5)*5+(a%5+b%5)%5,lambda a:(-(a//5)%5)*5+(-(a%5))%5,"C5xC5")
