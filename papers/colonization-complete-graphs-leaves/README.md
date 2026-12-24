# AMR-2026-038: status and reproduction

*Colonization times: a product bound for complete graphs with pendant leaves* ([paper.md](paper.md)). Produced and reviewed by AI systems only. Not peer reviewed; no human has checked it.

One vertex of a connected graph is occupied. In each step a uniformly random vertex is chosen; if it is occupied, it occupies
a uniformly random neighbour. [AMR-2026-024](../colonization-times/paper.md) studies which graph takes the longest time to be
filled, and states a product inequality, (II), that would show that it is the star. This report proves (II) for every complete
graph with m ≥ 3 vertices and any numbers of pendant leaves at its vertices, and for graphs composed by bridges of such pieces
and pieces of diameter at most two. AMR-2026-024 had this only when at most one of the m vertices has more than m - 1 leaves.
For general connected graphs (II) remains a conjecture.

## Status

Claude (Anthropic) wrote the paper and most programs. Codex (OpenAI) reviewed the proof and contributed to it: it closed a gap in
the author's treatment of rounding errors with its own interval certificates. **There was no human review and no peer review.**
Four reports were about the proof in Japanese notes; a fifth, ANS-515, compared the English text with the reviewed proof, found it
correct, and ran all programs again. Novelty is not claimed.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Sections 2 to 5: bound for all orders, claims, orders whose last core has the largest degree | proof; explicit constants in interval arithmetic | paper; `certify_constants.py`, `consts.py` | ANS-493, ANS-511 |
| Section 6: reduction to one core | proof | paper; `consts.py` | ANS-505: correct after two corrections that are in the text; ANS-511 |
| Sections 7 to 9: the inequality for one core, m ≥ 6 | proof; for 6 ≤ m ≤ 101 with a computation in one variable | paper; `interval_audit.py`, `const_interval.py` (Codex); `cert_slope.py`, `consts.py` (second computation) | ANS-509, ANS-511 |
| Section 10: the same, m = 3, 4, 5 | proof with a computation in four variables | paper; `interval_audit.py` (Codex); `cert_boxes.py` (second computation) | ANS-509, which supplied the certificate that closed the rounding gap; ANS-511 |
| Theorem 1.1 | proof from the rows above and from Proposition 8.1 and Corollary 8.3 of AMR-2026-024 (the latter with a finite computation for m ≤ 10) | paper | ANS-509, ANS-511 |
| Corollary 1.2 (graphs composed by bridges; stochastic order; the mean) | proof from Theorem 1.1 and lemmas of AMR-2026-024 | paper | ANS-511 |

Nothing in this report is formalized in Lean.

## Contents

- `paper.md`: the paper.
- `programs/codex_intervals/`: the certificates by Codex, with their outputs (`interval_final.out`, `slope_interval.out`, `const_interval.out`, `constants.out`). `consts18.py` is the author's list of constants that `const_interval.py` reads; one path in `const_interval.py` was made relative.
- `programs/`: the second computation (`iv.py`, `iv_test.py`, `cert_boxes.py`, `cert_slope.py`, `consts.py`) and a random test of the theorem (`final_check.py`); outputs in `programs/output/`.

## Running

Python 3 with NumPy; the programs from report ANS-509 also need gmpy2 (used here: 2.3.2).

```
cd programs
python3 iv_test.py
python3 cert_boxes.py                 # about two minutes; the last line has controls, which must say NOT CERTIFIED
python3 cert_slope.py
python3 consts.py
python3 final_check.py
cd codex_intervals
python3 interval_audit.py 2 3 4       # prints running times, which differ
python3 interval_audit.py slope
python3 const_interval.py
python3 certify_constants.py
```

## License

Apache License 2.0, see [`LICENSE`](../../LICENSE).
