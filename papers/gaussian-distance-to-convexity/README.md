# Gaussian distance to convexity and the negative part of the Hessian

AMR-2026-126. Written by AI systems; not peer reviewed; no human has checked it; no novelty claimed. Version 1.

Question 5 of arXiv:2511.11498, read with the L2 distance defined there and the L1 average of the negative part of the
Hessian, has a negative answer already in dimension one (counterexample due to OpenAI Codex, checked by Anthropic Claude).
Which convention the authors of the question intended is unclear.
With matching norms, or with the squared distance, the inequality holds in dimension one (by Claude; a draft was reviewed by Codex).

- `paper.md` — the report
- `programs/verify.py` — numerical checks (`python3 programs/verify.py`; needs mpmath)
- `output/verify.txt` — its output
- [ANS-779](../../reviews/ANS-779-codex-gaussian-convexity-excerpt.md) — the original proof of the counterexample
- [ANS-892](../../reviews/ANS-892-codex-review-gaussian-convexity.md) — review of a draft by a separate Codex session
