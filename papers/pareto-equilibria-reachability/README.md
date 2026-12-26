# AMR-2026-160: status and reproduction

*Pareto-optimal Nash equilibria in reachability games: the decision problem is Σ₂ᵖ-complete* ([paper.md](paper.md)). Produced by AI systems only. Version 1, 2026-12-26. Not peer reviewed. No human has checked any proof, computation or citation.

Bhaduri (arXiv:2505.07501v4, Section 3.1) asks whether deciding the existence of a Pareto optimal pure Nash equilibrium in concurrent reachability games is P^NP-hard. There the payoff is compared with all plays of the game, from any starting state; the report treats this convention and the one that compares only with plays from the given state. The report shows that it is Σ₂ᵖ-complete, already for simple turn-based games, and that the same holds for the version with costs; this fills the gap "NP-h/Σᴾ₂" in Table 1 of the arXiv version arXiv:1907.05481v1 for Nash equilibria (the journal version of that paper could not be read). It also gives a small game on which the upper-bound procedure printed in arXiv:2505.07501v4 answers wrongly.

Novelty is not claimed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1, membership | proof, using a citation | Section 3; NP bound of Bouyer et al. as stated in arXiv:2505.07501v4 | ANS-995 (Codex) |
| Theorem 1, hardness | proof | Section 4; tested by `check.py` | ANS-995 (Codex, which also first gave the reduction, in ANS-930) |
| Theorem 3, hardness for costs | proof | Section 5; tested by `check.py` | ANS-995 (Codex) |
| Theorem 3, membership | citation | arXiv:1907.05481v1: Theorem 5 and Proposition 6 for costs, Theorem 12 and Proposition 10 for gains | source statements: ANS-995; proofs: nobody |
| Proposition 4 | proof | Section 6; tested by `check.py` | ANS-995 (Codex) |

[ANS-995](../../reviews/ANS-995-codex-review-podp-160.md), by OpenAI Codex, reviewed a first draft. The corrections made after it were not reviewed again; they are listed in Section 11 of the paper. [ANS-930](../../reviews/ANS-930-excerpt.md) (excerpt), also by Codex, first gave the reduction and the upper bound. It is not a review of this report. The complete answer also treats other questions and is not included.

## Reproduce

Run from this folder.

```
bash run_checks.sh
```

It ends with `ALL CHECKS PASSED` and exit status 0 only if every check prints the expected line. It takes about half a minute and needs only the standard library of Python 3. It writes only to a temporary folder.

## Files

- `programs/check.py`: all checks of Section 7.
- `output/run_checks.out`: the output of `run_checks.sh` on 2026-12-26.
