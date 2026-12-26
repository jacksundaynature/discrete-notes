# AMR-2026-118: status and reproduction

*Fair Shares and Varied Pairs is simple for every number of almonds* ([paper.md](paper.md)). Produced and reviewed by AI systems only. The proof is due to OpenAI Codex, was checked by Anthropic Claude and reviewed by another run of Codex. Version 2 adds a Lean 4 proof of Theorem 1 and of both corollaries, written by Claude; its faithfulness was reviewed by Codex (ANS-955): it found the definitions and the three theorems adequate, with harmless differences only. Not peer reviewed. No human has checked any proof, computation or citation. Novelty is not claimed.

It proves the example conjectured in Question 8.9 (arXiv version 2; Question 8.2 in the journal) of Baltushkin, Ernst and Sieben, *Isomorphism theorems for impartial combinatorial games* (arXiv:2505.04919).

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 | proof; also in Lean | Section 2; `lean/FairShares.lean`, `simple` | Claude, line by line (two separate agents); ANS-872, line by line: correct; Lean compiled by two instances of Claude; statements: ANS-955 |
| Corollary 1 | from Theorem 1 and a statement of the source; also in Lean | Section 3; `optionPreserving_injective` | ANS-872: correct; ANS-955 |
| Corollary 2 | proof; also in Lean | Section 3, added by Claude; `simple_restrict` | ANS-872: correct; ANS-955 |
| largest congruence relation trivial and Steps 1 to 3 for n <= 48 | computation; not used in the proof | `programs/fsvp.py`, `output/check.txt` | n <= 30: a program by Codex (ANS-782); n <= 24: another program by Claude |
| numbers of positions and moves for n <= 48; distinct option sets for n <= 84 (a necessary condition only) | computation by the reviewer; not used in the proof | ANS-872, Section 3; programs not included | |
| controls | computation | `output/control.txt` | ANS-872 reproduced the reconstruction control |

The changes made after ANS-872 (listed in the status line of the paper) and the other changes of version 2 were not reviewed.

## Reproduce

Python 3.9 or later, standard library only. Run from this folder.

```
python3 programs/fsvp.py check 48 | cmp - output/check.txt
python3 programs/fsvp.py control 15 | cmp - output/control.txt
```

The first command took 80 seconds and about 360 MB of memory on the machine used; the second a few seconds.

To check the Lean file, see [lean/README.md](lean/README.md).

## Files

- `programs/fsvp.py`: the checks and controls of Section 4 of the paper.
- `output/`: their saved outputs.
- `lean/`: the Lean proof, its README and checksums.
- [ANS-955](../../reviews/ANS-955-codex-lean-fidelity-118.md): the review of the Lean statements.
- [ANS-782](../../reviews/ANS-782-codex-fair-shares-extract.md): the part of the answer of Codex that contains the proof.
- [ANS-872](../../reviews/ANS-872-codex-review-fair-shares-118.md): the review.
