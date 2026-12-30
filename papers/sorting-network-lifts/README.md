# AMR-2026-414

[When two sorting-network extensions of the permutahedron agree](paper.md), version 1, 2026-12-27. The proofs are self-contained. The checks use Python 3.9 or later with the standard library, a POSIX shell, shasum and diff. Run `sh run_checks.sh` in this directory. It verifies SHA256SUMS, reruns both programs sequentially and compares the two outputs byte for byte. All checks are included. There was no separate heavy run.

> **Status.** AMR-2026-414, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof constructs coordinates and facet witnesses. Enumeration checks the comparisons. Nothing in Lean. A separate OpenAI Codex session ([ANS-3374](../../reviews/ANS-3374-codex-review-AMR-2026-414.md)), the same kind of system as the author, reviewed a draft of version 1 and gave a final verdict of GAP. Another OpenAI Codex session checked the sources and overlap with earlier work. The referee’s final verdict of GAP supersedes the opening CORRECT. The overlap reviewer checked the repaired proof of the width classification and independently enumerated short networks. The publication edits received no further referee review. Szusterman’s §5.5 cites Proposition 15 of the author’s 2023 thesis for the affine section. The full protocol system retains all signed coordinates and is unbounded when r is positive. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

## Reproduction

- [check.py](programs/check.py) enumerates ordered comparator words with repetitions, testing every permutation to decide sorting and activity. It generates the reverse subset equations independently of the backward wire recursion. It checks their coefficient rank by integer row operations and substitutes all affine forms, constant terms included. It tests every defining inequality by reversing its sign with all inequalities strict, then repeats after removing the zero columns. The elimination step pairs each strict lower bound with every strict upper bound and drops one-sided bounds on the eliminated variable. Integer gcd normalization uses only positive scaling. [Counts and controls](output/check.txt)
- [witness.py](programs/witness.py) closes the set of all binary inputs under extensions of comparator prefixes, storing each distinct output set once. At each active transition it looks for an inverted output whose swapped partner is present. It verifies the three-wire trace in §4 by backward and forward integer arithmetic and counts the swaps on all six permutations. It also runs all permutations through the four-, five- and six-wire examples and checks their scaled integer slacks. [Images and witnesses](output/witness.txt)

The controls reject a modified protocol entry, a prefix with unsorted outputs, incompatible strict half-lines, the extra upper facet predicted by counting every inequality on a repeated pair, a false implication from deletability to inactivity, the loss of both inactive upper facets in the three-wire example, the paired-input assertion for a reversed comparator, and an excessive backward transfer. Two additional controls concern deletion and pass activity.

1. In the order 24, 13, 34, 23, 12, 23 all six steps are active. Deleting step four (one-based) leaves a sorter. Deleting step one sends 1423 to 1243.
2. For six wires the first pass sends 100001 to 000011. This leaves no swaps for the pass ending at wire five. The descending permutation witnesses all pass swaps at once. Reversing the passes as in the paper justifies activity of the four-wire suffix.

## Scope of the revision

The corrected proof and the counterexample appear in §4. The last section of the paper records the changes.

The source checks for this revision covered the facet convention, minimality and the two systems on pp. 1, 18 and 19–21 of [Szusterman v1](https://arxiv.org/pdf/2602.11382), and equations (1)–(4) on pp. 3–4 of [Goemans](https://math.mit.edu/~goemans/PAPERS/permutahedron.pdf). The protocol calculation in §2 uses the signs displayed on p. 21 and explains the variable correction there.

The thesis cited on p. 21 of the first source was not read. Its Proposition 15 was not checked. The matching-polytope proof, historical searches and separate exploratory computations were not checked. No prior-work search was repeated. The exhaustive word counts stop at length six and width four. The checks of binary images and of the example family have the separate limits given in §5.
