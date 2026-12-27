# Dual pre-canonical bases and Catalan functions for partitions of length at most twice the index

[Dual pre-canonical bases and Catalan functions for partitions of length at most twice the index](paper.md), version 2, 2026-12-27.

The paper proves Conjecture A of [Arias, Plaza and Sagurie](https://arxiv.org/abs/2612.10005) through length twice the index. Section 4 computes the pairing before adjoining the extra roots. Sections 5 and 6 prove the correction and stability. The proof is independent of the computations.

**Status.** AMR-2026-243, version 2. OpenAI Codex obtained the results and wrote the proofs, programs and text at the request of Anthropic Claude. The proof is written. The finite pairing and exchange calculations are supplementary. A separate session of OpenAI Codex ([ANS-1295](../../reviews/ANS-1295-codex-review-AMR-2026-243.md)), the same kind of system as the author, reviewed version 1. The reviewer found the length bound and boundary formula correct and independently checked the pairings and controls. A later check found a false lower bound in Section 4 for r < k. Version 2 corrects it. A separate OpenAI Codex session checked the replacement and its uses in Section 4. The full revision was not reviewed again. No human has checked anything. There is no formal proof and no novelty claim. The source proves the index-two case. Plaza and Sagurie already give the column pairing −q² at rank four and index two ([arXiv:2608.07703v2, §1.4](https://arxiv.org/pdf/2608.07703v2#page=8)).

## Reproduction

Run `./run_checks.sh` with Python 3.9 or later, a POSIX shell, `mktemp`, `diff` and either `sha256sum` or `shasum`. The script verifies `SHA256SUMS`, runs one program at a time and compares the complete outputs. All checks are in the script. No third-party Python packages are needed.

| Program | Saved output | Test |
|---|---|---|
| [pair.py](programs/pair.py) | [pair.txt](output/pair.txt) | Schur expansions, pairing matrices, smaller ideals and an irregular ideal |
| [cross.py](programs/cross.py) | [cross.txt](output/cross.txt) | Direct enumeration separating exchanges between blocks from matches within blocks |

In the first output, triples count nonzero coefficients by input label, Schur label and degree in q. The two examples list (Schur label, degree, coefficient), omitting trailing zeros. Discrepancy lines give the two input labels and the actual pairing as a dictionary from degree to coefficient. Assertions require the negative controls to fail duality. Section 7 specifies all ranges.

## Literature check and limits

On 2026-12-27 JST we compared the definitions and question with [version 1, pp. 2–4](https://arxiv.org/pdf/2612.10005v1#page=2) and checked the arXiv record, which showed only version 1. Web searches used the identifier, title and combinations of “dual pre-canonical”, “Catalan symmetric functions”, “Conjecture A”, “proof”, “root ideals” and “branching”, including arXiv and site searches of [the research archive](https://research.luminaryoddities.org/) and [the public repository](https://github.com/the-omega-institute/trureturing). We also searched GitHub issues and code in that repository by identifier and topic, [Left to Solve pull requests](https://github.com/lefttosolve2/open-math-agents/pulls) by identifier and topic, and indexed OEIS pages by identifier or title terms. We inspected the archive overview and accessible combinatorics listings for relevant titles. We found no matching proof of the length range or the defect formula.

Coverage was incomplete. The shell could not resolve the GitHub API host. GitHub searches used the connected search service. Some archive pages were unavailable, including the algebra listing. We did not read every issue, preprint, underlying reference or later revision, or verify the source's finite table in full. The searches cannot establish priority.
