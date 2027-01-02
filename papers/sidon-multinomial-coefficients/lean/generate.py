"""Extract W from the paper and emit kernel-checkable certificates."""
from pathlib import Path
from math import prod, factorial
from itertools import combinations_with_replacement
import re


def partitions(n, cap):
    if n == 0:
        yield []
    for x in range(1, min(n, cap) + 1):
        for rest in partitions(n - x, x):
            yield [x] + rest


def pack(xs, width):
    assert all(0 <= x < 2**width for x in xs)
    return hex(sum(x << (width*i) for i, x in enumerate(xs)))


def tree(xs, lo=0):
    if len(xs) == 1:
        return pack(xs[0], 16)
    m = len(xs)//2
    return f"(if r < {128*(lo+m)} then\n{tree(xs[:m],lo)} else\n{tree(xs[m:],lo+m)})"


paper = Path('../paper.md').read_text()
out = ['module', 'public import Mathlib.Data.Nat.Factorial.Basic', '@[expose] public section', '', 'namespace AMR425']
for n, size in [(17, 96), (18, 119)]:
    parts = {factorial(n)//prod(map(factorial,p)): p for p in partitions(n,n)}
    bits = ''.join(re.findall('^W (.*)$', paper.split(f'### Order {n}')[1].split('##')[0], re.M)).replace(' ', '')
    assert len(bits) == len(parts)
    v = [x for x,b in zip(sorted(parts),bits) if b == '1']
    assert len(v) == size
    pairs = sorted(combinations_with_replacement(range(size),2), key=lambda p:v[p[0]]+v[p[1]])
    codes = [128*j+i for i,j in pairs]
    chunks = [codes[i:i+128] for i in range(0,len(codes),128)]
    out += [f"""
def values{n} (i : ℕ) : ℕ :=
  ({pack(v,64)} >>> (i*64)) % 18446744073709551616

def parts{n} (i : ℕ) : List ℕ :=
  ([{', '.join(str(parts[x]) for x in v)}] : List (List ℕ))[i]?.getD []

def codes{n} (r : ℕ) : ℕ :=
  ({tree(chunks)} >>> (16*(r%128))) % 65536"""]
out.append('\nend AMR425')
Path('Data425.lean').write_text('\n'.join(out)+'\n')
