# direct test of sigma(w)x and sigma(w)x0 for one word w per certificate; controls: w = 000000, which is not good.
# usage: python3 e2e.py CYC_BINARY BASE_FILE CERTIFICATES_FILE
import sys, random, subprocess
from collections import Counter
cyc, basefile, certfile = sys.argv[1:4]
random.seed(5)
certs = [l.split() for l in open(certfile)]
base = {int(l.split()[0]): l.split()[1] for l in open(basefile)}
words, kind = [], []
for r, s0, s1, x in certs:
    w = base[random.choice([4, 5, 6, 7, 8, 9, 12])]
    words.append(''.join(s0 if a == '0' else s1 for a in w) + x)
    kind.append('w good')
for _ in range(6):
    r, s0, s1, x = random.choice(certs)
    words.append(s0 * 6 + x)
    kind.append('w=000000')
out = subprocess.run([cyc], input='\n'.join(words) + '\n', capture_output=True, text=True, check=True).stdout.split('\n')[:len(words)]
assert len(out) == len(words)
for (k, o), c in sorted(Counter(zip(kind, out)).items()):
    print(k, '->', o, ':', c)
