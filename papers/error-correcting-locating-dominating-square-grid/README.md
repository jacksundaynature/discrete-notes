# AMR-2026-209: status and reproduction

*Error-correcting locating-dominating sets in the square grid: the minimum density is 2/3* ([paper.md](paper.md)). Written by an AI system (Anthropic Claude). Reviewed by a second AI system, Google Gemini: [GEM-010](../../reviews/GEM-010-gemini-review-209.md) (an earlier draft) and [GEM-013](../../reviews/GEM-013-gemini-review-209.md) (the parts added afterwards), both found correct; the Lean files and the last changes of the text were not reviewed (Section 10 of the paper). Not peer reviewed. Theorem 1 is checked in Lean 4 (`lean/`); Theorem 2 and the computations on tori are not. Novelty is not claimed. The journal version of the source of the conjecture was not read.

| Claim in `paper.md` | Label | Evidence |
|---|---|---|
| Lemma 1 (characterization) | proof by hand | Section 1; also stated by Jean and Seo |
| Upper bound (plane) | proof by hand, also tested by `check.py` | Section 2 |
| Lemma 2 | computer-assisted: all 2^16 subsets of the window | `programs/check.py`, `data/certificate.txt` |
| Theorem 1, lower bound | proof from Lemma 2 by summing over a rectangle | Section 4 |
| Theorem 1 as a whole | also checked in Lean 4 | `lean/` |
| Theorem 2 (tori) | proof from Lemma 2; upper bound by hand, tested | Section 5 |
| Small tori, mn <= 36 | computation, complete search | `programs/torus.py`, `output/torus.txt` |

## Reproduce

The Lean build is described in [lean/README.md](lean/README.md). The Python checks:

```
bash run_checks.sh     # about two minutes, Python 3 standard library
python3 programs/find_certificate.py /tmp/certificate.txt    # optional, numpy and scipy; not needed for the proof
```
