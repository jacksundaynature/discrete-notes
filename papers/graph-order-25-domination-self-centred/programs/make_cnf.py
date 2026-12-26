# CNF: "graph A has a dominating set with at most 5 vertices" (variables 1..25: vertex chosen; the rest: sequential counter)
import re,sys,os
src=open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'verify.py')).read()
orb=re.search(r'"A": "([^"]+)"',src).group(1).split()
n=25;k=int(sys.argv[2]) if len(sys.argv)>2 else 5; A=[{v} for v in range(n)]
for w in orb:
    i,j,s=map(int,w.split(','))
    for x in range(5): a,b=5*i+x,5*j+(x+s)%5; A[a].add(b); A[b].add(a)
cl=[[u+1 for u in sorted(A[v])] for v in range(n)]
S=lambda i,j:n+(i-1)*k+j   # among the first i vertices at least j are chosen
for i in range(1,n+1):
    for j in range(1,k+1):
        if j==1: cl.append([-i,S(i,1)])
        elif i>1: cl.append([-i,-S(i-1,j-1),S(i,j)])
        if i>1: cl.append([-S(i-1,j),S(i,j)])
    if i>1: cl.append([-i,-S(i-1,k)])
with open(sys.argv[1],'w') as o:
    o.write("p cnf %d %d\n"%(n+n*k,len(cl))); o.writelines(" ".join(map(str,c))+" 0\n" for c in cl)
