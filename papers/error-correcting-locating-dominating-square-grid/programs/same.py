"""The values printed in Section 7 of paper.md equal data/certificate.txt."""
import re
import sys

cert = {(a[0], " ".join(a[2:]).replace("-", ""), int(a[1]))
        for a in (l.split() for l in open(sys.argv[1]) if not l.startswith("#"))}
printed = set()
for t, val, block in re.findall(r"\*\*([fg]) = (-?1)\*\* on these \d+ sets:\n\n```\n(.*?)```", open(sys.argv[2]).read(), re.S):
    printed |= {(t, s, int(val)) for s in re.findall(r"\{([^}]*)\}", block)}
print("ok   paper.md prints data/certificate.txt" if printed == cert and len(cert) == 62 else "FAIL paper.md differs")
sys.exit(0 if printed == cert and len(cert) == 62 else 1)
