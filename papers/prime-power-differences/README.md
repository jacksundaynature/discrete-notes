# Perfect-power differences in blocks of consecutive primes

[Report](paper.md), version 1, 2026-12-27.

> **Status.** AMR-2026-418, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The pair bound uses exact finite certificates. The uniform block bound follows from written estimates and cited sieve results. Nothing in Lean. A separate OpenAI Codex session ([ANS-3500](../../reviews/ANS-3500-codex-review-AMR-2026-418.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the repaired sieve argument and independently verified the certificates. The 34-shift comparison requires an additional prescribed-class estimate. The publication edits received no further referee review. Gyarmati supplies the progression strategy. The report uses the Polymath sieve and Stadlmann’s distribution range. The overlap reviewer derived a conditional pair bound of exp(7 × 10⁴³) from the prescribed-class estimate in [Song and Yue’s later 34-shift preprint](https://hexagonmath.org/pdf/2612.03065v1#page=248). **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

Run `./run_checks.sh` with POSIX sh, Python 3.9 or newer, `shasum` and `diff`. It verifies SHA256SUMS, runs the exact checks sequentially and compares the output byte for byte. All computations needed here are included. The input is a certificate, so reproducing its discovery is unnecessary.

| File | Purpose |
|---|---|
| [paper.md](paper.md) | The bounds, proofs, dependencies and verification limits |
| [programs/exponents.txt](programs/exponents.txt) | The two ordered prime lists in §4 |
| [programs/check.py](programs/check.py) | Printed lists, assigned exponents, incremental congruences, perfect powers, exhaustive class counts, size certificates, scalar comparisons and failing controls |
| [output/check.txt](output/check.txt) | Expected output, including rejected controls |
| [run_checks.sh](run_checks.sh) | Reproduction script |
| [SHA256SUMS](SHA256SUMS) | Checksums of the six preceding files |

### Verification scope

The main bounds use the 50-shift calculation and the uniform sieve argument. The 36-shift implication assumes the estimates of [6] in the prescribed class. The four shorter block bounds in §6 use the variational estimates in [7]. Reference numbers follow [the report](paper.md).

The checks reproduce the finite certificates, negative controls and diameter conversions. The external analytic proofs and numerical optimizations were not independently reproduced. Only selected passages of the cited works were read for this revision. The accompanying notebooks were not examined. No prime blocks were searched for at the certified scales. No priority search was repeated for this revision.
