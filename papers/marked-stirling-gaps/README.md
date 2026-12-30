# Marked gaps in Stirling permutations and consecutive elements of partition blocks

[Paper](paper.md) · 2026-12-27 · Version 1

> **Status.** AMR-2026-412, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof gives inverse insertions and a prescribed-path count. The computations test them. Nothing in Lean. A separate OpenAI Codex session ([ANS-3391](../../reviews/ANS-3391-codex-review-AMR-2026-412.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the revised inverse, path count and worked example and reproduced the finite totals. Section 6 now credits both earlier marked-object arguments. The publication edits received no further referee review. Barbero G., Salas and Villaseñor give the Ward transform. Elvey Price and Sokal use augmented matchings. Deb and Sokal describe a related rule allowing marks on all ascents. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

The bijection answers Question 6.17 of Bagno and Garber. Section 3 proves the inverse and counts marked words with prescribed paths. Section 6 describes the scope of the checks. The final section records the changes.

Run `./run_checks.sh` with a POSIX shell and Python 3.9 or later, standard library only. Run with assertions enabled. The script verifies SHA256SUMS, then compares fresh output byte for byte in memory, one check at a time. All computations are included.

| Program | Saved output | Scope |
|---|---|---|
| [objects.py](programs/objects.py) | [objects.txt](output/objects.txt) | Words and partitions through order 6, marked paths, inverse, example and invalid gap control |
| [counts.py](programs/counts.py) | [counts.txt](output/counts.txt) | Integer recurrences through order 40 and two incorrect formulas |

A nonzero exit means a failed check. The computations are finite tests of the construction.
