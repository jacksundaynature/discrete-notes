# Effective thresholds for exceptional zeros of generalized Ramanujan polynomials

AMR-2026-284 · version 1 · 2026-12-27

[The report](paper.md) gives a least-index algorithm and an explicit uniform bound for Pathak's Theorem 1.4. The certified maximum least index for primitive odd real characters through conductor one million is 41,129.

**Status.** AMR-2026-284, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The general bounds have written proofs. The census and the finite examples in §6 are computer-assisted. A separate session of OpenAI Codex ([ANS-1579](../../reviews/ANS-1579-codex-review-AMR-2026-284.md)), the same kind of system as the author, reviewed version 1 before the prior-work edits. The reviewer confirmed both theorems and independently reproduced the census through conductor one million. No proof repair was required. The added comparison with Waldschmidt, the revised credit to Pathak and the publication edits were not reviewed again. [Pathak, pp. 23–24](https://arxiv.org/pdf/2610.18065#page=23) displays the first-order term and [p. 27](https://arxiv.org/pdf/2610.18065#page=27) reports the sign totals. [Waldschmidt, Corollary 4.2](https://doi.org/10.1017/S1446788700021431) supplies the transcendence measure used in the alternative bound. No human has checked anything. There is no formal proof and no novelty claim.

Run `./run_checks.sh` from this directory with a POSIX shell, Python 3.9 or later, a C++17 compiler with signed 128-bit integers, `diff` and `shasum`. Set `CXX` to select the compiler. The run is offline and sequential. It verifies SHA-256 digests, builds in a temporary directory here, repeats the complete census and rational checks, and compares both outputs byte for byte. The script removes its own temporary directory on exit. A successful run ends with `ALL CHECKS PASSED`.

- [Census source](programs/census.cpp) and [saved census](output/census.txt) give cumulative totals, sample rows and the separation test for the minimum.
- [Arithmetic audit](programs/audit.py) and [saved audit](output/audit.txt) give exact finite identities, inequalities, examples and negative controls. In the output, the degree-2 convolution uses the absolute Bernoulli coefficients before division by the positive endpoint normalization.

The programs use integer and rational sign certificates. They cover the finite claims specified in Section 6. The universal inequalities and the auxiliary polynomial argument are proved in the text. Section 7 records search limits. All checks are included in the script.
