# Independent check for Leng-Roy Conjecture 1 (arXiv:2508.14194v1). Standard library only.
def run(agents, rooms, init, likes, val, rep):
    h=lambda x,y:int(frozenset((x,y)) in likes)
    def u(a,x,v): 
        r=next(i for i,t in enumerate(a) if x in t); y=next(z for z in a[r] if z!=x); return h(x,y)+int(rooms[r] in v[x])
    def swaps(a):
        out=[]
        for i,x in enumerate(agents):
            for y in agents[i+1:]:
                if any(x in t and y in t for t in a): continue
                b=tuple(frozenset(y if z==x else x if z==y else z for z in t) for t in a)
                if u(b,x,rep)>u(a,x,rep) and u(b,y,rep)>u(a,y,rep): out.append((x+y,b))
        return out
    a=tuple(map(frozenset,init)); path=[]
    for _ in range(50):
        s=swaps(a); path.append(("|".join("".join(sorted(t)) for t in a),[m for m,_ in s],[u(a,x,rep) for x in agents]))
        if not s: return path, {x:u(a,x,val) for x in agents}
        assert len(s)>=1
        if len(s)>1: return path, None
        a=s[0][1]
    raise RuntimeError("no termination")
likes={frozenset(p) for p in ("ac","af","bd","cd","ef")}
val={"a":{2},"b":{3},"c":set(),"d":{3},"e":{1,2,3},"f":{1}}
lie=dict(val); lie["e"]={1,2}
for name,extra in (("six agents",()),("padded to eight",("g","h")),("padded to ten",("g","h","i","j"))):
    agents=list("abcdef")+list(extra); rooms=list(range(1,4+len(extra)//2)); init=["ab","cd","ef"]+["".join(extra[i:i+2]) for i in range(0,len(extra),2)]
    v={x:val.get(x,set()) for x in agents}; l={x:lie.get(x,set()) for x in agents}
    for lab,rep in (("truth",v),("e lies",l)):
        path,fin=run(agents,rooms,init,likes,v,rep)
        print(name,lab,"; ".join(f"{a} u={u} moves={m}" for a,m,u in path), "true utility of e:",fin and fin["e"])
# control: keep e's room-3 value for the last part
agents=list("abcdef"); a=("af","cd","be")
path,_=run(agents,[1,2,3],a,likes,val,val); print("control truthful from af|cd|be:",path[0][1],"(expected no move)")
