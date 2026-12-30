# Sharp additive loss for pairwise proportionality in ranking compression

[Sharp additive loss for pairwise proportionality in ranking compression](paper.md) · 2026-12-30 · version 2

**Status.** AMR-2026-245, version 2. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proofs are written. The finite rule and support checks are supplementary. A separate session of OpenAI Codex ([ANS-1321](../../reviews/ANS-1321-codex-review-AMR-2026-245.md)), the same kind of system as the author, reviewed version 2. The reviewer found both theorems correct and independently reproduced the comparison rules and all 55 support rows. No repair was required. The publication edits were not reviewed again. No human has checked anything. No novelty claim is made. Fishburn and Graham’s lexicographic Ramsey theorem supplies the structural restriction used for the lower bound.

The first failure of a one-unit guarantee occurs at eight voters and four output rankings. The paper proves the exact worst-case loss for all target sizes and characterizes the attainable nondecreasing pairwise support demands. See the Status paragraph in the paper for attribution and review status.

**Lean proof (version 2, 2026-12-30).** Lean checks Theorem 1. For n voters and k output rankings, the smallest uniform additive loss is the lesser of the integer parts of k/2 and k(n − k)/n. The statement allows repeated rankings over any finite nonempty candidate set. The separate threshold criterion in Theorem 2 is outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).

Run `./run_checks.sh` with a POSIX shell, Python 3.9 or newer (standard library), `shasum` or `sha256sum`, and `diff`. It verifies `SHA256SUMS`, then runs the two checks sequentially and compares stdout with the saved files. All computations are included. No large grid is needed.

- [rules.py](programs/rules.py) packs truth tables into bit sets and eliminates tables that disagree under reversal or yield a directed triangle. Three-voter majority must fail. [Saved results](output/rules.txt).
- [support.py](programs/support.py) computes the possible input and output counts directly. For each multiset of voter multiplicity pairs it counts relabelings by a multinomial coefficient and ordered lists by a second multinomial coefficient. It checks totals, the maximal guarantees, the optimum loss and two infeasible demands. [Saved results](output/support.txt).

The list and multiset counts refer to signed coordinates. For example, the row beginning `8 4` gives the two totals, the minimum loss, and the two counts attaining it. Each coordinate rule can be extended to a strict order by breaking coordinate ties lexicographically. The computation tests the reduced problem, while Section 3 justifies the restriction for arbitrary orders.
