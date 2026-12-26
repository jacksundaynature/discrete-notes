# AMR-2026-206: status and reproduction

*Quaternary words of every length avoiding abelian squares cyclically* ([paper.md](paper.md)). For every n ≥ 1 there is a word W of length n over four letters such that every abelian square in the periodic word WWW... has period at least n. So A(4) = 2, which answers a question of Peltomäki and Whiteland (arXiv:2006.06307). Computer-assisted proof, produced and reviewed by AI systems only (Anthropic Claude and OpenAI Codex). **Not peer reviewed. No human has checked any proof, computation or citation.** Novelty is not claimed, and the search for earlier work is incomplete.

## Evidence for each claim

| Claim in `paper.md` | Label | Evidence | Checked again by |
|---|---|---|---|
| Lemma 0, Propositions 1 and 2 | proof from finite facts | Sections 1 and 3 | ANS-1051; the repaired beginning of Proposition 2 was not reviewed again |
| (F1), (F2), (F3), (F5) | computation | `closure.cpp` | ANS-1051, with its own computations |
| (F4) | theorem of Keränen | `keranen.py` and Section 5 | ANS-1051; the repaired argument was not reviewed again |
| (B1) 149 words | computation | `naive.c` | ANS-1051, with its own computation |
| (B2) 2672 words | computation | `member.cpp`, `naive.c` | ANS-1051, with `member.cpp` |
| (B3) 8663 words | computation | `member.cpp`, `naive.c` | ANS-1051 for the first 1061 words, with `member.cpp`; for the rest it read the program and compared the stored results |
| (B4) lengths | computation and proof | `words.py` | ANS-1051 |

[ANS-1051](../../reviews/ANS-1051-codex-review-abelian-cyclic-a4-206.md), by OpenAI Codex, is about a draft. Section 7 of the paper lists what was changed after it.

## Reproduce

`bash run_checks.sh` compiles the programs into `build/`, runs all checks and compares with `output/`. It needs clang and Python 3 (standard library only) and runs one check at a time. It took about 50 minutes on a busy machine, most of it for the 8663 words of (B3). `bash run_checks.sh quick` leaves these words out. `output/naive_long.txt` is not repeated by the script; the paper does not need it.

| File | Content |
|---|---|
| `data/phi0.txt` | φ(0), Keränen's morphism |
| `data/t85h.txt` | line 1: reference word w*; line 2: X_2; lines 3 to 87: Y_r |
| `data/dump.txt` | the sets D_0 to D_4 (`D type vector`), D_7 (`F vector`) and the list R (`R type c0 c1 c2 defect`) |
| `data/small.txt` | one word for each length 1 to 149 |
| `data/base.txt` | words of the class G, lengths 105 to 2780 without 113, 116, 126, 137 |
| `data/short.txt` | pairs r v, where X_2 φ(v) Y_r is in G |
| `programs/keranen.py` | φ keeps the absence of abelian squares |
| `programs/closure.cpp` | the finite facts F1, F2, F3, F5. `closure data k` removes the last element of D_k and must fail |
| `programs/member.cpp` | membership in the class G |
| `programs/naive.c`, `programs/control.py` | the definition on the full circle, and its comparison with a slow test |
| `programs/words.py` | makes the words, prints their SHA-256 values and checks the bookkeeping of the lengths |

`SHA256SUMS` contains the SHA-256 values of all other files.
