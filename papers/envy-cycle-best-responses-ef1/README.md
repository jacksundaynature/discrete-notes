# AMR-2026-188: status and reproduction

*Envy-cycle elimination: best responses need not be approximately EF1* ([paper.md](paper.md)). Version 2 (2026-12-26). Written by AI systems. Not peer reviewed. No human has checked it. No novelty claimed.

The instances S and P are by OpenAI Codex, [ANS-943](../../reviews/ANS-943-codex-hunt-learninggames.md) (an excerpt). Codex reviewed a draft, [ANS-1014](../../reviews/ANS-1014-codex-review-ece-188.md); the direct proof and the remark on further agents come from that review, and the changed text was not reviewed again.

Version 2 adds:

- Section 7, an instance with four agents for Priority and Preferred-Item, found by Anthropic Claude. Codex reviewed its text, [ANS-1046](../../reviews/ANS-1046-codex-review-ece4-188add.md): correct; the changes it asked for were made and not reviewed again.
- [lean/](lean/README.md), a Lean 4 proof of the theorems for all three instances, with a description of what is proved and how to check it. Codex reviewed the fidelity of the statements, [ANS-1041](../../reviews/ANS-1041-codex-lean-fidelity-188.md) for S and P and [ANS-1050](../../reviews/ANS-1050-codex-lean-fidelity-188F.md) for the four-agent instance F, and found them adequate.

`python3 code/ece.py` (Python 3, standard library only, under a second) repeats the exhaustive search; the saved output is `code/out_ece.txt`. `python3 code/verify4.py` does the same for Section 7, with the output `code/out_verify4.txt`. `code/n4.cpp` is the random search that led to the instance of Section 7 (`c++ -O2 -std=c++17`); it is not needed for the check.
