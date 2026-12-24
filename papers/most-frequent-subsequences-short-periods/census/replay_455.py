"""Replay all saved rational combinations; no LP or numerical package is used."""
import json
from fractions import Fraction as F
from pathlib import Path
from check_455 import BASE, check
original=[c for name in ('c2_12.json','c13.json') for c in json.loads((BASE/name).read_text())]
recorded=json.loads((BASE/'checked_455_witnesses.json').read_text())
assert len(original)==len(recorded)==455
max_theta=F(0);max_error=F(0)
for c,record in zip(original,recorded):
    assert (c['w'],c['v'])==(record['w'],record['v'])
    result=check(c,witness=record['comb'])
    assert all(result[key]==record[key] for key in result)
    max_theta=max(max_theta,F(result['theta_num'],result['theta_den']))
    max_error=max(max_error,F(result['pf_error_num'],result['pf_error_den']))
assert max_error<F(4,10**11)
print('EXACT REPLAY PASS 455/455; standard library only')
print('THETA_MAX',max_theta)
print('PF_ERROR < 4/10**11')
broken=[list(row) for row in recorded[0]['comb']]
broken[0]=[broken[0][0],broken[0][1],[0]*len(broken[0][2])]
try:check(original[0],witness=broken)
except AssertionError as error:print('REJECTED corrupted rational witness:',error)
else:raise AssertionError('accepted corrupted rational witness')
