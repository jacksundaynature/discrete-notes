# AMR-2026-047: status and reproduction

*Universal tanglegrams need more than n^2.08 edges* ([paper.md](paper.md)). Let q(n) be the least size of a tanglegram that contains every tanglegram of size n. The known lower bound, by counting, has the order n². The note shows that q(n) ≥ c·n^2.084 for some c > 0 and all n ≥ 1. The upper bound is not improved. Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemma 3 (reduction to one tree) | proof | Section 2, by hand | ANS-559 |
| Theorem 1, Proposition 4, Lemma 5 | proof | Sections 3 to 5, by hand | ANS-563 |
| Corollary 2 | Theorem 1 and a finite computation in integers | `gamma_exact.py`: the sum is larger than 2.001357, and must be larger than 2; `gamma.py` gives the same value in decimal arithmetic | the value of the sum: ANS-563, with a separate exact program; `gamma_exact.py` itself is **not reviewed** |
| q(3) = 4 | proof | Section 6 | the proof is from ANS-559 |
| q(4) ≥ 8 | computation | `small.py` only | **not repeated** |
| Section 6, largest γ for r ≤ 120 | computation | `gamma.py` | **not repeated** |

Reports, by OpenAI Codex: [ANS-559](../../reviews/ANS-559-codex-tanglegram.md) is about a first draft with a different proof and a much smaller exponent; only Lemma 3 and q(3) = 4 are taken from what it checked. [ANS-563](../../reviews/ANS-563-codex-tanglegram3.md) is about the present proof and Corollary 2 and found both correct. The reviewer could not run our programs.

## Reproduce

Run from this folder. Python 3, standard library only, one thread.

```
python3 programs/gamma_exact.py    # must agree with data/gamma_exact.txt; includes a control
python3 programs/gamma.py          # must agree with data/gamma.txt; includes a control
python3 programs/check_moment.py   # must agree with data/check_moment.txt; includes a control
python3 programs/small.py 7        # must agree with data/small.txt
```

Only `gamma_exact.py` is used in a proof. In the first comment of `check_moment.py` a section number was corrected after the first publication (5 in place of 4); the code was not changed. The SHA-256 values of all files are in `SHA256SUMS`.
