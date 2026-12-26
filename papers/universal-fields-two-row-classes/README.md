# AMR-2026-107: Universal external fields for multispin systems and the classes of rows of the interaction matrix

Liu, Mani and Pernice (arXiv:2411.06541v2) ask if Weitz's reduction to trees has a substitute for spin systems with three or more spins, with random universal external fields and a potential (Question 1), or with an inequality for a distance (Question 2). This report shows for a positive interaction matrix and $`d\ge2`$ neighbours: if the rows of the matrix belong to at most two classes up to scalar factors, fixed universal fields exist; otherwise there are no random ones, neither for Question 1 with a strictly monotone potential nor for Question 2 with a continuous distance that separates points. The Potts model with $`q\ge3`$ colours is in the second case, for every $`\beta\gt0`$ except $`\beta=1`$, and proper colourings ($`\beta=0`$) are treated separately. Read literally, Question 2 has the answer yes, for a trivial reason (the zero pseudometric), and the discrete metric also works; the negative answer is for distances that can be used for contraction on trees.

The text is [paper.md](paper.md).

## Review status

Written by AI systems (Claude; one lemma and one example by Codex, ANS-807). Codex reviewed the text before the last corrections (ANS-837, not blind): both theorems and all proofs correct; repairs asked for in one remark and in the description of the sources. They were made afterwards and not reviewed again. Nothing is checked in Lean. Not peer reviewed. No human has checked it. Novelty is not claimed.

## Evidence for each claim

| Claim | Evidence |
|---|---|
| Theorem 1, two classes: fixed fields exist | proof in the paper (Weitz's telescoping); reviewed by an AI (ANS-837); identity in `check.py` |
| Theorem 1, three classes: no fields | proof in the paper; reviewed by an AI (ANS-837); the linear equations in random cases in `check.py` |
| Theorem 2, proper colourings | proof in the paper; reviewed by an AI (ANS-837) |
| Proposition 3, discrete metric | proof in the paper, from ANS-807; reviewed in ANS-837 |
| Literature | limited search, see Section 7 |

## Reproduction

Python 3 with sympy and numpy, about one minute, one process:

```sh
python3 programs/check.py > out.txt
diff out.txt data/logs/check.txt
```

## Files

- `programs/check.py`: the checks of Section 8
- `data/logs/check.txt`: its output
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
