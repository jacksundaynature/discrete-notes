# AMR-2026-209: status and reproduction

*Error-correcting locating-dominating sets in the square grid* ([paper.md](paper.md)), version 2. An AI system from Anthropic wrote the original report. Google Gemini reviewed earlier drafts ([GEM-010](../../reviews/GEM-010-gemini-review-209.md), [GEM-013](../../reviews/GEM-013-gemini-review-209.md)). [ANS-1058](../../reviews/ANS-1058-codex-review-errld-square-209.md) (OpenAI Codex) confirmed the mathematical results of the version 2 draft, independently checked the certificate and small tori, and audited Lean definitions and statements without rebuilding. OpenAI Codex contributed the hand proof in Section 3A. Google Gemini reviewed that section with its boundary estimates ([GEM-015](../../reviews/GEM-015-gemini-review-209.md)) and found it correct up to one missing reference in one case, since added. The computer-assisted second proof uses Lemma 2. Lean checks the original rectangle bound, the minimum density on rectangles, Theorem 2, Lemma 1 on locally finite simple graphs and the second construction. The hand transfers, ball argument and small-torus table are outside the formalization. See Sections 6 and 10 of the paper. No human has checked any proof, computation or citation. No peer review. Novelty is not claimed. The [journal version](https://doi.org/10.1142/S1793830925500491) has not been read and may contain a proof.

| Claim in `paper.md` | Label | Evidence |
|---|---|---|
| Lemma 1 (characterization) | proof by hand | Section 1; also stated by Jean and Seo |
| Both plane constructions | Hand proofs and periodic tests | Section 2 and `programs/check.py` |
| Hand inequality | Two polynomial transfers, twelve cases | Section 3A |
| Lemma 2 | computer-assisted: all 2^16 subsets of the window | `programs/check.py`, `data/certificate.txt` |
| Theorem 1, lower bound | Hand proof with boundary estimates, also a computer-assisted proof using Lemma 2 | Sections 3A and 4 |
| Theorem 1 as a whole, Theorem 2, Lemma 1 on locally finite graphs, second set | also checked in Lean 4 | `lean/` |
| Theorem 2 (tori) | Hand proof by periodic summation and the diagonal construction, also a proof using Lemma 2 | Sections 3A and 5 |
| Small tori, mn <= 36 | computation, complete search | `programs/torus.py`, `output/torus.txt` |

## Reproduce

The Lean build is described in [lean/README.md](lean/README.md). The Python checks:

```
bash run_checks.sh     # about two minutes, Python 3 standard library
python3 programs/find_certificate.py candidate.txt    # optional, numpy and scipy; not needed for the proof
```
