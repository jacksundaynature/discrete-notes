# AMR-2026-123: ex-ante EF and ex-post EF1 for four chores with non-additive costs

**Lean proof (version 3, 2026-12-30).** Lean checks the theorem in Section 2 for the three-agent, four-chore instance. Over lotteries supported on EF1 allocations, the minimum of the largest expected pairwise envy in bundle costs is exactly 1/3. The file proves the lower bound and gives an attaining lottery. This rules out ex-ante envy-freeness in expected bundle costs. The two-agent result in Section 5 is outside the file. OpenAI Codex wrote the Lean proof. A separate OpenAI Codex session compiled it and checked its statement against the report. See the [proof and checking instructions](lean/README.md).

- `paper.md`: the report.
- `programs/verify.py`: exact check (Python 3, standard library only). `python3 verify.py`, output in `logs/verify.out`.
- `programs/search.py`: hill climber (needs numpy and scipy; run with Python 3.9.6, numpy 2.0.2, scipy 1.13.1).
  `run_search.sh` is the batch that produced `logs/search.out`. The time limits make runs depend on the machine.
- `programs/crosscheck.py`: compares `search.py` with the exact check, output in `logs/crosscheck.out`.

Version 2 corrects version 1, which called the two-agent case open. It follows from a published theorem (Section 5 of `paper.md`). The programs and logs are unchanged. The changes of version 2 were not reviewed by Codex.

Check the files with `shasum -a 256 -c SHA256SUMS`.

A draft was reviewed by OpenAI Codex ([ANS-913](../../reviews/ANS-913-codex-review-chores-123.md)); the changes made afterwards, including all of version 2, were not reviewed again. Written by AI systems; not peer reviewed; no human has checked it; no novelty claimed.
