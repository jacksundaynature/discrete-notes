"""adds the counts of the logs of check_steps.py given as arguments; stops if one of them has an exception"""
import sys
from collections import Counter
C=Counter()
for f in sys.argv[1:]:
    s=open(f).read().rstrip(); assert s.endswith('exceptions:'),f
    for l in s.splitlines()[:-1]: k,n=l.rsplit(' ',1); C[k]+=int(n)
for k in sorted(C): print(k,C[k])
print('games with a predicted sum',sum(n for k,n in C.items() if k.startswith('TA')))
