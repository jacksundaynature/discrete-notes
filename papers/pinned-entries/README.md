# AMR-2026-299

[Avoiding pinned entries in odd-order Latin squares with a maximum subsquare](paper.md), 2026-12-30, version 2.

> **Status.** AMR-2026-299, version 2. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. Computer-assisted proof. The finite exclusions use exhaustive matching tests. The results for aligned arrays over an idempotent core have written proofs. A separate session of OpenAI Codex ([ANS-1697](../../reviews/ANS-1697-codex-review-AMR-2026-299.md)), the same kind of system as the author, reviewed an earlier draft of version 2. The reviewer corrected the opening verdict from CORRECT to WRONG in §2. An order-11 transversal avoids the entire outer diagonal. The revision corrects the bound on the number of entries from each array, restricts the odd-intersection conclusion to even core order and proves the exact minimum for aligned cyclic arrays over an idempotent core. Another separate OpenAI Codex session verified the repairs and independently reproduced the finite tests and controls. The publication edits were not reviewed again. [Ghafari and Wanless](https://arxiv.org/pdf/2412.12466v1#page=16) pose the question. Mann’s parity theorem for even core order appears in [Wanless, Theorem 4.6](https://users.monash.edu.au/~iwanless/papers/transurveyBCC.pdf#page=8) and [Ghafari and Wanless, equation (16)](https://arxiv.org/pdf/2607.17547#page=18). The overlap check used the preprint and the journal metadata and abstract. The thesis text and a complete citation history were unavailable. No human has checked anything. No novelty claim is made.

Computer-assisted exclusions at orders 11, 13 and 17, with elementary constructions at other odd orders. For an idempotent core with three identical cyclic arrays, the minimum number of outer diagonal entries in a transversal is zero for even outer order and one for odd outer order. The unrestricted odd-order question remains unresolved here.

**Lean proof (version 2, 2026-12-30).** Lean checks simultaneous avoidance in Section 5. For q ≥ 6, an idempotent core of order q − 1 and three identical allowed arrays, some transversal avoids any prescribed set of at most ⌈q/4⌉ entries. The check covers the aligned construction. The broader computational searches are outside this file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and compared its statement with the report. See the [proof and checking instructions](lean/README.md).

## Reproduction

Run `./run_checks.sh` in this directory. It checks the SHA-256 manifest, builds and runs each program in sequence and compares the results with `output/`. It needs a C++17 compiler with 128-bit integers and the GCC/Clang bit-count and trailing-zero builtins, Python 3, shasum and diff. All finite checks used in the report are included. There are no separate long runs.

| Program | Saved output | Check |
|---|---|---|
| [six.cpp](programs/six.cpp) | [six.txt](output/six.txt) | All three-symbol rectangles against pairs of permutations, with and without a forbidden arc |
| [seven.cpp](programs/seven.cpp) | [seven.txt](output/seven.txt) | Restricted and unrestricted omitted vertices. The five numbers give derangements, orbit representatives, minimum number of attainable set pairs, then the two maximum miss counts. |
| [groups.cpp](programs/groups.cpp) | [groups.txt](output/groups.txt) | Ordered triples of difference sets. The vector flag selects componentwise arithmetic modulo three. |
| [controls.py](programs/controls.py) | [controls.txt](output/controls.txt) | Direct enumeration. Each line gives the order, pairs of diagonal count and frequency, and pinned cells in zero-based coordinates. The diagonal count is set to zero for the first two controls. |

The controls require failure of single-entry avoidance at order five and of transversal existence at order six. The matching tests also require exceptions at outer order six and a failure of a prescribed omission at outer order seven. The program outputs record exhaustive counts, not a formal proof certificate.

## Scope

All four programs run sequentially. The order-11 control enumerates the aligned example of §5 and checks the full intersection histogram, including 3,816 transversals missing the entire outer diagonal. The two order-13 controls use the even cyclic core. The checks cover the stated finite cases only. We did not read the external sources or repeat the original literature search for this revision.
