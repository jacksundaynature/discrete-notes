"""Certificate for k = 15 (Section 5 of paper.md; written by Codex): degrees >= 3, lines with one or two ones removed by expansion."""
from fractions import Fraction as F
import json
from intervals import check

tau={str(r):str(F(225,r)) for r in range(3,69)}
exceptions={3:'61.6412',4:'53.1732',6:'37.5002',7:'33.9019',
            8:'28.1265',9:'25.0063',10:'26.5013'}
for r,t in exceptions.items():tau[str(r)]=str(F(t))
data={'k':15,'s':'69941/2000000','tau':tau}
assert data==json.load(open('certificate15.json'))
print(json.dumps(check(data,minimum=3),sort_keys=True))
for name,kwargs in [('C_minus_1_over_1000',{'c_shift':F(-1,1000)}),
                    ('s_plus_1_over_20',{'s_shift':F(1,20)})]:
    try:check(data,minimum=3,**kwargs)
    except AssertionError as e:print('BROKEN CONTROL REJECTED',name,str(e))
    else:raise AssertionError(('broken control accepted',name))
print('PASS: k=15, all integer degrees >=3; degree-1 and degree-2 peeling strict')
