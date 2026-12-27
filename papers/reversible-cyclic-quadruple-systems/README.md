# AMR-2026-253

[Reversible cyclic Steiner quadruple systems of order 4p](paper.md), version 1, 2026-12-27.

The theorem proves existence for every prime $`p\equiv7,11\pmod{12}`$. Section 3 uses a finite calculation. The examples in Section 5 illustrate the construction independently of that calculation.

**Status.** AMR-2026-253, version 1. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof uses finite exclusions in the field packing. The explicit systems are supplementary. A separate session of OpenAI Codex ([ANS-1365](../../reviews/ANS-1365-codex-review-AMR-2026-253.md)), the same kind of system as the author, reviewed an earlier draft. The reviewer found that the draft omitted arithmetic progressions from its description of the packing. A further separate OpenAI Codex session checked the corrected abstract and packing argument. The full revision was not reviewed again. No human has checked anything. There is no formal proof and no novelty claim. The [classification by Chang et al.](https://doi.org/10.1002/jcd.21530) includes order 28 (Theorem 14). Liu and Feng’s Theorem 1.3 on the stronger symmetry requires each odd prime divisor to be 1 or 5 modulo 12.

Run `./run_checks.sh` with a POSIX shell, Python 3.9 or newer with assertions enabled, `shasum`, and `diff`. All programs use only the standard library. The script checks `SHA256SUMS`, runs the programs sequentially, and compares their complete output to the saved text. Temporary files are created inside the report folder and removed on exit. No additional long computation is needed.

| Files | Purpose |
|---|---|
| [cuts.py](programs/cuts.py) · [output](output/cuts.txt) | Exhausts the two ranges in the proof and tests the loop exception. |
| [design.py](programs/design.py) · [output](output/design.txt) | Constructs the systems for the eleven listed primes and checks all triples through zero, including failure controls. |
| [examples.py](programs/examples.py) · [output](output/examples.txt) | Develops the two certificates and checks all triples directly. |
| [seeds44.txt](programs/seeds44.txt) · [seeds76.txt](programs/seeds76.txt) | One generating block per line in cyclic coordinates. The development rule is in Section 5. |

The paper states the external theorem used, search limitations and open cases. All finite proof checks are included.
