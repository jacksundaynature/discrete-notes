import re
from fractions import Fraction as Fr
def parse_region(s):
    m=re.match(r"a∈\[(\d+),(∞|\d+)\], (\S+)a\+(\S+) ≤ s ≤ (\S+)a\+(\S+)",s)
    a0=int(m.group(1)); ah=None if m.group(2)=='∞' else int(m.group(2))
    return a0,ah,Fr(m.group(3)),Fr(m.group(4)),Fr(m.group(5)),Fr(m.group(6))
