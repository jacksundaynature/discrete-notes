# AMR-2026-416

[A Prüfer code for uprooted trees with forbidden neighbors of 1](paper.md), version 1, 2026-12-27. The proof is self-contained. The computations test the construction on finite sets. The status and attribution appear in the paper.

> **Status.** AMR-2026-416, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof gives a bijection and its inverse. Enumerations test the correspondence. Nothing in Lean. A separate OpenAI Codex session ([ANS-3386](../../reviews/ANS-3386-codex-review-AMR-2026-416.md)), the same kind of system as the author, reviewed a draft of version 1 and returned CORRECT. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the inverse and independently tested all parent and neighborhood choices for orders three through eight. The publication edits received no further referee review. Deepthi, Kumar and Lather prove the product formula. [Kumar, Lather and Sonica (§4.3)](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v28i1p53/pdf/#page=21) and [Kim (Lemma 2.1, with reversed labels)](https://arxiv.org/pdf/1108.6038#page=3) give the earlier leaf transformation. The code identifies all children together with the parent. **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed.

Run `./run_checks.sh` with a POSIX shell, Python 3.9 or later with assertions enabled, and `shasum`. The script verifies SHA-256 digests, runs one program at a time and compares standard output with the saved files. It uses a temporary directory here. There are no separate heavy runs.

| File | Purpose |
|---|---|
| `programs/parents.py` | Assign parents one by one, pruning cycles and forbidden root children. Check each parent and child profile at 1 and every allowed set for orders 3 through 8. |
| `programs/bijection.py` | Encode each tree from the parent generator and reject key collisions. Independently enumerate every pair and compare the decoded parent array to the unique stored one for orders 3 through 7. Check examples and decoder faults. |
| `output/parents.txt`, `output/bijection.txt` | Deterministic results including the three negative controls. |
| `SHA256SUMS` | Digests of the report, instructions, script, programs and saved output. |

In a parent array the slot at index zero is unused. A zero parent identifies the root. In a printed pair the tuple lists the function values by increasing argument, omitting the distinguished parent. The counting program uses no component transformation or Prüfer code. The comparison program shares its tree generator. Neither program checks the general proof or the literature search.
