# The norm of a monic Jacobi minimizer after removing one endpoint factor

[AMR-2026-321](paper.md) · 2026-12-27 (version 1)

The report answers Gorbachev's problem 3 by comparing the two integrals at each degree. Section 3 gives a direct proof of the asymptotic constant. Section 5 records the literature search and its limits.

> **Status.** AMR-2026-321, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is analytic, including at p = 1. All computations are supplementary. Nothing in Lean. A separate OpenAI Codex session ([ANS-1776](../../reviews/ANS-1776-codex-review-AMR-2026-321.md)), the same kind of system as the author, reviewed a draft of version 1. The reviewer ran all three programs and independently reproduced the finite checks and all four decimal comparisons. A second OpenAI Codex session checked the proof and examples during the overlap review. No proof repair was required. The publication edits were not reviewed again. Gorbachev’s [2021 survey](https://www.mathnet.ru/eng/cheb1120) already posed the question on p. 95. The endpoint characterization appears in the ultraspherical case in [Arestov and Deikalova (2015)](https://link.springer.com/article/10.1007/s40315-015-0134-y) and in [Arestov (2017), Corollary 1](https://www.mathnet.ru/links/dce2e6bc4cd4752042b59f8dc9d2ab9d/umj39.pdf#page=11). [Lubinsky and Saff (1987)](https://link.springer.com/chapter/10.1007/BFb0078899) treat the minimizing weight for 1 < p < ∞. See also [Alpan and Zinchenko, p. 2](https://arxiv.org/pdf/2608.17321#page=2). The identity here evaluates the same minimizer in the weight of Problem 3. No human has checked anything. There is no formal proof or claim of novelty.

Run `./run_checks.sh` with a POSIX shell, Python 3.9 or later, `shasum` and `diff`. The script verifies `SHA256SUMS`, runs the programs serially and compares their output byte for byte with the saved files. It uses a temporary directory inside this folder. All runs are included.

| Program | Test | Saved output |
|---|---|---|
| [linear.py](programs/linear.py) | Rational enclosures for seven exponents in degree one and a quartic trial bound | [linear.txt](output/linear.txt) |
| [fourier.py](programs/fourier.py) | Exact stationarity, minimum and target integral for five even powers and 20 degrees | [fourier.txt](output/fourier.txt) |
| [moments.py](programs/moments.py) | Exact quadratic moments for five weights through degree 12 and four floating-point comparisons | [moments.txt](output/moments.txt) |

The controls alter the norm ratio in every case and perturb the candidate in the Fourier test. The finite tests do not establish convergence.
