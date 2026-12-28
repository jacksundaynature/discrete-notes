# AMR-2026-315

[How often is Pathak's character invariant negative?](paper.md)  
2026-12-27 (version 1)

> **Status.** AMR-2026-315, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Written proof of convergence and effective formulas. The interval bounds and the even census are computer-assisted. A separate session of OpenAI Codex ([ANS-1755](../../reviews/ANS-1755-codex-review-AMR-2026-315.md)), the same kind of system as the author, reviewed an earlier draft of version 1. The first reviewer checked the proof and the saved full-grid results, reproduced the denominators and even negative count and obtained wider intervals on a coarser grid. The revision clarifies the conductor classification, absolute summation, joint approximation, logarithm rounding, signed tail test and single subtraction of the probability bound for the middle range. A second OpenAI Codex session checked the revised arguments and independently reproduced all four endpoints, both denominators and the even negative count. Neither reviewer repeated the full odd negative count. The publication edits were not reviewed again. [Pathak, §7](https://arxiv.org/pdf/2610.18065#page=27) reports the finite proportions and asks for their limits. [AMR-2026-284](../ramanujan-zero-thresholds/paper.md) treats the degree threshold and recomputes the odd count. [Pull request 329](https://github.com/kyleglsn22-spec/open-problems-lab/pull/329) treats the conductor-163 example. [Klurman, Lamzouri and Munsch](https://arxiv.org/abs/2403.02195) count real zeros in a different range. [Granville and Soundararajan](https://arxiv.org/abs/math/0206031) give the distribution of quadratic L-values at one. Here the Euler product and the correction depend on the same prime signs, and the even family counts each modulus separately. No human has checked anything. There is no formal proof and no novelty claim.

The limiting fractions of negative invariants lie in [0.022644151, 0.023965200] for odd primitive characters and [0.001349855, 0.001404485] for even imprimitive characters counted at each modulus. The proof of convergence and the effective formulas are analytic. The bounds and even census use integer computations.

Run `./run_checks.sh` from this folder with a POSIX shell, Python 3.9 or newer, shasum, diff and a C++17 compiler supporting signed 128-bit integers (Clang or GCC). The script checks SHA256SUMS, runs one calculation at a time and compares each output byte for byte. It uses a temporary subdirectory here. All proof computations are included in this run.

| Program | Saved output | Coverage |
|---|---|---|
| [density.cpp](programs/density.cpp) | [density.txt](output/density.txt) | Integer lower bounds for both signs in each family, with rounding and tail allowances |
| [census.cpp](programs/census.cpp) | [census.txt](output/census.txt) | Both denominators and the even negative count through one million, with a multiplicity control |
| [controls.py](programs/controls.py) | [controls.txt](output/controls.txt) | Local laws, finite coefficients, sign examples and deliberate errors |

Pathak reports 7,025 odd negative cases through one million. The checks reproduce the odd denominator and selected signs. The paper gives the boundary argument, error estimates and verification scope.
