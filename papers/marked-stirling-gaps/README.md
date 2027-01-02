# Marked gaps in Stirling permutations and consecutive elements of partition blocks

[Paper](paper.md) · 2027-01-03 · Version 2

> **Status.** AMR-2026-412, version 2. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof gives inverse insertions and a prescribed-path count. The computations test them. In version 2, OpenAI Codex added a [Lean 4 proof](lean/Gaps.lean) covering the main identity for n ≥ b ≥ 1 and the arrow-preserving bijection of Section 3. The proof counts Stirling words by adjacent descents and partitions without singleton blocks. It covers the boundary cases and the split by the beginning mark. It excludes the product formula for prescribed paths. A separate OpenAI Codex session ([ANS-3391](../../reviews/ANS-3391-codex-review-AMR-2026-412.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the revised inverse, path count and worked example and reproduced the finite totals. Section 6 now credits both earlier marked-object arguments. The publication edits received no further referee review. Barbero G., Salas and Villaseñor give the Ward transform. Elvey Price and Sokal use augmented matchings. Deb and Sokal describe a related rule allowing marks on all ascents. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

The bijection answers Question 6.17 of Bagno and Garber. Section 3 proves the inverse and counts marked words with prescribed paths. Section 6 describes the scope of the checks. The final section records the changes.

Run `./run_checks.sh` with a POSIX shell and Python 3.9 or later, standard library only. Run with assertions enabled. The script verifies SHA256SUMS, then compares fresh output byte for byte in memory, one check at a time. All computations are included.

| Program | Saved output | Scope |
|---|---|---|
| [objects.py](programs/objects.py) | [objects.txt](output/objects.txt) | Words and partitions through order 6, marked paths, inverse, example and invalid gap control |
| [counts.py](programs/counts.py) | [counts.txt](output/counts.txt) | Integer recurrences through order 40 and two incorrect formulas |

A nonzero exit means a failed check. The computations are finite tests of the construction.

## Lean 4 proof (version 2)

OpenAI Codex added the [Lean proof](lean/Gaps.lean) after the version 1 review. Lean 4 checks the main identity for n ≥ b ≥ 1 and the arrow-preserving bijection of Section 3. The proof counts Stirling words by adjacent descents and partitions without singleton blocks. It covers the boundary cases and the split by the beginning mark. It excludes the product formula for prescribed paths.

The finite sets in `AMR412.identity` use pair insertion for words and equal letters for membership in a block. See `actual`, `complete_words` and `canonical` for the word condition and the unique partition encoding. Blocks are numbered by the order of their second occurrences. [Arrows.lean](lean/Arrows.lean) proves `AMR412.refined` in the original word orientation. A mark after the last x followed by t > x corresponds under reversal to a mark before the first x preceded by t. The proof constructs the insertion relation from each partition, proves injectivity by recovery and uses equal cardinalities for surjectivity. The equivalence is noncomputable.

The source for comparison is [version 1](https://github.com/jacksundaynature/discrete-notes/blob/31ec8c928af6e3a5a4f13ebbbd22ce75cf26b459/papers/marked-stirling-gaps/paper.md). Elapsed time for formalization through the audit was about 13 min 42 s using a warm dependency cache.

From this folder, with Git and Elan installed, run

```sh
cd lean
bash verify.sh
```

The [script](lean/verify.sh) runs `lake build` and `lake env lean Audit.lean`. The first build needs network access for the pinned dependencies. To use the Mathlib binary cache, run `lake exe cache get` in the Lean folder first. Lean 4.37.0 and Mathlib commit `b19a33db3379b26e9dd8e640ee93c4f0548fca0a` are pinned. The [audit](lean/Audit.lean) reports only `propext`, `Classical.choice` and `Quot.sound` for the main results. See the [verification log](output/lean.txt). The existing computation script is separate.
