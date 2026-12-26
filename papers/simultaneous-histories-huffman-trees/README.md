# Huffman-shaped trees maximize the number of tie-permitting labeled histories for every number of events

AMR-2026-115. Version 1.

Among all rooted trees with n leaves in which every internal vertex has exactly r children, the Huffman tree for equal weights has the largest number of tie-permitting labeled histories with exactly z events, for every z. This is Conjecture 20(ii) of Dickey and Rosenberg (arXiv:2602.07426), and for r = 2 Conjecture 14(ii) of arXiv:2511.16799. The Huffman tree is the only maximizer unless z has its smallest possible value; for that value all maximizers are determined.

The text is [paper.md](paper.md).

## Review status

Written by an AI system, Claude. Drafts were reviewed by Codex: [ANS-847](../../reviews/ANS-847-codex-review-huffman-histories.md) (Theorem 1), [ANS-848](../../reviews/ANS-848-codex-confirm-huffman-v2-sec3.md) (Section 3) and [ANS-874](../../reviews/ANS-874-codex-review-huffman-uniqueness.md) (Section 7). The proofs were found correct. The corrections made afterwards were not reviewed again, and Corollary 8 (forests) has not been reviewed. Not peer reviewed; no human has checked it. Nothing is formalized.

## Evidence for each claim

| Claim | Label | Evidence | Checked again by |
|---|---|---|---|
| Theorem 1 | proof | Sections 2 to 6, with a theorem of Christofides (arXiv:0909.5137); all steps tested on small cases in `check.py` | Codex (ANS-847, ANS-848), with separate programs |
| Corollary 2 (uniqueness for the total number) | proof from Theorem 1 and known results | Section 1; the maximum itself was claimed before in Zenodo 24803066 | Codex (ANS-847) |
| Corollary 8 (forests) | proof from Theorem 1 and Lemma 7 | Section 6; small cases in `check_unique.py` | not reviewed |
| Theorems 9 and 10, Corollary 11 (uniqueness for each number of events) | proof | Section 7; exhaustive comparison in `check_unique.py`, exchange inequalities in `check_strict.py` | Codex (ANS-874), with separate programs |
| Literature | limited search; papers read only in part | Section 8 | Codex, in part |

## Reproduction

Python 3.9 or later, standard library only (tested with Python 3.9.6).

```sh
bash run_checks.sh
```

The command takes about two minutes. It prints `ALL CHECKS PASSED` and ends with exit status 0 only if all assertions hold. All arithmetic is exact.

## Files

- `programs/check.py`, `programs/check_strict.py`, `programs/check_unique.py`
- `run_checks.sh`
- `output/run_checks.out`: the saved output
- `SHA256SUMS`: checksums of all other files

## Licence

Apache License 2.0.
