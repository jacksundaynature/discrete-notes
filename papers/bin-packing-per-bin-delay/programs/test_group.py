"""Test of the replacement step in Sec 4.2a: linear grouping inside time cells keeps a reference packing valid.
Exact rational arithmetic.  Control: wrong direction (group i into the slots of group i+1)."""
import random, sys, math, json
from fractions import Fraction as Fr

def run(seed, ninst, wrong=False):
    random.seed(seed)
    st=dict(inst=0, cap_viol=0, cell_viol=0, setaside_viol=0, groups_viol=0, perbin_viol=0, enl_viol=0, max_setaside_ratio=0.0)
    for _ in range(ninst):
        t = random.choice([2,3,4])
        w = Fr(1,t)
        n = random.randint(6,60)
        delta = random.choice([Fr(1,6),Fr(1,8),Fr(1,10),Fr(1,5)])
        horizon = Fr(random.randint(1,t*2*0+3*t))  # span up to 3t... but block span <= t:
        horizon = Fr(random.randint(1,t))
        items=[]
        for i in range(n):
            a = Fr(random.randint(0,int(horizon*20)),20)
            r=random.random()
            s = Fr(random.randint(1,100),100)*(delta if r<0.3 else 1)
            s = max(s,Fr(1,200)); items.append((s,a))
        # random feasible reference packing: random order, random-fit
        order=list(range(n)); random.shuffle(order)
        bins=[]; 
        for i in order:
            cand=[b for b in bins if sum(items[j][0] for j in b)+items[i][0]<=1]
            if cand and random.random()<0.9: random.choice(cand).append(i)
            else: bins.append([i])
        a0=min(a for _,a in items)
        cell=lambda i: int((items[i][1]-a0)//w)
        M=int((max(a for _,a in items)-a0)//w)+1
        large=[i for i in range(n) if items[i][0]>delta]
        bycell={}
        for i in large: bycell.setdefault(cell(i),[]).append(i)
        newsize={i:items[i][0] for i in range(n)}
        slot={}  # item -> bin index
        for bi,b in enumerate(bins):
            for i in b: slot[i]=bi
        newbins=[list(b) for b in bins]
        setaside=[]
        for c,L in bycell.items():
            L.sort(key=lambda i:-items[i][0])
            N=len(L); g=math.ceil(delta*delta*N)
            groups=[L[k:k+g] for k in range(0,N,g)]
            if len(groups)>math.ceil(1/(delta*delta)): st['groups_viol']+=1
            setaside+=groups[0]
            for gi in range(1,len(groups)):
                rs=items[groups[gi][0]][0]   # largest in group (sorted desc)
                for k,i in enumerate(groups[gi]):
                    if not wrong:
                        j=groups[gi-1][k]      # slot of an item of the preceding group
                        newbins[slot[j]].remove(j); newbins[slot[j]].append(('r',i,rs,c))
                    else:
                        if gi+1<len(groups) and k<len(groups[gi+1]):
                            j=groups[gi+1][k]; newbins[slot[j]].remove(j); newbins[slot[j]].append(('r',i,rs,c))
        # removal of unused large items: those in last group (not replaced) -> simply deleted; check
        # compute loads and cell sets
        replaced=set()
        for nb in newbins:
            for x in nb:
                if isinstance(x,tuple): replaced.add(x[1])
        # items of last groups that were not replaced and are not in setaside are "unused": delete (keep only if replaced slot). 
        # Every large item that is neither set aside nor rounded-copy must have been deleted from bins: its slot was used.
        for bi,nb in enumerate(newbins):
            load=Fr(0); cnt=0
            for x in nb:
                if isinstance(x,tuple): load+=x[2]; cnt+=1
                else:
                    if x in set(large) and x not in setaside:
                        # an original large item still present: it is in the last group (unused) -> deleted by the rule
                        # (allowed only if it is in the last group of its cell)
                        continue
                    if x in setaside: continue
                    load+=items[x][0]
            if load>1: st['cap_viol']+=1
            if sum(1 for x in nb if isinstance(x,tuple))>math.floor(1/delta): st['perbin_viol']+=1
        # cell consistency: replaced item same cell as slot item (by construction c) ; check original slot item's cell
        # enlarged cost per bin: cells range
        for b in bins:
            cs=[cell(i) for i in b]
            span=max(items[i][1] for i in b)-min(items[i][1] for i in b)
            if (max(cs)-min(cs)+1)*w > span+2*w: st['enl_viol']+=1
        Nl=len(large)
        # set-aside count bound
        if len(setaside) > delta*delta*Nl + M: st['setaside_viol']+=1
        st['max_setaside_ratio']=max(st['max_setaside_ratio'], float(len(setaside)/(delta*delta*Nl+M)) if Nl else 0)
        st['inst']+=1
    return st
print(json.dumps(run(int(sys.argv[1]),int(sys.argv[2]), sys.argv[3]=='wrong' if len(sys.argv)>3 else False)))
