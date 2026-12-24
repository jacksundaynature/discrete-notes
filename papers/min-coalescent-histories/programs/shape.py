"""Section 6 of the paper. Sizes are numbers of INTERNAL vertices. usage: python3 shape.py ../data/g_values.txt"""
import sys
sys.setrecursionlimit(10000)
G={0:1};T={0:""}
for l in open(sys.argv[1]):
    w=l.split()
    if w and w[0].isdigit():
        n=int(w[0]);G[n]=int(w[1]);T[n]=l[l.index(w[1],len(w[0]))+len(w[1]):l.index(' front')].strip()
K=max(G)
def parse(s):                             # "[P Q]" or the length of a chain
    s=s.strip()
    if not s: return None
    if s[0]!='[':
        t=(None,None)
        for _ in range(int(s)-1): t=(None,t)
        return t
    d=0
    for i,c in enumerate(s):
        d+=(c=='[')-(c==']')
        if c==' ' and d==1: return (parse(s[1:i]),parse(s[i+1:-1]))
def size(t): return 0 if t is None else 1+size(t[0])+size(t[1])
def B(t,a):
    c={}
    def f(t,a):
        if t is None: return 1
        k=(id(t),a)
        if k not in c: c[k]=sum(f(t[0],j+1)*f(t[1],j+1) for j in range(1,a+1))
        return c[k]
    return f(t,a)
def gap(t): return 0 if t is None else max(abs(size(t[0])-size(t[1])) if t[0] and t[1] else 0,gap(t[0]),gap(t[1]))
trees={n:parse(T[n]) for n in range(1,K+1)}
print("every recorded tree has the stated size and value, n<=%d:"%K,all(size(t)==n and B(t,2)==G[n] for n,t in trees.items()))
from minima import exhaustive
print("h^- from (13) agrees with the complete enumeration, 3<=leaves<=16:",all(min(G[p]*G[m-2-p] for p in range((m-2)//2+1))==v for m,s,v,k in exhaustive(15) if m>=3))
def branched(t): return t is not None and ((t[0] is not None and t[1] is not None) or branched(t[0]) or branched(t[1]))
def hidden(t): return t is not None and (((t[0] is None)!=(t[1] is None) and branched(t)) or hidden(t[0]) or hidden(t[1]))
print("no recorded tree has a branching below a one-child vertex, n<=%d:"%K,not any(hidden(t) for t in trees.values())," control:",hidden(parse("[ [1 1]]")))
unb=[];pat=[]
for m in range(4,K+3):
    c=[(G[p]*G[m-2-p],p) for p in range((m-2)//2+1)];v=min(c)[0];ps=[p for x,p in c if x==v]
    if all(m-2-2*p>=2 for p in ps): unb.append(m)
    elif any(m-2-2*p<=1 and gap(trees[p])<=1 and gap(trees[m-2-p])<=1 for p in ps if p): pat.append(m)
print("leaves m<=%d for which every minimiser has an unbalanced root split:"%(K+2),unb)
print("a minimiser with a root split and only balanced splits was found for all 4<=m<=105:",all(m in pat for m in range(4,106)))
print("strict log-convexity of G fails at n =",[n for n in range(1,K) if G[n-1]*G[n+1]<=G[n]**2],"(range 1..%d)"%(K-1))
s={49:"[[11 12] [11 12]]",55:"[[11 11] [11 [9 9]]]",52:"[[12 12] [12 13]]",54:"[[11 11] [11 [8 9]]]",53:"[[12 13] [12 13]]"}
b={n:B(parse(x),2) for n,x in s.items()};assert all(size(parse(x))==n for n,x in s.items())
for n in sorted(b): print("internal vertices",n,"leaves",n+1,s[n],"B(2) =",b[n])
print("106 leaves: B49*B55/G52^2 = %.9f"%(b[49]*b[55]/G[52]**2)," 108 leaves: B52*B54/G53^2 = %.9f"%(b[52]*b[54]/G[53]**2))
c=lambda x:[B(parse(x),a) for a in range(1,5)]
print("[1 3]:",c("[1 3]"),"[2 2]:",c("[2 2]"))
# Lemma 9 on all quadruples from the empty tree and all shapes with <=4 internal vertices (ratios tested for 2<=i<=9)
S={0:[None]}
for n in range(1,5): S[n]=[(x,y) for a in range((n-1)//2+1) for i,x in enumerate(S[a]) for j,y in enumerate(S[n-1-a]) if not(2*a==n-1 and j<i)]
pool=[t for n in S for t in S[n]];V=[[B(t,i) for i in range(1,11)] for t in pool];R=range(len(pool))
le=lambda x,y: all(x[i+1]*y[i]>=x[i]*y[i+1] for i in range(1,9))
def node(x,y,a): return sum(x[j]*y[j] for j in range(1,a+1))
good=bad=ctl=0
for p in R:
    for q in R:
        for r in R:
            for t in R:
                if not le(V[p],V[t]): continue
                ok=all(node(V[p],V[q],a)*node(V[r],V[t],a)>=node(V[p],V[r],a)*node(V[q],V[t],a) for a in range(1,9))
                if le(V[q],V[r]): good+=ok;bad+=not ok
                else: ctl+=not ok
print("Lemma 9: cases",good+bad,"violations",bad,"; control with the second hypothesis dropped, violations",ctl)
