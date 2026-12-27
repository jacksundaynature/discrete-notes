"""Check the paper's ten projection lists without developing any translates."""
from itertools import combinations
from pathlib import Path

blocks = Path("paper.md").read_text(encoding="utf8").split("~~~text\n")[1:]
data, certificate = [b.split("~~~")[0].strip().splitlines()[1:] for b in blocks]
names = ['R','C','B1','B2','B3']
records = [''.join(line.split()) for line in data if line.strip()]
if len(records) != 18 or len(certificate) != 10:
    raise ValueError("wrong table length")
alphabets = ["123","123","023","013","012"]
for line, (j,k) in zip(certificate, combinations(range(5),2)):
    left, right = names[j], names[k]
    pair = left + "-" + right
    L, U = alphabets[j], alphabets[k]
    required = [(a,b) for a in L for b in U if a != b]
    if j == 0 and k >= 2:
        required.remove((str(k-1),'0'))
    if j >= 2:
        required.remove((str(k-1),str(j-1)))
    special = [(r[j],r[k]) for r in records[:6]]
    ctype = j == 1
    if ctype:
        i = str(k-1)
        required = [(a,b) for a in L if a!=i for b in U if b!='0'] + [(i,'0')]*2
        L, U = L.replace(i,''), U.replace('0','')
    if sorted(special) != sorted(required):
        raise ValueError(pair + " fixed records")
    deltas, single_l, single_r, double = [], [], [], []
    for r in records[6:]:
        a,b = r[j],r[k]
        if a.isalpha() and b.isalpha():
            deltas.append(ord(b)-ord(a))
        elif a.isalpha():
            single_r.append(b)
        elif b.isalpha():
            single_l.append(a)
        else:
            double.append((a,b))
    if sorted(d%7 for d in deltas) != list(range(0 if ctype else 1,7)):
        raise ValueError(pair + " differences")
    if sorted(single_l) != sorted(L) or sorted(single_r) != sorted(U):
        raise ValueError(pair + " mixed pairs")
    if double != ([(str(k-1),'0')] if ctype else []):
        raise ValueError(pair + " double")
    if line.split() != [pair] + list(map(str,deltas)):
        raise ValueError(pair + " printed list")
    print(pair, 'fixed and mixed OK, residues', *sorted(d%7 for d in deltas))
