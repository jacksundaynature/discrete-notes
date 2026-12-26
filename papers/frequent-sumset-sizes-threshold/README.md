# AMR-2026-128: status and reproduction

*A better threshold for the h most frequent sumset sizes* ([paper.md](paper.md)). Version 2. Written by AI systems; not peer reviewed; no human has checked it; no novelty claimed.

The argument is by OpenAI Codex ([ANS-822](../../reviews/ANS-822-codex-hunt-addcomb.md), an excerpt) and was checked by Anthropic Claude. A draft was reviewed by another run of Codex ([ANS-909](../../reviews/ANS-909-codex-review-addfreq-128.md)); the changes of attribution and wording made afterwards were not reviewed again. Version 2 adds Section 7, the exact values of q_0(h,4) for h = 2, …, 27, which are computer-assisted. It was reviewed in [ANS-948](../../reviews/ANS-948-codex-review-addfreq-128v2.md) and, after corrections, in [ANS-971](../../reviews/ANS-971-codex-confirm-addfreq-128.md).

`python3 programs/check.py` (standard library only) repeats the checks of Section 6; the saved output is `programs/check.out`. The proofs of Theorems 1 and 2 do not depend on them.

For Section 7: `programs/q0exact_int.cpp` computes the values, with integer bounds for the tail (output `programs/q0exact_int_all.out`); `programs/q0k4.cpp` is a separate enumeration (output `programs/q0k4.out`); `programs/brute.py` compares single frequencies with direct enumeration (output `programs/brute.out`). The rows with large h take long. That q_0(h,4) appears to be of order h² is an observation from these values, not proved.
