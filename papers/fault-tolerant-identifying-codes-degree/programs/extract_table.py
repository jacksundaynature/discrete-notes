"""usage: extract_table.py FILE.lean   : reads the adjacency table of the graph with 50 vertices from trureturing's Lean file (see README.md) and writes data/graph50_trureturing.json"""
import json,re,sys
t=open(sys.argv[1],encoding='utf8').read();b=t[t.index('private def neighbors'):t.index('private theorem neighbor_symmetry')]
A={int(k):sorted(map(int,v.split(','))) for k,v in re.findall(r'\| (\d+) => \{([^}]*)\}',b)}
A[49]=sorted(map(int,re.search(r'\| _ => \{([^}]*)\}',b)[1].split(',')))
assert sorted(A)==list(range(50)) and all(len(A[v])==3 and all(v in A[w] for w in A[v]) for v in A)
json.dump(A,open('data/graph50_trureturing.json','w'));print('50 vertices, cubic, symmetric: written')
